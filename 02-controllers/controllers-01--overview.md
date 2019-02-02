# Controllers - Overview

The result of the redundancy of [Activities] and [Fragments] is the **CyborgController** our ViewModel,
in the weird Android framework with bizarre MVC, the controller provides some structure. The lifecycle of the
controller matches the one of its containing Activity, and it intermediate between the modules and the UI views.

So to understand how to create a Controller (or [Module]) you would need to understand that Cyborg has its own
dependency injection mechanism and that you only need to provide data for the injection to do its magic.

Let's start with a simple controller. In the following example we:

 * Inflate the layout **R.layout.controller__injection_example** defined in the constructor.
 * Inject a views with ids according to the annotations into their respective members.
 * The Injection process will set the listener specified for the member.
 * Cyborg binds the enclosing controller as the listener to the views it contains, and once the user click or long click on the view,
   for example the callback would arrive to the **onClick** and **onLongClick** in the controller respectively.


#### See below for specifics... details

Given the following [controller__injection_example.xml], and [Controller_InjectionExample]
Here we would inject xml view with id **R.id.View1** into member view1, and it will listen to **onClick** and **onLongClick** events.

```java
public class Controller_InjectionExample
	extends CyborgController {

    ...

	@ViewIdentifier(
		viewId = R.id.View1,
		listeners = {
			ViewListener.OnClick,
			ViewListener.OnLongClick
		})
	private View view1;

	...

}
```


You can also specify a list of views with common behavior. In the following example we:

 * Inject multiple views that share the same behavior, all three will view instances with ids **{R.id.View2, R.id.View3}**
   would be injected into the View[] in the same order defined in the annotation, and would be listening to the **onClick** events.


```java
public class Controller_InjectionExample
	extends CyborgController {

    ...

	@ViewIdentifier(
		viewIds = {
			R.id.View2,
			R.id.View3
		},
		listeners = {
			ViewListener.OnClick,
			ViewListener.OnLongClick
		})
	private View[] views;

	...
}
```


You can always also override the injected view with overriding the **extractMembers** callback in your controller,
in this case view with id **R.id.View4** would be set to member **view4**, and not view with id **R.id.View3** from the annotation.

```java
public class Controller_InjectionExample
	extends CyborgController {

    ...

	// This one is extracted manually which override the annotation injection
	@ViewIdentifier(
		viewId = R.id.View3,
		listeners = {
			ViewListener.OnClick,
			ViewListener.OnLongClick
		})
	private View view4;

    @Override
    protected void extractMembers() {
        super.extractMembers();
        view4 = getViewById(R.id.View4);
    }

	...
}
```


Another cool thing you can inject is a nested controller, clicking on the entire controller unless intercepted within the
controller, will propagate to the onClick of this controller. For example you have the following CyborgView in the xml:

```xml
    <com.nu.art.cyborg.core.CyborgView
        android:id="@+id/InjectedController"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:layout_gravity="center"
        cyborg:controller="com.nu.art.cyborg.demo.ui.controllers.injection.Controller_InjectedController"
        />
```

```java
public class Controller_InjectionExample
	extends CyborgController {

    ...

  // Inject a Controller defined the xml, clicking on the entire controller unless intercepted within the
  // controller, will propagate to the onClick of this controller.
	@ViewIdentifier(viewId = R.id.InjectedController,
	                listeners = ViewListener.OnClick)
	private Controller_InjectedController injectedController;

	...
}
```


And last the Module. The module is injected byt the fact that it extends module, and by the fact
it is within a controller, Cyborg can associate the required instance and inject it, there is no need
for an annotation or anything of the sort.

```java
public class Controller_InjectionExample
	extends CyborgController {

    ...

	private Module_InjectionExample module;

	...
}
```


**NOTE**: In order to fully access the advantages of Cyborg you will have to use CyborgViews and Controllers instead of where you've used Fragments in the past.

Next:
[How controllers communicate](controllers-03--communication)
[Controller and Stateloss](controllers-04--state-loss__)
[The Stack Controller](controllers-05--the-stack)

[Module]: modules-01--overview
[Controller_InjectionExample]: https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/002-controllers/injection-example/src/main/java/com/nu/art/cyborg/tutorial/injectionExample/Controller_InjectionExample.java
[controller__injection_example.xml]: https://github.com/nu-art/cyborg-video-demo/blob/master/tutorials/002-controllers/injection-example/src/main/res/layout/controller__injection_example.xml
[Activities]: note-01--useless-activities
[Fragments]: note-02--useless-fragments