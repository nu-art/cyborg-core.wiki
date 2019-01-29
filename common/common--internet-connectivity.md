# Internet Connectivity

Detecting Internet connectivity is another one of Android's drawbacks, how can it be that this kind of system would not know how to monitor this basic requirement remains a mystery.
Never the less Cyborg implements this by default, we will follow [this example].

Once we implement the **InternetConnectivityListener** in our Controller or Module, once the connectivity status would change you would be notified.
**NOTE:** The callback does not provide the state, you would need to re-query it.

#### Example of controller:
```java
public class Controller_InternetConnectivity
	extends CyborgController
	implements InternetConnectivityListener {

	@ViewIdentifier(
		viewId = R.id.TV_State,
		listeners = {
			ViewListener.OnClick,
			ViewListener.OnLongClick
		})
	private TextView state;

	public Controller_InternetConnectivity() {
		super(R.layout.controller__internet_connectivity);
	}

	@Override
	protected void onResume() {
		super.onResume();
		renderUI();
	}

	@Override
	protected void render() {
		super.render();
		boolean connected = getModule(InternetConnectivityModule.class).isConnected();
		state.setText((connected ? "" : "NOT ") + " Connected to Internet");
	}

	@Override
	public void onInternetConnectivityChanged() {
		renderUI();
	}
}
```


```java
public class ModulePack_InternetConnectivity
	extends ModulesPack
	implements InternetConnectivityListener {

	private static final Class[] ModuleClasses = {
		Module_RequiresInternetConnectivity.class,
	};

	ModulePack_InternetConnectivity() {
		super(ModuleClasses);
	}

	@Override
	protected void init() {
		performAction();
	}

	@Override
	public void onInternetConnectivityChanged() {
		performAction();
	}

	private void performAction() {
		if (!getModule(InternetConnectivityModule.class).isConnected())
			return;
	}
}
```

[this example]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/009-common-use-cases/internet-connectivity