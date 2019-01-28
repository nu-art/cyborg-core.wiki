# Internet Connectivity

Detecting Internet connectivity is another one of Android's drawbacks, how can it be that this kind of system would not know how to monitor this basic requirement remains a mystery.
Never the less Cyborg implements this by default, we will follow [this example].

The important thing to note is that the controller implements **OnKeyboardVisibilityListener**. On this callback we will receive the current state of the Keyboard.
You also have a convenient API to **Show** and **Hide** the Keyboard:

```java
public class Controller_KeyboardStateListener
	extends CyborgController
	implements OnKeyboardVisibilityListener {

	@ViewIdentifier(
		viewId = R.id.TV_State,
		listeners = {
			ViewListener.OnClick,
			ViewListener.OnLongClick
		})
	private TextView state;

	@ViewIdentifier(
		viewId = R.id.ET_Input)
	private EditText input;

	private boolean keyboardState;

	public Controller_KeyboardStateListener() {
		super(R.layout.controller__keyboard_state_listener);
	}

	@Override
	protected void onResume() {
		hideKeyboard();
	}

	@Override
	public void onClick(View v) {
		if (keyboardState)
			hideKeyboard();
		else
			showKeyboard();
	}

	@Override
	public void onVisibilityChanged(boolean visible) {
		keyboardState = visible;
		state.setText("keyboard is " + (visible ? "visible" : "gone"));
	}
}
```

[this example]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/009-common-use-cases/keyboard-state-listener
[hacked like that]: https://stackoverflow.com/a/18992807/348189
[Notification_Basic]: https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/006-notifications-api/notifications-api/src/main/java/com/nu/art/cyborg/tutorial/notificationsApi/Notification_Basic.java
[Notification example]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/006-notifications-api/notifications-api