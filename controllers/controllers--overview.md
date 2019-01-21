The result of the redundancy of Activities and Fragments is the **CyborgController** our ViewModel,
in the weird Android framework with bizarre MVC, the controller provides some structure. The lifecycle of the
controller matches the one of its containing Activity, and it intermediate between the modules and the UI views.

So to understand how to create a Controller (or [Module]) you would need to understand that Cyborg has its own
dependency injection mechanism and that you only need to provide data for the injection to do its magic.

Let's start with a simple controller. In the following example we:

 * Inflate the layout **R.layout.controller__injection_example** defined in the constructor.
 * Inject a view with id **R.id.ResultTextView** into member **TextView.resultTextView**.
 * The Injection process will set the listener specified for the member, in this case the **OnClick** and **OnLongClick**.
 * Cyborg binds the enclosing controller as the listener to the views it contains, and once the user click or long click on the view,
   the callback would arrive to the **onClick** and **onLongClick** in the controller respectively.

```java
public class InjectionExampleController
  extends CyborgController {

  public InjectionExampleController() {
    super(R.layout.controller__injection_example);
  }

  // Inject view and set an OnLongClickListener and an OnClickListener.
  @ViewIdentifier(viewId = R.id.InjectedTextView, listeners = {ViewListener.OnLongClick, ViewListener.OnClick})
  TextView resultTextView;

  @Override
  public void onClick(View v) {
    switch (v.getId()) {
      case R.id.InjectedTextView:
        resultTextView.setText("onClick");
      break;
    }
  }

  @Override
  public boolean onLongClick(View v) {
    switch (v.getId()) {
      case R.id.ResultTextView:
    	resultTextView.setText("onLongClick");
    	return true;
    }
    return false;
  }
}
```


You can also specify a list of views with common behavior. In the following example we:

 * Inject multiple views that share the same behavior, all three will view instances with ids **{R.id.View1, R.id.View2, R.id.View3}**
   would be injected into the View[] in the same order defined in the annotation


```java
public class InjectionExampleController
  extends CyborgController {

  public InjectionExampleController() {
    super(R.layout.controller__injection_example);
  }

  // Inject multiple views and set an OnClickListener.
  @ViewIdentifier(viewIds = {R.id.View1, R.id.View2, R.id.View3}, listeners = ViewListener.OnClick)
  View[] views;

  @Override
  public void onClick(View v) {
    switch (v.getId()) {
      case R.id.InjectedTextView:
        resultTextView.setText("onClick");
      break;
    }
  }

  @Override
  public boolean onLongClick(View v) {
    switch (v.getId()) {
      case R.id.ResultTextView:
    	resultTextView.setText("onLongClick");
    	return true;
    }
    return false;
  }
}
```



```java
public class ExampleController
  extends CyborgController {
    
  // Inject multiple views and set an OnClickListener.
  @ViewIdentifier(viewIds = {R.id.View1, R.id.View2, R.id.View3}, listeners = ViewListener.OnClick)
  View[] views;
    
  // Inject view and set an OnTextChangedListener.
  @ViewIdentifier(viewId = R.id.InputText, listeners = ViewListener.OnTextChangedListener)
  EditText inputText;

  // Inject a Controller defined the xml, clicking on the entire controller unless intercepted within the 
  // controller, will propagate to the onClick of this controller.
  @ViewIdentifier(viewId = R.id.MyControllerId, listeners = ViewListener.OnClick)
  MyController myController;
    
  // Inject view and set an OnLongClickListener and an OnClickListener.
  @ViewIdentifier(viewId = R.id.ResultTextView, listeners = {ViewListener.OnLongClick, ViewListener.OnClick})
  TextView resultTextView;
    
  // Inject view and set an OnClickListener.
  @ViewIdentifier(viewId = R.id.UpdateTextButton, listeners = {ViewListener.OnClick})
  Button updateTextButton;
    
  // Will inject the value back after restore state.
  @Restorable
  String toSave;
    
  public InjectionExampleController() {
    super(R.layout.v1_controller__injection_example);
  }
    
  @Override
  public void afterTextChanged(TextView view, Editable editableValue) {
    if (view == inputText) {
      logInfo("Text Changed: " + inputText.getText().toString());
    }
  }
    
  @Override
  public void onClick(View v) {
    switch (v.getId()) {
      case R.id.ResultTextView:
        resultTextView.setText("onClick");
      break;
      case R.id.UpdateTextButton:
        resultTextView.setText(toSave = inputText.getText().toString());
    }
  }
    
  @Override
  public boolean onLongClick(View v) {
    switch (v.getId()) {
      case R.id.ResultTextView:
    	resultTextView.setText("onLongClick");
    	return true;
    }
    return false;
  }
    
  @Override
  protected void prepareToSaveState() {
    toSave = resultTextView.getText().toString();
  }
    
  @Override
  protected void onPostRestoredState() {
    inputText.setText(toSave);
  }
} 
```

The controller routes the callbacks to itself from the views, where you can switch-case/if-else on the view id.

Next: Model


[Module]: modules--overview