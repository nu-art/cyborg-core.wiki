# Migrating to Cyborg

Migrating an application can be a pain... Cyborg makes it simple enough!

While migrating your from a pure Android project the more complicated area is the launch of your activity..
To simplify this you can make your original activity extend CyborgActivity, and by doing so inherit all of Cyborg's capabilities!

Assuming you have an old activity:

```java
public class MyActivity
	extends CyborgActivity {

	@Override
	protected void onCreateImpl() {
		setContentView(R.layout.activity__my_layout);
	}
}
```


You would only need to initialize Cyborg in your custom application object:

```java
public class MyApplication
	extends Application {

	@Override
	@SuppressWarnings("unchecked")
	public void onCreate() {
		super.onCreate();
		LaunchConfiguration launchConfig = new LaunchConfiguration(-1, "", MyActivity.class);
		CyborgBuilder.startCyborg(new CyborgConfiguration(this, launchConfig));
	}
}
```

Since Cyborg's **[ApplicationLauncher]** Activity is already declared in **Cyborg's [AndroidManifest.xml]**, you would need to disable it and add your activity as an application launcher:


### Custom Activity

You can always also override and use your own custom activity.

Add You Activity to the manifest:

```xml
<manifest
    package="com.nu.art.cyborg.tutorial.disableDefaultActivity"
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:tools="http://schemas.android.com/tools"
    >

    <application
        android:name=".MyApplication"
        android:allowBackup="true"
        android:icon="@mipmap/ic_launcher"
        android:label="@string/app_name"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:supportsRtl="true"
        tools:ignore="AllowBackup,GoogleAppIndexingWarning"
        >

        <!-- We are disabling Cyborg's default launcher -->
        <activity
            android:name="com.nu.art.cyborg.ui.ApplicationLauncher"
            android:enabled="false"
            />

        <!-- We are Adding your default launcher -->
        <activity
            android:name=".MyActivity">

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


