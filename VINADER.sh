#!/usr/bin/env bash
# ============================================================
#  VINADER COMPUTACION - Auditoria portable (Linux / macOS)
#  Uso:  bash VINADER.sh        (o ./VINADER.sh con permisos)
#  - Pregunta con cuenta atras de 30 s (modo desatendido)
#  - Escanea el hardware y genera el mismo informe Word
#  - Guarda en:  ./Informes/<Modelo (S/N)>/<fecha_hora>.doc
#  - Abre un panel HTML con los resultados
# ============================================================
VERSION="1.0"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd)"
ERRORES=()
ITEMS=()            # "seccion|nombre|detalle|estado|salud|nota"
FECHA="$(date '+%Y-%m-%d %H:%M:%S')"
STAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
OS_TIPO="$(uname -s)"

add_item() { ITEMS+=("$1|$2|$3|$4|$5|$6"); }
log_err()  { ERRORES+=("$1: $2"); }
esc()      { sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' <<< "$1"; }
mdash()    { echo "&mdash;"; }

# ---------- permisos (el "UAC" de Linux) ----------
NECESITA_ROOT=false
if [ "$OS_TIPO" = "Linux" ] && [ "$(id -u)" != "0" ]; then NECESITA_ROOT=true; fi
if [ "$NECESITA_ROOT" = "true" ] && command -v dmidecode >/dev/null 2>&1; then NECESITA_ROOT=true; else NECESITA_ROOT=false; fi

echo ""
echo "  ============================================"
echo "   VINADER COMPUTACION - Auditoria portable"
echo "  ============================================"
echo ""
echo "  Esta memoria USB desea analizar los componentes"
echo "  de este equipo (no se instala nada)."
echo ""
printf "  ¿Permitir el análisis? (S/n) — empieza solo en 30 s: "
if read -t 30 RESP; then
  case "$RESP" in
    [nN]*) echo "  Análisis cancelado. No se leyó nada."; exit 0;;
  esac
else
  echo ""
  echo "  (30 s sin respuesta: modo desatendido — comenzando solo)"
fi
echo ""

if [ "$OS_TIPO" = "Linux" ] && [ "$(id -u)" != "0" ] && command -v sudo >/dev/null 2>&1; then
  echo "  Para leer BIOS/disco a fondo se pide la contraseña"
  echo "  de administrador (equivalente al UAC de Windows)..."
  exec sudo -E bash "$0"
fi

# ---------- recoleccion ----------
IS_MAC=false
[ "$OS_TIPO" = "Darwin" ] && IS_MAC=true

# --- Equipo / Sistema ---
MODELO=""; FAB=""; SNEQ=""; MB_TXT=""; BIOS_TXT=""
if [ "$IS_MAC" = "false" ] && command -v dmidecode >/dev/null 2>&1; then
  FAB="$(dmidecode -s system-manufacturer 2>/dev/null | head -1)"
  MODELO="$(dmidecode -s system-product-name 2>/dev/null | head -1)"
  SNEQ="$(dmidecode -s system-serial-number 2>/dev/null | head -1)"
  MBFAB="$(dmidecode -s baseboard-manufacturer 2>/dev/null | head -1)"
  MBPROD="$(dmidecode -s baseboard-product-name 2>/dev/null | head -1)"
  MBVER="$(dmidecode -s baseboard-version 2>/dev/null | head -1)"
  MBSN="$(dmidecode -s baseboard-serial-number 2>/dev/null | head -1)"
  MB_TXT="Fabricante: $(esc "$MBFAB") · Modelo: $(esc "$MBPROD") · Versión: $(esc "$MBVER") · S/N: $(esc "$MBSN")"
  BIOSV="$(dmidecode -s bios-version 2>/dev/null | head -1)"
  BIOSF="$(dmidecode -s bios-vendor 2>/dev/null | head -1)"
  BIOSFEC="$(dmidecode -t bios 2>/dev/null | grep 'Release Date' | head -1 | sed 's/.*: //')"
  BIOS_TXT="Fabricante: $(esc "$BIOSF") · Versión: $(esc "$BIOSV") · Fecha: $(esc "$BIOSFEC") · S/N equipo: $(esc "$SNEQ")"
  SO_TXT="$(esc "$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d'"' -f2)") $(uname -r)"
  ADDITEM_SIS="$SO_TXT"
