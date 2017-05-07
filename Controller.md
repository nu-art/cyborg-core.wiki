# The Power of Controllers

The result of the redundancy of Activities and Fragments is the **CyborgController**, in a framework with bizarre MVC, this controller provides some structure. The lifecycle of the controller matches the one of its containing Activity, and its function to intermediate between the modules and the UI views, for example:

    public class InjectionExampleController
    		extends CyborgController {
    
    	// Inject multiple views and set an OnClickListener.
    	@ViewIdentifier(viewIds = {R.id.View1, R.id.View2, R.id.View3}, listeners = ViewListener.OnClick)
    	View[] views;
    
    	// Inject view and set an OnTextChangedListener.
    	@ViewIdentifier(viewId = R.id.InputText, listeners = ViewListener.OnTextChangedListener)
    	EditText inputText;
    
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


The controller routes the callbacks to itself from the views, where you can switch-case/if-else on the view id.

Next: Model