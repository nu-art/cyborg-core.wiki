# Modules - Overview

Most problematic issue in Android is the Business Logic management, the lack in the ability to pass instances between Activities
is a real hole in the design of Android, it forces developers to use limiting design patterns like Singletons and ridicules injection
framework that forces your code to be further unnecessarily complicated...

This is where Cyborg takes every corner of Android to the next level!

If you had ever tried to use some feature of Android like: track the location of the device, catch networks drop events, develop
a Bluetooth or NFC based application, integrate ads, use JNI libs, use Google analytics and anything else you might consider,
together with the vast versions of Android, you'll find out that this requires a lot of configuration and is not trivial also for
experienced developers but especially for beginners, and this is where the Modules come in...

Modules encapsulate the your business logic and provide a consistent API for you to use, hiding all the possible overhead
and, just as important, can be accessed from **ANYWHERE** in the code.

You can create any pure Java by extending Module, or an Android module by extending CyborgModule.

**VERY IMPORTANT**
 * Modules are not native to Cyborg.. there is a [Pure Java library to manage Modules] that Cyborg is extending and using!
 * There are various pure Java Modules, and various Android specific CyborgModules!
 * There is a fundamental difference between the two, pure Java Modules knows nothing about Android, and will not be able to communicate with the UI!!
   You would need an intermediate CyborgModule to convey events to the UI!!

**IMPORTANT:**
 * Your Module **MUST** have only one constructor, **MUST** be free of parameters and its access modifier set as private.
 * You **MUST NEVER** instantiate a Module explicitly, e.g. don't EVER call **new MyModule()**.

We will use the [003-modules-basic] as reference:

Let's define a very VERY **VERY** simple analytics module:

```java
// EXTREMELY SIMPLIFIED
@ModuleDescriptor(usesPermissions = {permission.INTERNET})
public class Module_Analytics
	extends CyborgModule {

	private String analyticsKey;

    private Module_Analytics() {}

	@Override
	protected void init() {
		Context c = getApplicationContext();
		Module_Analytics module = getModule(Module_Analytics.class);
		String isThisTheSameInstance = module == this ? "same" : "different"; // <== you can count on Cyborg to create a SINGLE instance of this class in your JVM
		logInfo("isThisTheSameInstance: " + isThisTheSameInstance);
	}

	// We need the analytics key to configure the sdk
	void setAnalyticsKey(String analyticsKey) {
		this.analyticsKey = analyticsKey;
	}

	// EXTREMELY SIMPLIFIED
	public final void sendEvent(String event) {
		logDebug("sending event: " + event);
		// here we can call any service/s we'd like to publish our event to.
	}
}
```

In order to add and configure the above module we will need a [ModulesPack]:

```java
@SuppressWarnings("unchecked")
public class ModulePack_Basics
	extends ModulesPack {

    // This is convenient way to set the list of modules in the ModulesPack
	private static final Class[] ModuleClasses = {
		AppDetailsModule.class,
		Module_Analytics.class,
        // NOTE this comma    ^    it is here for git merge reasons
	};

	ModulePack_Basics() {
		super(ModuleClasses);
	}


	// Here we can configure ONLY the modules declared by this ModulesPack
	@Override
	protected void init() {
		boolean debug = getModule(AppDetailsModule.class).isDebug();
		getModule(Module_Analytics.class).setAnalyticsKey(debug ? "debug" : "production");
	}
}
```

And last we provide the ModulesPack when initializing Cyborg:

```java
public class Application_ModuleBasics
	extends Application {

	@Override
	@SuppressWarnings("unchecked")
	public void onCreate() {
		super.onCreate();

		// Providing the first layout to preset once the application launches.
		CyborgBuilder.startCyborg(new CyborgConfiguration(this).setLaunchConfiguration(R.layout.cyborgview__module_basics).setModulesPacks(ModulePack_Basics.class));
	}
}
```

At this point our application would run and would have the Module_Analytics instantiated and ready to be used.

---

In order to use the module we need to obtain a reference to it, and call the sendEvent(String event) method, so let's do it from a Controller:

```xml
<RelativeLayout
    xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical"
    >

    <TextView
        android:id="@+id/TV_FireEvent"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:layout_centerInParent="true"
        android:text="Fire Event"
        />

</RelativeLayout>
```

```java
public class Controller_ModuleBasics
	extends CyborgController {

	@ViewIdentifier(viewId = R.id.TV_FireEvent,
	                listeners = {
		                ViewListener.OnLongClick,
		                ViewListener.OnClick
	                })
	private TextView textView;

    private Module_Analytics analyticsModule;

	public Controller_ModuleBasics() {
		super(R.layout.controller__module_basics);
	}

	@Override
	public boolean onLongClick(View v) {
		analyticsModule.sendEvent("Event-LongClick");
		return super.onLongClick(v);
	}

	@Override
	public void onClick(View v) {
		getModule(Module_Analytics.class).sendEvent("Event-Click");
		super.onClick(v);
	}
}
```

As [Cyborg can inject the Views and Modules] members into the controller's instance, we can call the sendEvent method in both ways above.

[Cyborg can inject the Views and Modules]: controllers-01--overview
[Pure Java library to manage Modules]: https://github.com/nu-art/module-manager
[ModulesPack]: modules-02--modules-pack
[003-modules-basic]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/003-module-basics