elif [ "$IS_MAC" = "true" ]; then
  FAB="Apple"
  MODELO="$(system_profiler SPHardwareDataType 2>/dev/null | awk -F': ' '/Model Name/{print $2}')"
  SNEQ="$(system_profiler SPHardwareDataType 2>/dev/null | awk -F': ' '/Serial Number/{print $2}')"
  MB_TXT="Apple $(esc "$MODELO")"
  BIOS_TXT="macOS $(sw_vers -productVersion 2>/dev/null) (build $(sw_vers -buildVersion 2>/dev/null))"
  SO_TXT="macOS $(sw_vers -productVersion 2>/dev/null)"
  ADDITEM_SIS="$SO_TXT"
else
  MODELO="$(uname -n)"
  SO_TXT="$(esc "$(grep PRETTY_NAME /etc/os-release 2>/dev/null | cut -d'"' -f2)") $(uname -r)"
  ADDITEM_SIS="$SO_TXT"
  log_err "dmidecode" "no disponible (instale dmidecode para datos de BIOS/placa)"
  MB_TXT="No disponible sin dmidecode"
  BIOS_TXT="No disponible sin dmidecode"
fi
add_item "Equipo" "Modelo" "$(esc "$FAB") $(esc "$MODELO")" "OK" "100" "S/N: $(esc "$SNEQ")"
add_item "Equipo" "Sistema" "$ADDITEM_SIS" "OK" "100" "Kernel: $(uname -sr)"

# --- Procesador ---
CPU_N=""; CPU_GHZ=""; CPU_USO=""
if command -v lscpu >/dev/null 2>&1; then
  CPU_N="$(lscpu 2>/dev/null | awk -F: '/Model name/{gsub(/ /,"",$2); print $2}')"
  CPU_MHZ="$(lscpu 2>/dev/null | awk -F: '/CPU max MHz/{gsub(/ /,"",$2); print $2}')"
  [ -n "$CPU_MHZ" ] && CPU_GHZ="$(awk "BEGIN{print int($CPU_MHZ/100)/10}")"
  CPU_HILOS="$(lscpu 2>/dev/null | awk -F: '/CPU\(s\):/{gsub(/ /,"",$2); print $2}')"
  CPU_USO="$(top -bn1 2>/dev/null | grep 'Cpu(s)' | head -1 | sed 's/.*,//;s/%.*//' | tr -d ' ')"
fi
if [ "$IS_MAC" = "true" ]; then
  CPU_N="$(sysctl -n machdep.cpu.brand_string 2>/dev/null)"
  CPU_HILOS="$(sysctl -n hw.ncpu 2>/dev/null)"
fi
add_item "Procesador" "$(esc "${CPU_N:-CPU}")" "$(esc "${CPU_HILOS:-?}") hilos · $(esc "${CPU_GHZ:-?}") GHz" "OK" "100" "Uso de CPU al momento del análisis: $(esc "${CPU_USO:-?}")%"

