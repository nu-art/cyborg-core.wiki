# Splash screen

Most apps these days need a Splash screen, here is how it is done with Cyborg.

Add a **cyborgview_root.xml** to your layouts folder:

```xml
<FrameLayout
    android:id="@+id/FL_RootView"
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:cyborg="http://schemas.android.com/apk/res-auto"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    >

    <com.nu.art.cyborg.core.CyborgView
        android:id="@+id/Tag_RootStack_0"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        android:layout_gravity="center_horizontal"

        cyborg:controller="com.nu.art.cyborg.core.CyborgStackController"
        cyborg:rootController="com.nu.art.cyborg.splash.ui.controllers.Controller_SplashScreen"
        cyborg:rootKeep="false"
        cyborg:tag="RootStack"
        cyborg:rootTag="SplashScreen"
        cyborg:transition="Fade"
        cyborg:transitionDuration="400"
        />
</FrameLayout>
```

Given that you have a **Controller_Homepage.java** , let's add the **Controller_SplashScreen.java**

```java
    public class Controller_SplashScreen
        extends BaseController {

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
public class YourApplication
  extends Application {

	@Override
	@SuppressWarnings("unchecked")
	public void onCreate() {
		super.onCreate();
		// Providing the first layout to preset once the application launches.
		CyborgBuilder.startCyborg(new CyborgConfiguration(this, R.layout.cyborgview_root));
	}
}
```

