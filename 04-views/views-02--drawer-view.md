# Drawer View

If you have read about [controllers] then this should make perfect sense.
We use [this example] as reference.

The real magic happens in the **[cyborgview__root.xml](https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/007-adapter-based-views/drawer-view/src/main/res/layout/cyborgview__root.xml)**:
```xml
<?xml version="1.0" encoding="utf-8"?>
<android.support.v4.widget.DrawerLayout
    android:id="@+id/drawer_layout"
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:cyborg="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:padding="0dp"
    >

    <com.nu.art.cyborg.core.CyborgView
        android:id="@+id/CV_Main"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        cyborg:controller="com.nu.art.cyborg.tutorial.drawerView.Controller_Main"
        />

    <com.nu.art.cyborg.core.CyborgView
        android:id="@+id/CV_Menu"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:layout_gravity="left"
        android:layout_marginRight="130dp"
        cyborg:controller="com.nu.art.cyborg.tutorial.drawerView.Controller_Menu"
        />
</android.support.v4.widget.DrawerLayout>
```

The **Controller_Main** would be displayed in the center.
The **Controller_Menu** would be the left drawer.

And that is about it :)

[this example]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/007-adapter-based-views/drawer-view
[controllers]: controllers-01--overview