# --- Memoria RAM ---
RAM_TOTAL=""; RAM_TIPO=""; RAM_SPD=""; RAM_FABS=""
if [ "$IS_MAC" = "false" ] && command -v dmidecode >/dev/null 2>&1; then
  TMPRAM="$(dmidecode -t memory 2>/dev/null)"
  IDX=0
  while IFS= read -r linea; do
    case "$linea" in
      *"Memory Device"*) IDX=$((IDX+1)); MODLOC=""; MODCAP=""; MODTIP=""; MODSPD=""; MODFAB=""; MODPN=""; MODSN=""; MODFF="";;
      *"Locator:"*)  MODLOC="$(sed 's/.*Locator: //' <<< "$linea")";;
      *"Size:"*)     MODCAP="$(sed 's/.*Size: //' <<< "$linea")";;
      *"Type:"*)     case "$linea" in *"Unknown"*|*"No Module"*) MODTIP="";; *) MODTIP="$(sed 's/.*Type: //' <<< "$linea")";; esac;;
      *"Speed:"*)    MODSPD="$(sed 's/.*Speed: //' <<< "$linea")";;
      *"Manufacturer:"*) MODFAB="$(sed 's/.*Manufacturer: //' <<< "$linea")";;
      *"Part Number:"*) MODPN="$(sed 's/.*Part Number: //' <<< "$linea")";;
      *"Serial Number:"*) MODSN="$(sed 's/.*Serial Number: //' <<< "$linea")";;
      *"Form Factor:"*) MODFF="$(sed 's/.*Form Factor: //' <<< "$linea")";;
    esac
    if [ -n "$MODLOC" ] && [ -n "$MODCAP" ] && [ -n "$MODTIP" ] && [ "$IDX" -gt 0 ]; then
      FABR="$(esc "$MODFAB")"
      case "$FABR" in ""|"Unknown"|*"No Module"*) FABR="&mdash;";; esac
      PNR="$(esc "$MODPN")"; [ "$PNR" = "No Module" ] && PNR="&mdash;"
      SNS="$(esc "$MODSN")"; case "$SNS" in ""|"Unknown") SNS="&mdash;";; esac
      add_item "Memoria RAM" "$(esc "$MODLOC")" "$(esc "$MODCAP") $(esc "$MODTIP") ($(esc "$MODFF")) · Velocidad: $(esc "$MODSPD") · Fabricante: $FABR · Nº parte: $PNR" "OK" "100" "S/N: $SNS"
      [ -z "$RAM_TIPO" ] && RAM_TIPO="$MODTIP"
      [ -z "$RAM_SPD" ] && RAM_SPD="$MODSPD"
      [ "$FABR" != "&mdash;" ] && RAM_FABS="$RAM_FABS$FABR|"
      MODLOC=""; MODCAP=""; MODTIP=""
    fi
  done <<< "$TMPRAM"
  MAXRAM="$(echo "$TMPRAM" | grep 'Maximum Capacity' | head -1 | sed 's/.*: //')"
  NMOD="$(echo "$TMPRAM" | grep -c 'Size: [0-9]')"
  NSL="$(echo "$TMPRAM" | grep -c 'Locator: [A-Z]')"
fi
if [ "$IS_MAC" = "true" ]; then
  RAM_TOTAL="$(system_profiler SPMemoryDataType 2>/dev/null | grep -m1 'Memory Slots' -A2 | tail -1)"
  RAM_TIPO="$(system_profiler SPMemoryDataType 2>/dev/null | grep -m1 'Type:' | awk -F': ' '{print $2}')"
  RAM_SPD="$(system_profiler SPMemoryDataType 2>/dev/null | grep -m1 'Speed:' | awk -F': ' '{print $2}')"
  add_item "Memoria RAM" "Memoria" "$(esc "$RAM_TOTAL") $(esc "$RAM_TIPO") · $(esc "$RAM_SPD")" "OK" "100" ""
fi
if [ -n "$RAM_TOTAL" ] && [ "$IS_MAC" = "false" ]; then :; fi
RAMK="/sys/fs/cgroup" ; RAMK=""
if [ "$IS_MAC" = "false" ]; then
  RAM_TOTAL="$(free -h 2>/dev/null | awk '/Mem:/{print $2}')"
  RAM_LIBRE="$(free -h 2>/dev/null | awk '/Mem:/{print $7}')"
  add_item "Memoria RAM" "RAM total" "$(esc "$RAM_TOTAL") · Disponible: $(esc "$RAM_LIBRE")" "OK" "100" "$(esc "Tipo: ${RAM_TIPO:-no reportado} · Velocidad: ${RAM_SPD:-no reportada}")"
