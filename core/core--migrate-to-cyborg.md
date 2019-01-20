## Migrating to Cyborg

### Cyborg's Default Launcher Activity:

Migrating an application can be a pain... Cyborg makes it simple enough!

While you would still need to [initialize Cyborg in your custom application object](core--new-app), if you need, you can also disable Cyborg's default launcher activity.
First, in your application Object, initial Cyborg without the layout id you would otherwise want to display:

```java
public class Application_DisableDefaultActivity
	extends Application {

	@Override
	@SuppressWarnings("unchecked")
	public void onCreate() {
		super.onCreate();
		CyborgBuilder.startCyborg(new CyborgConfiguration(this));
	}
}

```

The **[ApplicationLauncher]** Activity is already declared in **Cyborg's [AndroidManifest.xml]** check it out.

To change some properties of the **[ApplicationLauncher]**, you can declare it as well in **your project manifest.xml**, and edit the properties, for example:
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


### Custom Activity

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


[ApplicationLauncher]: ../blob/master/src/main/java/com/nu/art/cyborg/ui/ApplicationLauncher.java
[AndroidManifest.xml]: ../blob/master/src/main/AndroidManifest.xml