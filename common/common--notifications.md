# Notifications

Android notifications evolution is the most crappy one to maintain a backward compatibility for, so far Cyborg's notifications
management seemed to have lived through it all till anyone proves me to be wrong.

I find the main problem with Android's Notification API to be the distribution of logic, it bothered me since day one!!
Cyborg unifies the Notification show and hide logic with the processing of the notification events all in one object, The NotificationHandler.

We would use the following [Notification example] as reference.


### Declaration

Let's analyze this [Notification_Basic] handler:
 * We declare a **Notification_Basic** class which extends a **NotificationHandler**.
 * We declare an interface to dispatch our notification event on.
 * We declare our NotificationId.

**NOTE**: Each NotificationHandler is meant to handle on **type** of notification. That been said it doesn't mean you cannot have multiple
notification of the type, though you would need to manage the NotificationIds internally.

```java
class Notification_Basic
	extends NotificationHandler {

	interface NotificationActionListener {

		void onNotificationClicked(String action);
	}

	private static final short NotificationId = 42;

	...
}
```

### Posting the notification

In this example we want to post and cancel the notification. Cancelling is very straight forward.
Posting a notification is fairly similar to pure Android, with some convenient API from the parent class.

 * We create a basic NotificationBuilder using the **createBasicBuilder(NotificationId)**
 * We add some content to the notification.
 * We add two ActionButtons.
 * and we post the notification via the parent class.

```java
class Notification_Basic
	extends NotificationHandler {

    ...

	void cancel() {
		cancelNotification(NotificationId);
	}

	public void post() {
		Builder builder = createBasicBuilder(NotificationId);
		builder.setContentTitle("Basic notification");
		builder.setContentText("Body");
		builder.setSmallIcon(R.drawable.send_icon);
		builder.setTicker("Ticker");

		addActionButton(builder, NotificationId, "Action_Send", R.drawable.send_icon, "Send");
		addActionButton(builder, NotificationId, "Action_Call", R.drawable.call_icon, "Call");

		postNotification(builder, NotificationId);
	}
}
```


### Processing the notification events

Once the notification is up and running, we need a way to process the events as we set them up, that is why we implement the **processNotification** callback.
In this simple example we just forward the ActionName, and display it on the UI. We could also have a processing of this action and dispatch a more complex object.

```java
class Notification_Basic
	extends NotificationHandler {

    ...

	@Override
	protected void processNotification(short notificationId, final String action, Bundle bundle) {
		logInfo("Notification Action: " + action);
		dispatchEvent("Notification action: " + action, NotificationActionListener.class, new Processor<NotificationActionListener>() {
			@Override
			public void process(NotificationActionListener listener) {
				listener.onNotificationClicked(action);
			}
		});
	}

    ...
}
```

[Notification_Basic]: https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/006-notifications-api/notifications-api/src/main/java/com/nu/art/cyborg/tutorial/notificationsApi/Notification_Basic.java
[Notification example]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/006-notifications-api/notifications-api