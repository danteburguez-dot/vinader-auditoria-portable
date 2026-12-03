package com.vinader.auditoria;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.ContentResolver;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Point;
import android.hardware.Sensor;
import android.hardware.SensorManager;
import android.net.Uri;
import android.os.BatteryManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.StatFs;
import android.provider.DocumentsContract;
import android.webkit.JavascriptInterface;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.Toast;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.OutputStream;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

public class MainActivity extends Activity {

    private WebView wv;
    private SharedPreferences prefs;
    private static final int REQ_FOLDER = 101;
    private boolean pendingSave = false;
    private final List<String[]> items = new ArrayList<String[]>();   // seccion, nombre, detalle, estado, nota
    private final List<String[]> errores = new ArrayList<String[]>(); // hora, modulo, mensaje
    private String veredicto = "SIN DATOS";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        prefs = getSharedPreferences("vinader", MODE_PRIVATE);
        wv = new WebView(this);
        WebSettings ws = wv.getSettings();
        ws.setJavaScriptEnabled(true);
        wv.addJavascriptInterface(this, "Android");
        setContentView(wv);
        loadHtml(htmlWelcome(null, null));
    }

    // ================= utilidades =================

    private String cfg(String k) {
        return prefs.getString(k, "");
    }

    private void logErr(String src, String msg) {
        errores.add(new String[]{
            new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date()),
            src, String.valueOf(msg)
        });
    }

    private void toast(final String s) {
        runOnUiThread(new Runnable() { public void run() {
            Toast.makeText(MainActivity.this, s, Toast.LENGTH_LONG).show();
        }});
    }

    private void loadHtml(final String html) {
        runOnUiThread(new Runnable() { public void run() {
            wv.loadDataWithBaseURL(null, html, "text/html", "utf-8", null);
        }});
    }

    private static String esc(String s) {
        if (s == null) s = "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");
    }

    private static String gb(long b) {
        if (b >= 1073741824L) return (Math.round(b / 107374182.4) / 10.0) + " GB";
        return Math.round(b / 1048576.0) + " MB";
    }

    private static String tr(String s) {
        return (s == null) ? "" : s.trim();
    }

    private String sysfs(String... paths) {
        for (String p : paths) {
            try {
                File f = new File(p);
                if (f.exists() && f.canRead()) {
                    FileInputStream in = new FileInputStream(f);
                    ByteArrayOutputStream bo = new ByteArrayOutputStream();
                    byte[] buf = new byte[4096];
                    int r;
                    while ((r = in.read(buf)) > 0) bo.write(buf, 0, r);
                    in.close();
                    String s = bo.toString("UTF-8").trim();
                    if (s.length() > 0) return s;
                }
            } catch (Throwable t) { /* siguiente ruta */ }
        }
        return null;
    }

    private String sysfsLine(String path, String key) {
        try {
            File f = new File(path);
            if (!f.exists() || !f.canRead()) return null;
            FileInputStream in = new FileInputStream(f);
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int r;
            while ((r = in.read(buf)) > 0) bo.write(buf, 0, r);
            in.close();
            String[] lines = bo.toString("UTF-8").split("\n");
            for (String ln : lines) {
                if (ln.startsWith(key)) {
                    int i = ln.indexOf(':');
                    if (i >= 0 && i + 1 < ln.length()) return ln.substring(i + 1).trim();
                }
            }
        } catch (Throwable t) { /* sin dato */ }
        return null;
    }

    private static String shortName(String s) {
        s = tr(s);
        if (s.length() > 42) s = s.substring(0, 42) + "...";
        return s;
    }

    private static String healthName(int h) {
        switch (h) {
            case 2: return "Buena";
            case 3: return "Sobrecalentada";
            case 4: return "Muerta";
            case 5: return "Sobrevoltaje";
            case 6: return "Fria (fallo)";
            case 7: return "Error del sensor";
            default: return "Desconocida (codigo " + h + ")";
        }
    }

    private static String statusName(int s) {
        switch (s) {
            case 2: return "Cargando";
            case 3: return "Descargando";
            case 4: return "No cargando";
            case 5: return "Llena";
            default: return "Desconocido";
        }
    }

    // ================= recopilacion de datos =================

    private void recopilar() {
        // --- Equipo / Sistema ---
        items.add(new String[]{"Equipo", "Modelo",
            esc(tr(Build.MANUFACTURER)) + " " + esc(tr(Build.MODEL)) + " &middot; Marca: " + esc(tr(Build.BRAND))
            + " &middot; C&oacute;digo: " + esc(tr(Build.DEVICE)) + "/" + esc(tr(Build.PRODUCT)), "OK", ""});
        items.add(new String[]{"Equipo", "Sistema",
            "Android " + Build.VERSION.RELEASE + " (SDK " + Build.VERSION.SDK_INT + ") &middot; Parche seguridad: "
            + esc(tr(Build.VERSION.SECURITY_PATCH)), "OK", "Build: " + esc(tr(Build.DISPLAY))});
        items.add(new String[]{"Equipo", "Identificador", "Fingerprint: " + esc(tr(Build.FINGERPRINT)), "OK", ""});

        // --- Bateria ---
        try {
            IntentFilter ifb = new IntentFilter(Intent.ACTION_BATTERY_CHANGED);
            android.content.Intent bf = registerReceiver(null, ifb);
            if (bf != null) {
                int level = bf.getIntExtra("level", -1);
                int scale = bf.getIntExtra("scale", 100);
                int health = bf.getIntExtra("health", 1);
                int status = bf.getIntExtra("status", 1);
                int temp = bf.getIntExtra("temperature", -999);
                int volt = bf.getIntExtra("voltage", -1);
                String tech = bf.getStringExtra("technology");
                String pct = (level >= 0) ? (Math.round(level * 100f / Math.max(1, scale)) + "%") : "?";
                String est = "OK";
                String nota = "";
                if (health == 3 || health == 4 || health == 7) {
                    est = "CRITICO"; nota = "Salud de bateria: " + healthName(health);
                } else if (health != 2 && health != 1) {
                    est = "ATENCION"; nota = "Salud de bateria: " + healthName(health);
                }
                if (temp > 450) {
                    if (!est.equals("CRITICO")) est = "ATENCION";
                    nota = nota.isEmpty() ? "" : nota + " &middot; ";
                    nota += "Temperatura elevada";
                }
                StringBuilder det = new StringBuilder();
                det.append("Carga ").append(pct).append(" &middot; Estado: ").append(statusName(status));
                if (tech != null && tr(tech).length() > 0) det.append(" &middot; Qu&iacute;mica: ").append(esc(tr(tech)));
                if (volt > 0) det.append(" &middot; Voltaje: ").append(volt / 1000f).append(" V");
                if (temp > -900) det.append(" &middot; ").append(temp / 10f).append(" &deg;C");
                items.add(new String[]{"Bateria", "Estado de la bateria", det.toString(), est, nota});

                String full = sysfs("/sys/class/power_supply/battery/charge_full",
                                   "/sys/class/power_supply/bms/charge_full",
                                   "/sys/class/power_supply/battery/energy_full",
                                   "/sys/class/power_supply/battery/energy_full_eff");
                String design = sysfs("/sys/class/power_supply/battery/charge_full_design",
                                      "/sys/class/power_supply/bms/charge_full_design",
                                      "/sys/class/power_supply/battery/energy_full_design");
                if (full != null && design != null) {
                    try {
                        long f = Long.parseLong(tr(full));
                        long d = Long.parseLong(tr(design));
                        if (f > 0 && d > 0) {
                            int wear = (int) Math.round((1 - (double) f / d) * 100);
                            String est2 = wear > 40 ? "CRITICO" : (wear > 20 ? "ATENCION" : "OK");
                            String unidad = full.toLowerCase(Locale.US).startsWith("e") ? "uWh" : "uAh";
                            items.add(new String[]{"Bateria", "Salud / desgaste",
                                "Dise&ntilde;o: " + d + " " + unidad + " &middot; Carga plena actual: " + f + " " + unidad,
                                est2, "Desgaste estimado: " + wear + "%"
                                    + (est2.equals("OK") ? "" : " &mdash; conviene evaluar reemplazo")});
                        }
                    } catch (NumberFormatException nf) {
                        logErr("Bateria (sysfs)", String.valueOf(nf));
                    }
                } else {
                    items.add(new String[]{"Bateria", "Salud / desgaste",
                        "Este telefono no reporta capacidad de diseno/carga plena al sistema", "OK",
                        "No se pudo estimar el desgaste"});
                }
            }
        } catch (Throwable t) { logErr("Bateria", String.valueOf(t)); }

        // --- RAM / CPU ---
        try {
            ActivityManager am = (ActivityManager) getSystemService(ACTIVITY_SERVICE);
            ActivityManager.MemoryInfo mi = new ActivityManager.MemoryInfo();
            am.getMemoryInfo(mi);
            long totalGB = mi.totalMem / 1073741824L;
            long availGB = mi.availMem / 1073741824L;
            int pct = (int) Math.round(mi.availMem * 100.0 / Math.max(1L, mi.totalMem));
            String est = pct < 15 ? "ATENCION" : "OK";
            items.add(new String[]{"Memoria RAM", "RAM",
                "Total: " + totalGB + " GB &middot; Disponible: " + availGB + " GB (" + pct + "%)", est,
                est.equals("OK") ? "" : "Poca memoria disponible en este momento"});
            String gl = null;
            try { gl = am.getDeviceConfigurationInfo().getGlEsVersion(); } catch (Throwable t2) { /* n/a */ }
            items.add(new String[]{"Procesador", "Detalles",
                "Nucleos CPU: " + Runtime.getRuntime().availableProcessors()
                + " &middot; Arquitectura: " + Build.SUPPORTED_ABIS[0]
                + (gl != null ? " &middot; GLES: " + gl : ""), "OK", ""});
        } catch (Throwable t) { logErr("RAM/CPU", String.valueOf(t)); }

        String hw = sysfsLine("/proc/cpuinfo", "Hardware");
        if (hw == null) hw = sysfsLine("/proc/cpuinfo", "model name");
        if (hw != null) {
            items.add(new String[]{"Procesador", "Chip (SoC)", esc(shortName(hw)), "OK", ""});
        }

        // --- Almacenamiento ---
        try {
            StatFs sf = new StatFs(Environment.getDataDirectory().getAbsolutePath());
            long total = sf.getTotalBytes();
            long free = sf.getAvailableBytes();
            int pct = (int) Math.round(free * 100.0 / Math.max(1L, total));
            String est = pct < 5 ? "CRITICO" : (pct < 10 ? "ATENCION" : "OK");
            items.add(new String[]{"Almacenamiento", "Memoria interna",
                "Total: " + gb(total) + " &middot; Libre: " + gb(free) + " (" + pct + "%)", est,
                est.equals("OK") ? "" : "Poco espacio libre"});
        } catch (Throwable t) { logErr("Almacenamiento", String.valueOf(t)); }

        // --- Pantalla ---
        try {
            Point p = new Point();
            getWindowManager().getDefaultDisplay().getRealSize(p);
            int dpi = getResources().getDisplayMetrics().densityDpi;
            items.add(new String[]{"Pantalla", "Resolucion",
                p.x + " x " + p.y + " px &middot; Densidad: " + dpi + " dpi", "OK", ""});
        } catch (Throwable t) { logErr("Pantalla", String.valueOf(t)); }

        // --- Sensores ---
        try {
            SensorManager sm = (SensorManager) getSystemService(SENSOR_SERVICE);
            List<Sensor> ls = sm.getSensorList(Sensor.TYPE_ALL);
            StringBuilder sb = new StringBuilder();
            int n = Math.min(8, ls.size());
            for (int i = 0; i < n; i++) {
                if (i > 0) sb.append(" &middot; ");
                sb.append(esc(shortName(ls.get(i).getName())));
            }
            items.add(new String[]{"Sensores", "Sensores (" + ls.size() + ")", sb.toString(), "OK", ""});
        } catch (Throwable t) { logErr("Sensores", String.valueOf(t)); }
    }

    private String worst() {
        String w = "OK";
        for (String[] it : items) {
            if (it[3].equals("CRITICO")) return "CRITICO";
            if (it[3].equals("ATENCION")) w = "ATENCION";
        }
        return w;
    }

    // ================= HTML =================

    private static final String CSS =
        "<style>body{font-family:'Segoe UI',Arial;background:#0f172a;color:#e2e8f0;margin:0;padding:16px;}"
        + "h1{color:#7dd3fc;font-size:21px;margin:0 0 2px 0;}"
        + ".sub{color:#64748b;font-size:12px;margin-bottom:14px;}"
        + ".card{background:#1e293b;border:1px solid #334155;border-radius:10px;padding:14px;margin-bottom:10px;}"
        + ".btn{display:block;width:100%;border:0;border-radius:8px;padding:13px;font-size:15px;font-weight:600;margin-top:8px;color:#fff;}"
        + ".ok{background:#16a34a;}.no{background:#475569;}.blue{background:#0284c7;}.warn{background:#b45309;}"
        + ".meta{font-size:12px;color:#94a3b8;}"
        + "table{width:100%;border-collapse:collapse;font-size:12px;margin-top:6px;}"
        + "th{background:#0c4a6e;color:#bae6fd;text-align:left;padding:6px 8px;}"
        + "td{border-bottom:1px solid #334155;padding:6px 8px;vertical-align:top;}"
        + ".imp td{background:#3b2a12;}.imp td:first-child{border-left:3px solid #fbbf24;}"
        + ".sok{color:#4ade80;font-weight:700;}.swarn{color:#fbbf24;font-weight:700;}.scrit{color:#f87171;font-weight:700;}"
        + "input{width:100%;background:#0f172a;color:#e2e8f0;border:1px solid #475569;border-radius:6px;padding:9px;font-size:14px;}"
        + "label{display:block;color:#94a3b8;font-size:12px;margin:10px 0 3px 0;}"
        + ".msg{font-size:13px;margin-bottom:8px;}"
        + "</style>";

    private String head() {
        return "<!DOCTYPE html><html><head><meta charset='utf-8'>"
            + "<meta name='viewport' content='width=device-width, initial-scale=1'>" + CSS + "</head><body>";
    }

    private String htmlWelcome(String msg, String msgCls) {
        return head()
            + "<h1>VINADER COMPUTACI&Oacute;N</h1><div class='sub'>Auditor&iacute;a Android &mdash; v1.0</div>"
            + (msg != null ? "<div class='card msg " + msgCls + "'>" + msg + "</div>" : "")
            + "<div class='card'>"
            + "<p style='font-size:16px;margin-top:0;'>Esta app analiza los componentes de este tel&eacute;fono y genera un informe Word que se guarda en tu memoria USB (OTG).</p>"
            + "<p class='meta'>&bull; Se lee: modelo, versi&oacute;n de Android, bater&iacute;a (salud y desgaste), RAM, almacenamiento, pantalla y sensores.<br>"
            + "&bull; Primera vez: el tel&eacute;fono pedir&aacute; elegir la carpeta del pendrive (solo una vez por tel&eacute;fono).<br>"
            + "&bull; Los informes quedan en la carpeta Informes del USB, con fecha y hora exacta.</p>"
            + "<button class='btn ok' onclick='Android.startScan()'>Analizar este tel&eacute;fono</button>"
            + "<button class='btn warn' onclick='Android.openSettings()'>Configuraci&oacute;n</button>"
            + "</div></body></html>";
    }

    private String estadoHtml(String e) {
        if (e.equals("CRITICO")) return "<span class='scrit'>&#9679; CR&Iacute;TICO</span>";
        if (e.equals("ATENCION")) return "<span class='swarn'>&#9679; ATENCI&Oacute;N</span>";
        return "<span class='sok'>&#9679; OK</span>";
    }

    private String htmlResults() {
        StringBuilder t = new StringBuilder();
        t.append(head());
        t.append("<h1>VINADER COMPUTACI&Oacute;N</h1><div class='sub'>Resultado del an&aacute;lisis &mdash; ")
         .append(new SimpleDateFormat("dd/MM/yyyy HH:mm", Locale.US).format(new Date())).append("</div>");

        String vCls = veredicto.equals("CRITICO") ? "scrit" : (veredicto.equals("ATENCION") ? "swarn" : "sok");
        String vTxt = veredicto.equals("CRITICO") ? "REQUIERE ATENCI&Oacute;N URGENTE"
            : (veredicto.equals("ATENCION") ? "REQUIERE REVISI&Oacute;N" : "TODO EN ORDEN");
        t.append("<div class='card'><p style='margin:0 0 4px 0;font-size:16px;'>Diagn&oacute;stico general: <span class='")
          .append(vCls).append("'>").append(vTxt).append("</span></p><div class='meta'>").append(esc(Build.MANUFACTURER))
          .append(" ").append(esc(Build.MODEL)).append(" &middot; Android ").append(Build.VERSION.RELEASE)
          .append(" &middot; T&eacute;cnico: ").append(esc(cfg("tecnico").isEmpty() ? "No indicado" : cfg("tecnico"))).append("</div>");

        List<String[]> dest = new ArrayList<String[]>();
        for (String[] it : items) if (!it[3].equals("OK")) dest.add(it);
        if (!dest.isEmpty()) {
            t.append("<ul style='margin:8px 0 0 18px;padding:0;'>");
            for (String[] d : dest) {
                String dc = d[3].equals("CRITICO") ? "scrit" : "swarn";
                t.append("<li><span class='").append(dc).append("'>").append(d[3]).append("</span> <b>")
                 .append(esc(d[1])).append("</b>: ").append(d[2]).append(". <i>").append(d[4]).append("</i></li>");
            }
            t.append("</ul>");
        } else {
            t.append("<p class='sok' style='margin:6px 0 0 0;'>No se detectaron problemas relevantes.</p>");
        }
        t.append("</div>");

        if (!errores.isEmpty()) {
            t.append("<div class='card'><span class='scrit' style='font-weight:700;'>Errores registrados (")
             .append(errores.size()).append(")</span><ul style='margin:6px 0 0 18px;padding:0;'>");
            for (String[] e : errores) {
                t.append("<li><b>").append(e[0]).append("</b> &mdash; ").append(esc(e[1])).append(": ").append(esc(e[2])).append("</li>");
            }
            t.append("</ul><div class='meta'>Este registro tambi&eacute;n va al final del informe Word.</div></div>");
        }

        List<String> secciones = new ArrayList<String>();
        for (String[] it : items) {
            if (secciones.isEmpty() || !secciones.get(secciones.size() - 1).equals(it[0])) secciones.add(it[0]);
        }
        t.append("<div class='card'>");
        for (String sec : secciones) {
            t.append("<table><tr><th colspan='4'>").append(esc(sec)).append("</th></tr>");
            for (String[] it : items) {
                if (!it[0].equals(sec)) continue;
                t.append("<tr").append(it[3].equals("OK") ? "" : " class='imp'").append("><td><b>")
                 .append(it[3].equals("OK") ? "" : "&#9733; ").append(esc(it[1])).append("</b></td><td>")
                 .append(it[2]).append("</td><td>").append(estadoHtml(it[3])).append("</td><td><i>")
                 .append(it[4]).append("</i></td></tr>");
            }
            t.append("</table>");
        }
        t.append("</div>");

        t.append("<div class='card'>");
        t.append("<button class='btn ok' onclick='Android.saveWord()'>&#128190; Guardar informe Word en el USB</button>");
        t.append("<button class='btn warn' onclick='Android.openSettings()'>&#9881; Configuraci&oacute;n</button>");
        t.append("<button class='btn no' onclick='Android.startScan()'>&#8635; Analizar de nuevo</button>");
        if (cfg("treeUri").isEmpty()) t.append("<div class='meta' style='margin-top:6px;'>Primera vez: se abrir&aacute; el selector para elegir la carpeta del pendrive (una sola vez).</div>");
        t.append("</div></body></html>");
        return t.toString();
    }

    private String htmlSettings(String msg, String msgCls) {
        StringBuilder t = new StringBuilder();
        t.append(head());
        t.append("<h1>VINADER COMPUTACI&Oacute;N</h1><div class='sub'>Configuraci&oacute;n (guardada en el tel&eacute;fono)</div>");
        if (msg != null) t.append("<div class='card msg ").append(msgCls).append("'>").append(msg).append("</div>");
        t.append("<div class='card'>");
        t.append("<label>Nombre del t&eacute;cnico (aparece en el informe)</label><input id='c' value='").append(esc(cfg("tecnico"))).append("'>");
        t.append("<label>Modo 100% autom&aacute;tico</label><input id='a' value='").append(cfg("auto").equals("0") ? "0" : "1").append("'>")
         .append("<div class='meta'>1 = guarda el Word solo al terminar el analisis (si ya elegiste la carpeta del USB). 0 = manual.</div>");
        t.append("<button class='btn ok' onclick=\"Android.saveCfg(document.getElementById('c').value,document.getElementById('a').value)\">Guardar configuraci&oacute;n</button>");
        t.append("</div></body></html>");
        return t.toString();
    }

    // ================= informe Word =================

    private String estadoWord(String e) {
        if (e.equals("CRITICO")) return "<span class=\"crit\">CRITICO</span>";
        if (e.equals("ATENCION")) return "<span class=\"warn\">ATENCION</span>";
        return "<span class=\"ok\">OK</span>";
    }

    private String wordHtml() {
        String f = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss", Locale.US).format(new Date());
        String tecnico = cfg("tecnico").isEmpty() ? "No indicado" : cfg("tecnico");
        StringBuilder h = new StringBuilder();
        h.append("<html xmlns:o='urn:schemas-microsoft-com:office:office' xmlns:w='urn:schemas-microsoft-com:office:word' xmlns='http://www.w3.org/TR/REC-html40'><head><meta charset='utf-8'><title>Informe</title>");
        h.append("<style>@page{size:21cm 29.7cm;margin:2cm;}body{font-family:Calibri,Arial;font-size:11pt;color:#1a1a1a;}")
          .append("h1{color:#0B3C5D;font-size:20pt;margin:0;}.empresa{color:#0B3C5D;font-size:22pt;font-weight:bold;letter-spacing:2px;}")
          .append(".empresa-sub{color:#666;font-size:10pt;}h2{color:#0B3C5D;font-size:14pt;border-bottom:2px solid #0B3C5D;padding-bottom:3px;margin-top:22px;}")
          .append("table{border-collapse:collapse;width:100%;font-size:10pt;}th{background:#0B3C5D;color:#fff;border:1px solid #7f9db9;padding:4px 8px;text-align:left;}")
          .append("td{border:1px solid #7f9db9;padding:4px 8px;vertical-align:top;}")
          .append(".ok{color:#1e7d32;font-weight:bold;}.warn{color:#B26B00;font-weight:bold;}.crit{color:#C00000;font-weight:bold;}")
          .append(".hl{background:#FFF3CD;}.meta-tbl td{border:0;padding:2px 10px 2px 0;font-size:10pt;}")
          .append("li{margin:3px 0;}.pie{color:#666;font-size:9pt;border-top:1px solid #999;margin-top:26px;padding-top:6px;}")
          .append(".v-ok{color:#1e7d32;}.v-warn{color:#B26B00;}.v-crit{color:#C00000;}</style></head><body>");
        h.append("<p class='empresa'>VINADER COMPUTACI&Oacute;N</p>");
        h.append("<p class='empresa-sub'>Servicio t&eacute;cnico &mdash; Informe de auditor&iacute;a de componentes (Android)</p>");
        String vTxt = veredicto.equals("CRITICO") ? "REQUIERE ATENCION URGENTE"
            : (veredicto.equals("ATENCION") ? "REQUIERE REVISION" : "TODO EN ORDEN");
        String vCls = veredicto.equals("CRITICO") ? "v-crit" : (veredicto.equals("ATENCION") ? "v-warn" : "v-ok");
        h.append("<h1>Informe de estado del tel&eacute;fono</h1>");
        h.append("<p><b>Veredicto general: <span class='").append(vCls).append("'>").append(vTxt).append("</span></b></p>");
        h.append("<table class='meta-tbl'>");
        h.append("<tr><td><b>Equipo:</b></td><td>").append(esc(Build.MANUFACTURER)).append(" ").append(esc(Build.MODEL))
          .append("</td><td><b>Fecha:</b></td><td>").append(f).append("</td></tr>");
        h.append("<tr><td><b>Sistema:</b></td><td>Android ").append(Build.VERSION.RELEASE).append(" (SDK ")
          .append(Build.VERSION.SDK_INT).append(")</td><td><b>T&eacute;cnico:</b></td><td>").append(esc(tecnico)).append("</td></tr>");
        h.append("<tr><td><b>Parche de seguridad:</b></td><td>").append(esc(tr(Build.VERSION.SECURITY_PATCH)))
          .append("</td><td><b>Build:</b></td><td>").append(esc(tr(Build.DISPLAY))).append("</td></tr>");
        h.append("</table>");

        List<String[]> dest = new ArrayList<String[]>();
        for (String[] it : items) if (!it[3].equals("OK")) dest.add(it);
        h.append("<h2>Lo m&aacute;s importante (resumen destacado)</h2>");
        if (!dest.isEmpty()) {
            h.append("<ul>");
            for (String[] d : dest) {
                String dc = d[3].equals("CRITICO") ? "crit" : "warn";
                h.append("<li class='").append(dc).append("'><b>").append(esc(d[1])).append("</b>: ").append(d[2])
                 .append(". <i>").append(d[4]).append("</i></li>");
            }
            h.append("</ul>");
        } else {
            h.append("<p class='ok'>No se detectaron problemas relevantes en los componentes analizados.</p>");
        }

        h.append("<h2>Detalle completo de componentes</h2>");
        h.append("<p style='font-size:9pt;color:#666;'>Se muestra <b>toda</b> la informaci&oacute;n le&iacute;da. Las filas con fondo amarillo y &#9733; requieren atenci&oacute;n.</p>");
        List<String> secciones = new ArrayList<String>();
        for (String[] it : items) {
            if (secciones.isEmpty() || !secciones.get(secciones.size() - 1).equals(it[0])) secciones.add(it[0]);
        }
        for (String sec : secciones) {
            h.append("<h3 style='color:#0B3C5D;font-size:11pt;text-transform:uppercase;margin:16px 0 4px 0;'>").append(esc(sec)).append("</h3>");
            h.append("<table><tr><th style='width:22%;'>Componente</th><th style='width:34%;'>Detalle</th><th style='width:11%;'>Estado</th><th style='width:33%;'>Observaciones</th></tr>");
            for (String[] it : items) {
                if (!it[0].equals(sec)) continue;
                h.append("<tr").append(it[3].equals("OK") ? "" : " class='hl'").append("><td><b>")
                 .append(it[3].equals("OK") ? "" : "&#9733; ").append(esc(it[1])).append("</b></td><td>").append(it[2])
                 .append("</td><td>").append(estadoWord(it[3])).append("</td><td><i>").append(it[4]).append("</i></td></tr>");
            }
            h.append("</table>");
        }

        h.append("<h2>Registro de errores del an&aacute;lisis</h2>");
        if (!errores.isEmpty()) {
            h.append("<p>Se registraron <b>").append(errores.size()).append("</b> error(es). Detalle t&eacute;cnico:</p>");
            h.append("<table><tr><th style='width:5%;'>#</th><th style='width:13%;'>Hora</th><th style='width:32%;'>M&oacute;dulo</th><th>Descripci&oacute;n</th></tr>");
            for (int i = 0; i < errores.size(); i++) {
                String[] e = errores.get(i);
                h.append("<tr><td>").append(i + 1).append("</td><td>").append(e[0]).append("</td><td>")
                 .append(esc(e[1])).append("</td><td>").append(esc(e[2])).append("</td></tr>");
            }
            h.append("</table>");
        } else {
            h.append("<p class='ok'>No se registraron errores durante el an&aacute;lisis.</p>");
        }
        h.append("<p class='pie'>Informe generado autom&aacute;ticamente por la app Android de auditor&iacute;a de Vinader Computaci&oacute;n el ").append(f).append(".</p>");
        h.append("</body></html>");
        return h.toString();
    }

    // ================= puentes JS -> Java =================

    @JavascriptInterface
    public void startScan() {
        new Thread(new Runnable() { public void run() { scan(); } }).start();
    }

    private void scan() {
        items.clear();
        errores.clear();
        veredicto = "SIN DATOS";
        try {
            recopilar();
        } catch (Throwable t) {
            logErr("Analisis general", String.valueOf(t));
        }
        veredicto = worst();
        loadHtml(htmlResults());
        programarAuto();
    }

    private void programarAuto() {
        if (cfg("auto").equals("0")) return;
        new Thread(new Runnable() { public void run() {
            try { Thread.sleep(1500); } catch (InterruptedException e) { /* seguir */ }
            if (cfg("treeUri").length() > 0) guardarWordInterno(true);
        }}).start();
    }

    @JavascriptInterface
    public void saveWord() {
        if (cfg("treeUri").isEmpty()) { pickFolder(); return; }
        new Thread(new Runnable() { public void run() { guardarWordInterno(false); } }).start();
    }

    @JavascriptInterface
    public void pickFolder() {
        pendingSave = false;
        try {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);
            i.addFlags(Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION
                | Intent.FLAG_GRANT_READ_URI_PERMISSION
                | Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
            pendingSave = true;
            startActivityForResult(i, REQ_FOLDER);
        } catch (Throwable t) {
            pendingSave = false;
            logErr("Selector de carpeta", String.valueOf(t));
            toast("No se pudo abrir el selector de carpetas");
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_FOLDER && resultCode == RESULT_OK && data != null && data.getData() != null) {
            try {
                Uri tree = data.getData();
                getContentResolver().takePersistableUriPermission(tree,
                    Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
                prefs.edit().putString("treeUri", tree.toString()).apply();
                toast("Carpeta guardada. Ya no se preguntara de nuevo.");
            } catch (Throwable t) {
                logErr("Carpeta USB", String.valueOf(t));
            }
            if (pendingSave) {
                pendingSave = false;
                new Thread(new Runnable() { public void run() { guardarWordInterno(false); } }).start();
            }
        } else {
            pendingSave = false;
        }
    }

    private Uri childDir(ContentResolver cr, Uri tree, String nombre) {
        try {
            String rootId = DocumentsContract.getTreeDocumentId(tree);
            Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, rootId);
            Cursor c = cr.query(children,
                new String[]{DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                             DocumentsContract.Document.COLUMN_DISPLAY_NAME},
                null, null, null);
            if (c != null) {
                while (c.moveToNext()) {
                    String name = c.getString(1);
                    if (name != null && name.equalsIgnoreCase(nombre)) {
                        String id = c.getString(0);
                        c.close();
                        return DocumentsContract.buildDocumentUriUsingTree(tree, id);
                    }
                }
                c.close();
            }
        } catch (Throwable t) { logErr("Buscar carpeta Informes", String.valueOf(t)); }
        return null;
    }

    private void guardarWordInterno(final boolean silencioso) {
        try {
            ContentResolver cr = getContentResolver();
            Uri tree = Uri.parse(cfg("treeUri"));
            String rootId = DocumentsContract.getTreeDocumentId(tree);
            Uri rootDoc = DocumentsContract.buildDocumentUriUsingTree(tree, rootId);
            Uri informes = childDir(cr, tree, "Informes");
            if (informes == null) {
                informes = DocumentsContract.createDocument(cr, rootDoc,
                    DocumentsContract.Document.MIME_TYPE_DIR, "Informes");
            }
            String stamp = new SimpleDateFormat("yyyy-MM-dd_HH-mm-ss", Locale.US).format(new Date());
            String modelo = Build.MODEL.replaceAll("[^A-Za-z0-9]+", "_");
            String fname = "Informe_" + modelo + "_" + stamp + ".doc";
            Uri file = DocumentsContract.createDocument(cr, informes, "application/msword", fname);
            if (file == null) throw new IllegalStateException("No se pudo crear el documento en el USB");
            OutputStream os = cr.openOutputStream(file);
            if (os == null) throw new IllegalStateException("El USB no dio permiso de escritura");
            os.write(wordHtml().getBytes("UTF-8"));
            os.close();
            if (!silencioso) toast("Informe guardado en el USB: " + fname);
        } catch (Throwable t) {
            logErr("Guardar Word en USB", String.valueOf(t));
            if (!silencioso) toast("No se pudo guardar en el USB: " + t.getMessage());
        }
    }

    @JavascriptInterface
    public void openSettings() {
        loadHtml(htmlSettings(null, null));
    }

    @JavascriptInterface
    public void saveCfg(final String tecnico, final String auto) {
        prefs.edit()
            .putString("tecnico", tecnico.trim())
            .putString("auto", auto.trim().equals("0") ? "0" : "1")
            .apply();
        toast("Configuracion guardada");
        loadHtml(htmlWelcome("Configuraci&oacute;n guardada en el tel&eacute;fono.", "sok"));
    }
}