fi

# --- Discos ---
if [ "$IS_MAC" = "false" ]; then
  while IFS= read -r dev; do
    [ -z "$dev" ] && continue
    DNAME="$(basename "$dev")"
    DMODEL="$(cat "/sys/block/$DNAME/device/model" 2>/dev/null | tr -s ' ')"
    DSER="$(lsblk -dn -o SERIAL "$dev" 2>/dev/null | tr -d ' ')"
    DSIZE="$(lsblk -dn -o SIZE "$dev" 2>/dev/null)"
    ROTA="$(cat "/sys/block/$DNAME/queue/rotational" 2>/dev/null)"
    DTIPO="no reportado"; [ "$ROTA" = "0" ] && DTIPO="SSD"; [ "$ROTA" = "1" ] && DTIPO="HDD (magnetico)"
    DBUS=""
    case "$DNAME" in nvme*) DBUS="NVMe";; sd*) DBUS="SATA/SCSI";; mmcblk*) DBUS="MMC";; *) DBUS="";; esac
    SMARTH=""; DTEMP=""; SALUD=100; EST="OK"; NOTA=""
    if command -v smartctl >/dev/null 2>&1; then
      SM="$(smartctl -H "$dev" 2>/dev/null)"
      SMARTH="$(echo "$SM" | grep -i 'overall-health' | sed 's/.*: //' | head -1)"
      DTEMP="$(smartctl -A "$dev" 2>/dev/null | awk '/Temperature_Celsius|Temperature:/{print $(NF-2); exit}')"
      if [ -n "$DTEMP" ] && echo "$DTEMP" | grep -q '^[0-9]*$'; then DTEMP="${DTEMP} ºC"; else DTEMP=""; fi
      if [ -n "$SMARTH" ] && ! echo "$SMARTH" | grep -qi 'PASSED\|OK'; then EST="CRITICO"; SALUD=15; NOTA="Salud SMART: $SMARTH"; fi
    else
      NOTA="SMART no disponible (instale smartmontools)"
    fi
    DPARTS="$(lsblk -ln -o NAME "$dev" 2>/dev/null | tail -n +2 | wc -l)"
    DET="$(esc "$DSIZE") · Modelo: $(esc "$DMODEL") · Tipo: $DTIPO${DBUS:+ · Bus: $DBUS} · Particiones: $DPARTS"
    [ -n "$DTEMP" ] && DET="$DET · Temp: $DTEMP"
    [ -n "$DTEMP" ] && [ "${DTEMP%% *}" -gt 60 ] 2>/dev/null && { EST="ATENCION"; SALUD=70; NOTA="$NOTA Temperatura elevada"; }
    add_item "Disco" "$(esc "$DMODEL")" "$DET" "$EST" "$SALUD" "S/N: $(esc "$DSER") · $NOTA"
    [ -z "$DISCO_RESUMEN" ] && DISCO_RESUMEN="$(esc "$DMODEL")" && DISCO_TIPO="$DTIPO $DBUS" && DISCO_TAM="$(esc "$DSIZE")"
  done < <(lsblk -dn -o PATH -e 7,11 2>/dev/null)
  # espacio libre raiz
  DF="$(df -h / 2>/dev/null | awk 'NR==2{print $2, $4, $5}')"
  DFTOT="$(echo "$DF" | awk '{print $1}')"; DFLIB="$(echo "$DF" | awk '{print $2}')"; DFPCT="$(echo "$DF" | awk '{print $3}' | tr -d '%')"
  ESTD="OK"; SALD="$DFPCT"; NOTAD=""
  [ "$DFPCT" -lt 10 ] 2>/dev/null && ESTD="ATENCION" && NOTAD="Poco espacio libre"
  [ "$DFPCT" -lt 5 ] 2>/dev/null && ESTD="CRITICO"
  add_item "Unidad" "/" "Total: $(esc "$DFTOT") · Libre: $(esc "$DFLIB") ($(esc "$DFPCT")%)" "$ESTD" "$SALD" "$NOTAD"
