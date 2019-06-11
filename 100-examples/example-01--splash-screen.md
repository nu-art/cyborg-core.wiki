# Splash screen

Most apps these days need a Splash screen, here is how it is done with Cyborg.
We'll follow this example as reference [splash-screen].

Add a **[cyborgview_root.xml]** to your layouts folder:
**NOTE:** The Splash screen controller will not remain in stack, once another layer would be displayed over it, it would be garbage collected.

```xml
<com.nu.art.cyborg.core.CyborgView
    android:id="@+id/Tag_RootStack_0"
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:cyborg="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    cyborg:controller="com.nu.art.cyborg.core.CyborgStackController"

    cyborg:rootController="com.nu.art.cyborg.tutorial.splashScreen.Controller_SplashScreen"
    cyborg:rootKeep="false"
    cyborg:rootTag="SplashScreen"
    cyborg:transition="Fade"
    cyborg:transitionDuration="400"
    />
```

Given that you have a **[Controller_Homepage.java]** , let's add the **[Controller_SplashScreen.java]**
The Splash screen would wait for 2 sec before triggering the next screen, which in our case is the Homepage.

**NOTE:** If your splash screen logic consists of more conditions (it should), it will obviously be more complicated than this naive example.

```java
public class Controller_SplashScreen
	extends CyborgController {

	public static final int Interval_Splash = 2000;
	private static boolean shownSplash = false;

	private Runnable nextScreen = new Runnable() {
		@Override
		public void run() {
			moveToNextScreen();
		}
	};

	public Controller_SplashScreen() {
		super(R.layout.controller__splash_screen);
	}

	@Override
	protected void onCreate() {
		if (shownSplash) {
			moveToNextScreen();
			return;
		}

		postOnUI(Interval_Splash, nextScreen);
	}

	private void moveToNextScreen() {
		shownSplash = true;
		createLayerBuilder()
			.setControllerType(Controller_Homepage.class)
			.build();
	}
}
```

In your Application class, init Cyborg with the **cyborgview_root.xml**:

```java
public class Application_SplashScreen
	extends Application {

	@Override
	@SuppressWarnings("unchecked")
	public void onCreate() {
		super.onCreate();
		CyborgBuilder.startCyborg(new CyborgConfiguration(this).setLaunchConfiguration(R.layout.cyborgview__root));
	}
}
```

[splash-screen]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/009-common-use-cases/splash-screen
[cyborgview_root.xml]: https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/009-common-use-cases/splash-screen/src/main/res/layout/cyborgview__root.xml
[Controller_SplashScreen.java]: https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/009-common-use-cases/splash-screen/src/main/java/com/nu/art/cyborg/tutorial/splashScreen/Controller_SplashScreen.java
[Controller_Homepage.java]: https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/009-common-use-cases/splash-screen/src/main/java/com/nu/art/cyborg/tutorial/splashScreen/Controller_Homepage.java