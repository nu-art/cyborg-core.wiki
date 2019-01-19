## Application Object

[Watch the video tutorial](https://youtu.be/-JHfkfY8XUI)

[Check out the tutorial project](https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/001-hello-world/hello-world)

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

In **YourApplication** initialize Cyborg using the CyborgConfiguration object:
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
    CyborgBuilder.startCyborg(new CyborgConfiguration(this, R.layout.first_layout_to_display));
    
    // Cyborg allows you to define a name for each of your screens, it can be useful with analytics.
    CyborgBuilder.startCyborg(new CyborgConfiguration(this, R.layout.first_layout_to_display,"Screen Name"));
  }
}
```
## Application Launcher Activity:
Cyborg has many advantages, the most significant one been that Cyborg practically eliminates the need to declare new Activity or Fragment types, so also launching your application can done via Cyborg's default launching activity.

The **ApplicationLauncher** Activity is already declared in **Cyborg's manifest.xml** check it out.

To change some properties of the **ApplicationLauncher**, you can declare it as well in **your project manifest.xml**, and edit the properties, for example:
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

***

## Custom Activity

You can always also override and use your own custom activity.

Add You Activity to the manifest: 

```xml
<manifest
    package="com.nu.art.cyborg.tutorial.disableDefaultActivity"
    xmlns:android="http://schemas.android.com/apk/res/android"
    >

    <application
        android:name=".Application_DisableDefaultActivity"
        android:allowBackup="true"
        android:icon="@mipmap/ic_launcher"
        android:label="@string/app_name"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:supportsRtl="true"
        >

        <activity
            android:name="com.nu.art.cyborg.ui.ApplicationLauncher"
            android:enabled="false"
            />

        <activity
            android:name=".ActivityForResult">

            <!-- While I had to re-re-re-re-remember the following syntax, I was overwhelmed with satisfaction that I DON'T NEED TO USE IT ANYMORE!!  -->
            <intent-filter>

                <action android:name="android.intent.action.MAIN"/>

                <category android:name="android.intent.category.LAUNCHER"/>
                <category android:name="android.intent.category.DEFAULT"/>
            </intent-filter>

        </activity>

    </application>

</manifest>
```


In your application Object, just initial Cyborg without the layout you want to display:

```java
public class Application_DisableDefaultActivity
	extends Application {

	@Override
	@SuppressWarnings("unchecked")
	public void onCreate() {
		super.onCreate();
		CyborgBuilder.startCyborg(new CyborgConfiguration(this, -1));
	}
}

```
Next: [CyborgView](https://github.com/nu-art/cyborg-core/wiki/CyborgView)