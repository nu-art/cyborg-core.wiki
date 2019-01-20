## Create a new Cyborg App

If you feel like you need a working sample..

* [Simple "Hello World"](https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/001-hello-world/hello-world)
* [Simple "Hello World" with Sources](https://github.com/nu-art/basic-cyborg-app-with-sources)

---
## Step by Step

#### Declare your custom app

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
    CyborgBuilder.startCyborg(new CyborgConfiguration(this, R.layout.first_layout_to_display));
    
    // Cyborg allows you to define a name for each of your screens, it can be useful with analytics.
    CyborgBuilder.startCyborg(new CyborgConfiguration(this, R.layout.first_layout_to_display,"Screen Name"));
  }
}
```


**NOTE**: You may or may not have notice that we did not declare any Activity but the application will launch!!

Cyborg has many advantages, amongst the significant ones being that Cyborg practically eliminates
the need to declare new *Activities* or *Fragments*, thus launching your application ([unless specified otherwise](core--migrate-to-cyborg)) will be done via Cyborg's default launching activity and will inflate the layout provided in the CyborgConfiguration object!