fi

# --- Bateria ---
BATEXISTE=false
if [ "$IS_MAC" = "false" ]; then
  for BAT in /sys/class/power_supply/BAT*; do
    [ -e "$BAT" ] || continue
    BATEXISTE=true
    BCAP="$(cat "$BAT/capacity" 2>/dev/null)"
    BSTAT="$(cat "$BAT/status" 2>/dev/null)"
    BTEC="$(cat "$BAT/technology" 2>/dev/null)"
    BVOL="$(awk '{printf "%.2f", $1/1000000}' "$BAT/voltage_now" 2>/dev/null)"
    BFULL=""; BDES=""
    [ -e "$BAT/charge_full" ] && BFULL="$(cat "$BAT/charge_full")" && BDES="$(cat "$BAT/charge_full_design")" && BU="µAh"
    [ -e "$BAT/energy_full" ] && BFULL="$(cat "$BAT/energy_full")" && BDES="$(cat "$BAT/energy_full_design")" && BU="µWh"
    ESTB="OK"; SALB="$BCAP"; NOTAB=""
    if [ -n "$BFULL" ] && [ -n "$BDES" ] && [ "$BDES" -gt 0 ] 2>/dev/null; then
      WEAR=$(awk "BEGIN{printf \"%.0f\", (1-$BFULL/$BDES)*100}")
      SALB=$((100-WEAR))
      ESTB="OK"; [ "$WEAR" -gt 20 ] && ESTB="ATENCION"; [ "$WEAR" -gt 40 ] && ESTB="CRITICO"
      NOTAB="Desgaste estimado: ${WEAR}% — Capacidad diseño $BDES $BU vs carga plena $BFULL $BU"
    fi
    add_item "Bateria" "Bateria ($(esc "$BTEC"))" "Carga: $(esc "$BCAP")% · Estado: $(esc "$BSTAT") · Voltaje: $(esc "$BVOL") V" "$ESTB" "$SALB" "$NOTAB"
  done
  if [ "$BATEXISTE" = "false" ]; then
    add_item "Enchufe / Alimentacion" "Fuente de poder" "Equipo sin bateria reportada: alimentacion por fuente interna" "OK" "100" "AC conectado: $(cat /sys/class/power_supply/A*/online 2>/dev/null | head -1)"
  else
    ACON="$(cat /sys/class/power_supply/A*/online 2>/dev/null | head -1)"
    [ "$ACON" = "1" ] && add_item "Enchufe / Alimentacion" "Enchufe" "Conectado a la corriente (adaptador CA)" "OK" "100" ""
  fi
fi
if [ "$IS_MAC" = "true" ]; then
  BH="$(system_profiler SPPowerDataType 2>/dev/null | grep -i 'health' | head -1 | awk -F': ' '{print $2}')"
  add_item "Bateria" "Salud de la bateria" "$(esc "$BH")" "OK" "100" ""
fi

# --- Temperaturas ---
if [ "$IS_MAC" = "false" ]; then
  for TZ in /sys/class/thermal/thermal_zone*; do
    [ -e "$TZ/temp" ] || continue
    TT="$(cat "$TZ/temp")"; TT=$(awk "BEGIN{printf \"%.0f\", $TT/1000}")
    TZN="$(cat "$TZ/type" 2>/dev/null)"
    [ "${TT:-0}" -lt 5 ] 2>/dev/null && continue
    ESTT="OK"; SALT=100; NOTAT=""
    [ "$TT" -gt 75 ] && { ESTT="ATENCION"; SALT=60; NOTAT="Temperatura elevada"; }
    [ "$TT" -gt 85 ] && { ESTT="CRITICO"; SALT=30; }
    add_item "Temperatura" "$(esc "$TZN")" "$TT ºC" "$ESTT" "$SALT" "$NOTAT"
  done
