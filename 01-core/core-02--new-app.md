# New Cyborg App

If you feel like you need a working sample..

* [Simple "Hello World"](https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/001-hello-world/hello-world)
* [Simple "Hello World" with Sources](https://github.com/nu-art/basic-cyborg-app-with-sources)

---
## Step by Step

#### Declare your custom app

We'll start by adding Cyborg as a dependency to your **build.gradle**:

To use the old support library, use:
```groovy
dependencies {
    implementation('com.nu-art-software.cyborg:cyborg-core:1.0.55')
    ...
}
```

To use the new AndroidX support library and Material, use:
```groovy
dependencies {
    implementation('com.nu-art-software.cyborg:cyborg-x:1.0.55')
    ...
}
```

We'll start by declaring your custom Application object, and initializing Cyborg in the Application object's onCreate.
Declare your application in your manifest.xml:
```xml
<application
  android:allowBackup="true"
  android:name=".YourApplication"
  android:label="@string/app_name"
  android:icon="@mipmap/ic_launcher">
  ...
</application>
```

Cyborg has a default LauncherActivity, you can override the icon and name as they are defined in the resources, or override the value in the manifest.
I like the first option better, cause it keeps your manifest cleaner, but just in case you must.. this is how it is done:

```xml
<application
  android:name=".YourApplication"
  android:label="@string/app_name"
  android:icon="@mipmap/ic_launcher">
  ...

  <activity
    android:name="com.nu.art.software.cyborg.ui.ApplicationLauncher"
    # Disable Cyborg's default launcher and use your own launching activity
    android:enabled="false"
    # Change the label
    android:label="@string/another_name"
    # Change the icon
    android:icon="@mipmap/another_icon">
  </activity>

  ...
</application>
```

#### Initializing Cyborg

In **YourApplication** class **onCreate** initialize Cyborg using the CyborgConfiguration object:
```java
public class YourApplication
  extends Application {
    
  @Override
  @SuppressWarnings("unchecked")
  public void onCreate() {
    super.onCreate();
    // If you plan on using your OWN CUSTOM Launching Activity.
    CyborgBuilder.startCyborg(new CyborgConfiguration(this));
    
    // Providing the first layout to preset once the application launches.
    CyborgBuilder.startCyborg(new CyborgConfiguration(this).setLaunchConfiguration(R.layout.first_layout_to_display));
    
    // Cyborg allows you to define a name for each of your screens, it can be useful with analytics.
    CyborgBuilder.startCyborg(new CyborgConfiguration(this).setLaunchConfiguration(R.layout.first_layout_to_display,"Screen Name"));
  }
}
```


**NOTE**: You may or may not have notice that we did not declare any Activity but the application will launch!!

Cyborg has many advantages, amongst the significant ones being that Cyborg practically eliminates
the need to use of [Activities] or [Fragments], thus launching your application [unless specified otherwise](core-03--migrate-to-cyborg)
will be done via Cyborg's default launching activity and will inflate the layout provided in the CyborgConfiguration object!

[unless specified otherwise]: core-03--migrate-to-cyborg
[Activities]: note-01--useless-activities
[Fragments]: note-02--useless-fragments