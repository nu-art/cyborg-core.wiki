# Requesting Permissions

Nowadays you must ask user consent to enable Permissions for your application, Cyborg handles this simply.

In the following example once we press on the **TextView**, it will trigger the **onClick** that will call the **PermissionModule** to ask for permissions.
Once user has granted permissions or rejected, the callbacks **onAllPermissionsGranted** or **onPermissionsRejected** will be called respectively.

```java
public class Controller_Permissions
	extends CyborgController
	implements PermissionResultListener {

	private static final int RequestCode = 30405;

	private static final String[] permissions = {
		permission.CAMERA,
		permission.READ_CONTACTS
	};

	@ViewIdentifier(viewId = R.id.TV_Button,
	                listeners = ViewListener.OnClick)
	TextView clickHere;

	public Controller_Permissions() {
		super(R.layout.controller__permissions);
	}

	@Override
	protected void onResume() {
		renderUI();
	}

	@Override
	public void onClick(View v) {
		getModule(PermissionModule.class).requestPermission(RequestCode, permissions);
	}

	@Override
	protected void render() {
		boolean hasStillRejectedPermissions = getModule(PermissionModule.class).getRejectedPermissions(permissions).length != 0;
		String state = hasStillRejectedPermissions ? "Ask for permissions" : "All Permissions granted";
		clickHere.setText(state);
	}

	@Override
	public void onPermissionsRejected(int requestCode, String[] permissions) {
		if (requestCode != RequestCode)
			return;

		logError("permissions rejected: " + Arrays.toString(permissions));
		renderUI();
	}

	@Override
	public void onAllPermissionsGranted(int requestCode) {
		if (requestCode != RequestCode)
			return;

		logInfo("Permissions granted");
		renderUI();
	}
}
```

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
		CyborgBuilder.startCyborg(new CyborgConfiguration(this).setLaunchConfiguration(R.layout.cyborgview_root));
	}
}
```

