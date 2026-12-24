package com.mutty.shoppinglist

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.widget.RemoteViews
import android.widget.RemoteViewsService

/** Home screen widget: the current list's items still to get. Tap an item to check it off. */
class ListWidget : AppWidgetProvider() {

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        ids.forEach { update(context, manager, it) }
    }

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == ACTION_CHECK) {
            val id = intent.getLongExtra(EXTRA_ITEM, -1)
            if (id >= 0) Db.get(context).setChecked(id, true)
            refresh(context)
            return
        }
        if (intent.action == Intent.ACTION_MY_PACKAGE_REPLACED) {
            // After an update, redraw widgets that are already on the home screen with the new layout.
            refresh(context)
            return
        }
        super.onReceive(context, intent)
    }

    companion object {
        const val ACTION_CHECK = "com.mutty.shoppinglist.CHECK"
        const val EXTRA_ITEM = "item"

        fun refresh(context: Context) {
            val m = AppWidgetManager.getInstance(context) ?: return
            val ids = runCatching { m.getAppWidgetIds(ComponentName(context, ListWidget::class.java)) }.getOrNull() ?: return
            if (ids.isEmpty()) return
            ids.forEach { update(context, m, it) }
            @Suppress("DEPRECATION")
            m.notifyAppWidgetViewDataChanged(ids, R.id.widgetList)
        }

        private fun update(context: Context, m: AppWidgetManager, widgetId: Int) {
            val db = Db.get(context)
            val prefs = Prefs(context)
            val list = db.list(prefs.lastListId) ?: db.lists().firstOrNull()
            val views = RemoteViews(context.packageName, R.layout.widget_list)
            views.setTextViewText(R.id.widgetTitle, list?.name ?: "Shopping List")
            // Just the number, so the list name keeps the room on a small screen at large text.
            views.setTextViewText(R.id.widgetCount, list?.let { if (it.remaining == 0) "✓" else "${it.remaining}" } ?: "")
            views.setContentDescription(R.id.widgetCount, list?.let { if (it.remaining == 0) "All done" else "${it.remaining} left" } ?: "")
            val open = PendingIntent.getActivity(context, 0, Intent(context, MainActivity::class.java),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
            views.setOnClickPendingIntent(R.id.widgetHeader, open)
            views.setOnClickPendingIntent(R.id.widgetEmpty, open)
            val svc = Intent(context, ListWidgetService::class.java)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, widgetId)
            svc.data = Uri.parse(svc.toUri(Intent.URI_INTENT_SCHEME))
            @Suppress("DEPRECATION")
            views.setRemoteAdapter(R.id.widgetList, svc)
            views.setEmptyView(R.id.widgetList, R.id.widgetEmpty)
            val check = Intent(context, ListWidget::class.java).setAction(ACTION_CHECK)
            views.setPendingIntentTemplate(R.id.widgetList, PendingIntent.getBroadcast(context, 1, check,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE))
            m.updateAppWidget(widgetId, views)
        }
    }
}

class ListWidgetService : RemoteViewsService() {
    override fun onGetViewFactory(intent: Intent): RemoteViewsFactory = Factory(applicationContext)

    private class Factory(val context: Context) : RemoteViewsFactory {
        private var items: List<Item> = emptyList()

        override fun onCreate() {}
        override fun onDataSetChanged() {
            val db = Db.get(context)
            val prefs = Prefs(context)
            val listId = (db.list(prefs.lastListId) ?: db.lists().firstOrNull())?.id ?: -1
            val rows = ListLogic.buildRows(db.items(listId), db.categories(), prefs.groupByCategory,
                moveCheckedToCart = true, cartCollapsed = true)
            items = rows.filterIsInstance<Row.ItemRow>().map { it.item }
        }
        override fun onDestroy() {}
        override fun getCount() = items.size
        override fun getViewAt(position: Int): RemoteViews {
            val it = items[position]
            val v = RemoteViews(context.packageName, R.layout.widget_row)
            val q = it.quantityLabel()
            v.setTextViewText(R.id.widgetItem, if (q.isEmpty()) it.name else "${q.removePrefix("×")} ${it.name}")
            v.setOnClickFillInIntent(R.id.widgetItem, Intent().putExtra(ListWidget.EXTRA_ITEM, it.id))
            return v
        }
        override fun getLoadingView(): RemoteViews? = null
        override fun getViewTypeCount() = 1
        override fun getItemId(position: Int) = items[position].id
        override fun hasStableIds() = true
    }
}