fi

# --- Video / Pantalla ---
if [ "$IS_MAC" = "false" ]; then
  XR="$(xrandr --current 2>/dev/null | grep ' connected' | head -3)"
  if [ -n "$XR" ]; then
    while IFS= read -r linea; do
      MRES="$(sed 's/.* connected //;s/(.*//' <<< "$linea" | awk '{print $1}')"
      MNAME="$(awk '{print $1}' <<< "$linea")"
      add_item "Video / Pantalla" "Monitor: $(esc "$MNAME")" "Resolución: $(esc "$MRES")" "OK" "100" ""
    done <<< "$XR"
  else
    add_item "Video / Pantalla" "Monitor" "Sesion grafica no disponible (consola/SSH): resolucion no leida" "OK" "100" ""
  fi
  GPU="$(lspci 2>/dev/null | grep -i 'vga\|3d\|display' | head -2 | sed 's/.*: //')"
  [ -n "$GPU" ] && add_item "Video / Pantalla" "GPU" "$(esc "$GPU")" "OK" "100" ""
fi

# --- Red ---
if [ "$IS_MAC" = "false" ]; then
  while IFS= read -r linea; do
    IFN="$(awk '{print $2}' <<< "$linea" | tr -d ':')"
    MAC="$(awk '{for(i=1;i<=NF;i++) if($i=="ether") print $(i+1)}' <<< "$linea")"
    [ "$IFN" = "lo" ] && continue
    add_item "Red" "$(esc "$IFN")" "MAC: $(esc "$MAC")" "OK" "100" ""
  done < <(ip -o link show 2>/dev/null)
fi

# ---------- veredicto y salud general ----------
WORST="OK"; SALUD_G=""
for it in "${ITEMS[@]}"; do
  IFS='|' read -r sec nom det est sal no <<< "$it"
  [ "$est" = "CRITICO" ] && WORST="CRITICO"
  [ "$est" = "ATENCION" ] && [ "$WORST" != "CRITICO" ] && WORST="ATENCION"
  if [ -n "$sal" ] && [ "$sal" != "-" ]; then
    [ -z "$SALUD_G" ] && SALUD_G=$sal
    [ "$sal" -lt "$SALUD_G" ] 2>/dev/null && SALUD_G=$sal
  fi
done
VEREDICTO="TODO EN ORDEN"; [ "$WORST" = "ATENCION" ] && VEREDICTO="REQUIERE REVISION"; [ "$WORST" = "CRITICO" ] && VEREDICTO="REQUIERE ATENCION URGENTE"

# ---------- generacion del Word ----------
OUTDIR="$DIR/Informes"
MODELOFILE="$(echo "${MODELO:-Equipo}" | tr -c 'a-zA-Z0-9() ' '_' | tr -s ' ')"
if [ -n "$SNEQ" ]; then MODELOFILE="$MODELOFILE ($SNEQ)"; fi
mkdir -p "$OUTDIR/$MODELOFILE"
DOC="$OUTDIR/$MODELOFILE/$STAMP.doc"

esc_sec() { echo "$1"; }

