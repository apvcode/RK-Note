package rk.mcp;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.os.Build;
import android.os.IBinder;

/**
 * Keeps the MCP server alive while the app is in the background.
 *
 * Android freezes a plain background process within seconds: its threads stop, the listening socket stays open in the
 * kernel, so a client connects and then waits for an answer that never comes. A foreground service is not frozen, so
 * while the "MCP server" switch is on the server runs here. Android requires a notification for that; it is silent
 * (IMPORTANCE_LOW, no sound, no vibration) and the person can silence the channel without touching other notifications.
 *
 * The service is sticky: after Android kills the process the service comes back and starts the server again.
 */
public final class McpService extends Service {
    static final String CHANNEL = "rk_mcp_server";
    static final int NOTIFICATION_ID = 47822;

    private static volatile boolean running;

    /** The system creates a service itself: the constructor must be public (or absent), never private. */
    public McpService() {}

    static boolean running() { return running; }

    /**
     * Asks for the service. Safe to call when it already runs, and when Android refuses a background start (Android 12+
     * forbids it outside the foreground): the server then runs in the plain process, which is enough for the call that
     * woke us, and the service is picked up the next time the app is opened.
     */
    static void ensure(Context c) {
        Context app = c.getApplicationContext();
        try {
            Intent intent = new Intent(app, McpService.class);
            if (Build.VERSION.SDK_INT >= 26) app.startForegroundService(intent);
            else app.startService(intent);
        } catch (Throwable refused) {
            android.util.Log.w("RKMcp", "Android refused the foreground service, serving from the plain process", refused);
            McpHttpServer.start(app);
        }
    }

    static void halt(Context c) {
        try {
            Context app = c.getApplicationContext();
            app.stopService(new Intent(app, McpService.class));
        } catch (Throwable ignored) { /* nothing to stop */ }
    }

    @Override public void onCreate() {
        super.onCreate();
        running = true;
        show();
        McpHttpServer.start(getApplicationContext());
    }

    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        running = true;
        show();
        McpHttpServer.start(getApplicationContext());
        return START_STICKY;
    }

    /** The task was swiped away. START_STICKY brings the service back if the system kills the process with it. */
    @Override public void onTaskRemoved(Intent rootIntent) {
        super.onTaskRemoved(rootIntent);
        android.util.Log.i("RKMcp", "Task removed, the MCP server keeps running");
    }

    @Override public void onDestroy() {
        running = false;
        McpHttpServer.stop();
        super.onDestroy();
    }

    @Override public IBinder onBind(Intent intent) { return null; }

    // ───────────────────────── notification ─────────────────────────

    private void show() {
        try {
            NotificationManager manager = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
            if (manager != null && Build.VERSION.SDK_INT >= 26) manager.createNotificationChannel(channel());
            Notification.Builder b = Build.VERSION.SDK_INT >= 26
                ? new Notification.Builder(this, CHANNEL)
                : new Notification.Builder(this);
            b.setSmallIcon(icon())
                .setContentTitle("MCP-сервер активен")
                .setContentText("Ассистент devx читает расписание и ДЗ · 127.0.0.1:" + McpSettings.PORT)
                .setOngoing(true)
                .setShowWhen(false)
                .setPriority(Notification.PRIORITY_LOW)
                .setCategory(Notification.CATEGORY_SERVICE)
                .setVisibility(Notification.VISIBILITY_SECRET);
            Intent open = getPackageManager().getLaunchIntentForPackage(getPackageName());
            if (open != null) b.setContentIntent(PendingIntent.getActivity(this, 0, open, pendingFlags()));
            Notification notification = b.build();
            if (Build.VERSION.SDK_INT >= 34) startForeground(NOTIFICATION_ID, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
            else startForeground(NOTIFICATION_ID, notification);
        } catch (Throwable e) {
            android.util.Log.e("RKMcp", "Could not show the MCP notification", e);
        }
    }

    private NotificationChannel channel() {
        NotificationChannel ch = new NotificationChannel(CHANNEL, "MCP-сервер", NotificationManager.IMPORTANCE_LOW);
        ch.setDescription("Сервер для ассистента devx. Работает, пока включён MCP-сервер в настройках RK Note.");
        ch.setSound(null, null);
        ch.enableVibration(false);
        ch.enableLights(false);
        ch.setShowBadge(false);
        ch.setLockscreenVisibility(Notification.VISIBILITY_SECRET);
        return ch;
    }

    /** The app's own icon; a system one if a build ever drops it. */
    private int icon() {
        int own = getResources().getIdentifier("ic_rk_mcp", "drawable", getPackageName());
        return own != 0 ? own : android.R.drawable.stat_notify_sync;
    }

    private static int pendingFlags() {
        int flags = PendingIntent.FLAG_UPDATE_CURRENT;
        if (Build.VERSION.SDK_INT >= 23) flags |= PendingIntent.FLAG_IMMUTABLE;
        return flags;
    }
}
