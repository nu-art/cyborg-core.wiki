## Application Object

[Watch the video tutorial](https://youtu.be/-JHfkfY8XUI)

[Check out the tutorial project](https://github.com/nu-art/cyborg-video-demo/tree/master/_tutorials/001-hello-world/hello-world)

We'll start by declaring your custom Application object, and initializing Cyborg in the Application object's onCreate.
Declare your application in your manifest.xml:

    <application
            android:allowBackup="true"
            android:name=".YourApplication"
            android:label="@string/app_name"
            android:icon="@mipmap/ic_launcher">
        ...
    </application>


In **YourApplication** initialize Cyborg using the CyborgConfiguration object:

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

## Application Launcher Activity:
Cyborg has many advantages, the most significant one been that Cyborg practically eliminates the need to declare new Activity or Fragment types, so also launching your application can done via Cyborg's default launching activity.

The **ApplicationLauncher** Activity is already declared in **Cyborg's manifest.xml** check it out.

To change some properties of the **ApplicationLauncher**, you can declare it as well in **your project manifest.xml**, and edit the properties, for example:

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

Next: [CyborgView](https://github.com/nu-art/cyborg-core/wiki/CyborgView)