TABLAS=""
SEC_ANT=""
for it in "${ITEMS[@]}"; do
  IFS='|' read -r sec nom det est sal no <<< "$it"
  if [ "$sec" != "$SEC_ANT" ]; then
    [ -n "$SEC_ANT" ] && TABLAS="$TABLAS</table>"
    CLS_E=$(sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' <<< "$sec")
    TABLAS="$TABLAS<h3>$CLS_E</h3><table><tr><th style='width:20%;'>Componente</th><th style='width:28%;'>Detalle</th><th style='width:10%;'>Estado</th><th style='width:8%;'>Salud</th><th style='width:34%;'>Observaciones</th></tr>"
    SEC_ANT="$sec"
  fi
  CLS_N=$(sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' <<< "$nom")
  CLS_D="$det"; CLS_NO="$no"
  ESTW="OK"; [ "$est" = "ATENCION" ] && ESTW="ATENCION"; [ "$est" = "CRITICO" ] && ESTW="CRITICO"
  ROWCLS=""; [ "$est" != "OK" ] && ROWCLS=" class='hl'"
  ESTAR=""; [ "$est" != "OK" ] && ESTAR="&#9733; "
  SALC="$sal"; [ -z "$sal" ] && SALC="&mdash;"
  NOC="$no"; [ -z "$no" ] && NOC="&mdash;"
  TABLAS="$TABLAS<tr$ROWCLS><td><b>$ESTAR$CLS_N</b></td><td>$CLS_D</td><td><span class=\"$(echo $est | tr 'A-Z' 'a-z')\">$ESTW</span></td><td>$SALC</td><td><i>$NOC</i></td></tr>"
done
TABLAS="$TABLAS</table>"

DESTACADOS=""
for it in "${ITEMS[@]}"; do
  IFS='|' read -r sec nom det est sal no <<< "$it"
  if [ "$est" != "OK" ]; then
    CLSC="warn"; [ "$est" = "CRITICO" ] && CLSC="crit"
    DESTACADOS="$DESTACADOS<li class=\"$CLSC\"><b>$nom</b>: $det. <i>$no</i></li>"
  fi
done
[ -z "$DESTACADOS" ] && DESTACADOS="<p class='ok'>No se detectaron problemas relevantes en los componentes analizados.</p>"

ERRHTML=""
if [ ${#ERRORES[@]} -gt 0 ]; then
  ERRHTML="<h2>Registro de errores del análisis</h2><p>Se registraron <b>${#ERRORES[@]}</b> error(es):</p><ul>"
  for e in "${ERRORES[@]}"; do ERRHTML="$ERRHTML<li>$(esc "$e")</li>"; done
  ERRHTML="$ERRHTML</ul>"
else
  ERRHTML="<h2>Registro de errores del análisis</h2><p class='ok'>No se registraron errores durante el análisis.</p>"
fi

SGTXT="$SALUD_G"; [ -z "$SALUD_G" ] && SGTXT="&mdash;"

{
  echo "<html xmlns:o='urn:schemas-microsoft-com:office:office' xmlns:w='urn:schemas-microsoft-com:office:word' xmlns='http://www.w3.org/TR/REC-html40'><head><meta charset='utf-8'><title>Informe</title>"
  echo "<style>@page{size:21cm 29.7cm;margin:2cm;}body{font-family:Calibri,Arial;font-size:11pt;color:#1a1a1a;}h1{color:#0B3C5D;font-size:20pt;margin:0;}.empresa{color:#0B3C5D;font-size:22pt;font-weight:bold;letter-spacing:2px;}.empresa-sub{color:#666;font-size:10pt;}h2{color:#0B3C5D;font-size:14pt;border-bottom:2px solid #0B3C5D;padding-bottom:3px;margin-top:22px;}table{border-collapse:collapse;width:100%;font-size:10pt;}th{background:#0B3C5D;color:#fff;border:1px solid #7f9db9;padding:4px 8px;text-align:left;}td{border:1px solid #7f9db9;padding:4px 8px;vertical-align:top;}.ok{color:#1e7d32;font-weight:bold;}.warn{color:#B26B00;font-weight:bold;}.crit{color:#C00000;font-weight:bold;}.hl{background:#FFF3CD;}.meta-tbl td{border:0;padding:2px 10px 2px 0;font-size:10pt;}li{margin:3px 0;}.pie{color:#666;font-size:9pt;border-top:1px solid #999;margin-top:26px;padding-top:6px;}</style></head><body>"
  echo "<p class='empresa'>VINADER COMPUTACIÓN</p>"
  echo "<p class='empresa-sub'>Servicio técnico — Informe de auditoría de componentes ($OS_TIPO)</p>"
  echo "<h1>Informe de estado del equipo</h1>"
  echo "<p><b>Veredicto general: $VEREDICTO</b> &nbsp;&mdash;&nbsp; <b>Salud general del sistema: $SGTXT%</b></p>"
  echo "<table class='meta-tbl'><tr><td><b>Equipo:</b></td><td>$(esc "$MODELO")</td><td><b>Fecha del análisis:</b></td><td>$FECHA</td></tr>"
  echo "<tr><td><b>Fabricante:</b></td><td>$(esc "$FAB")</td><td><b>Sistema:</b></td><td>$ADDITEM_SIS</td></tr>"
  echo "<tr><td><b>Memoria RAM:</b></td><td>$(esc "$RAM_TOTAL") ${RAM_TIPO:+$RAM_TIPO }${RAM_SPD:+· $RAM_SPD MHz}</td><td><b>S/N del equipo:</b></td><td>$(esc "$SNEQ")</td></tr>"
  [ -n "$DISCO_TAM" ] && echo "<tr><td><b>Almacenamiento:</b></td><td>$(esc "$DISCO_TAM") ${DISCO_TIPO:+$DISCO_TIPO — }$(esc "$DISCO_RESUMEN")</td><td><b>Tipo:</b></td><td>$OS_TIPO</td></tr>"
  echo "</table>"
  echo "<h2>Lo más importante (resumen destacado)</h2><ul>$DESTACADOS</ul>"
  echo "<h2>Detalle completo de componentes</h2><p style='font-size:9pt;color:#666;'>Se muestra <b>toda</b> la información. Filas con fondo amarillo y &#9733; requieren atención.</p>"
  echo "$TABLAS"
  echo "$ERRHTML"
  echo "<p class='pie'>Informe generado automáticamente por VINADER.sh (auditoría portable de Vinader Computación) el $FECHA.</p>"
  echo "</body></html>"
} > "$DOC"
echo "  [OK] Word guardado: $DOC"

# ---------- panel HTML ----------
PANEL="$OUTDIR/$MODELOFILE/$STAMP.html"
{
  echo "<html><head><meta charset='utf-8'><title>Vinader Computacion</title><style>body{font-family:'Segoe UI',Arial;background:#0f172a;color:#e2e8f0;margin:0;padding:20px;}h1{color:#7dd3fc;font-size:22px;}h2{color:#38bdf8;}.card{background:#1e293b;border:1px solid #334155;border-radius:10px;padding:16px;margin-bottom:12px;}table{width:100%;border-collapse:collapse;font-size:13px;}th{background:#0c4a6e;color:#bae6fd;text-align:left;padding:6px 8px;}td{border-bottom:1px solid #334155;padding:6px 8px;}.ok{color:#4ade80;font-weight:700;}.warn{color:#fbbf24;font-weight:700;}.crit{color:#f87171;font-weight:700;}.imp td{background:#3b2a12;}.meta{font-size:13px;color:#94a3b8;}</style></head><body>"
  echo "<h1>VINADER COMPUTACIÓN — Resultado del análisis</h1><div class='meta'>$OS_TIPO · $FECHA</div>"
  echo "<div class='card'><b>Salud general del sistema: $SGTXT%</b> · Veredicto: <b>$VEREDICTO</b> · Equipo: $(esc "$MODELO") · RAM: $(esc "$RAM_TOTAL") ${RAM_TIPO:+$RAM_TIPO} ${RAM_SPD:+· $RAM_SPD MHz} · Almacenamiento: $(esc "$DISCO_TAM") ${DISCO_TIPO:+$DISCO_TIPO} $(esc "$DISCO_RESUMEN")</div>"
  echo "$TABLAS"
  echo "$ERRHTML"
  echo "</body></html>"
} > "$PANEL"

# abrir el panel
( xdg-open "$PANEL" 2>/dev/null || open "$PANEL" 2>/dev/null ) &

echo "  [OK] Panel abierto en el navegador."
echo "  [LISTO] Informes en: $OUTDIR/$MODELOFILE"
if [ "$(id -u)" = "0" ]; then sleep 1; fi
