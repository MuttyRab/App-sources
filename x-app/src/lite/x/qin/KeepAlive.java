package lite.x.qin;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.os.IBinder;

/** Foreground service that keeps the app's process (and the loaded X page) alive. */
public class KeepAlive extends Service {
    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        NotificationChannel ch = new NotificationChannel("keep", "Keep loaded", NotificationManager.IMPORTANCE_MIN);
        ch.setShowBadge(false);
        nm.createNotificationChannel(ch);
        Intent open = new Intent(this, MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        PendingIntent pi = PendingIntent.getActivity(this, 0, open, PendingIntent.FLAG_IMMUTABLE);
        Notification n = new Notification.Builder(this, "keep")
                .setSmallIcon(MainActivity.ICON)
                .setContentTitle("X is ready")
                .setContentText("Kept loaded so it opens instantly")
                .setContentIntent(pi)
                .setOngoing(true)
                .build();
        startForeground(1, n);
        return START_NOT_STICKY;
    }
}
