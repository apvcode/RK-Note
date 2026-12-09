package rk.mcp;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;

/**
 * Wakes the MCP server. When Android has stopped the RK Note process, the assistant (devx) asks this provider
 * something, the system starts the process again and {@link McpSettings#resume} brings the foreground service and the
 * server back up (if the switch is on). Android may refuse a background service start here; then the server runs in the
 * plain process for this call and the service is picked up the next time the app is opened. It holds no data and
 * answers every question with an empty table.
 */
public final class McpWakeProvider extends ContentProvider {
    @Override public boolean onCreate() {
        if (getContext() != null) McpSettings.resume(getContext());
        return true;
    }

    @Override public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs, String sortOrder) {
        return new MatrixCursor(new String[]{"running"});
    }

    @Override public String getType(Uri uri) { return null; }
    @Override public Uri insert(Uri uri, ContentValues values) { return null; }
    @Override public int delete(Uri uri, String selection, String[] selectionArgs) { return 0; }
    @Override public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) { return 0; }
}
