Defining and setting custom attributes can be hell, Cyborg makes this so much simpler:

We define an interface to accept the attribute value:

    public interface AttributeSetterV1_CustomValueInterface {
    
    	void setAttributeValue(String value);
    }


Define a controller that implements that interface: 

    public class ControllerV1_CustomAttribute
    		extends CyborgController
    		implements AttributeSetterV1_CustomValueInterface {
    
    	@ViewIdentifier(viewId = R.id.AttributeValue)
    	TextView attributeValue;
    
    	ControllerV1_CustomAttribute() {
    		super(R.layout.v1_controller__custom_attribute);
    	}
    
    	@Override
    	public final void setAttributeValue(String value) {
    		attributeValue.setText(value);
    	}
    }


Define an attribute setter:

    public class AttributeSetterV1_CustomValue
    		extends AttributesSetter<AttributeSetterV1_CustomValueInterface> {
    
    	private static int[] ids = new int[]{R.styleable.CustomAttribute_example};
    
    	public AttributeSetterV1_CustomValue() {
    		super(AttributeSetterV1_CustomValueInterface.class, R.styleable.CustomAttribute, ids);
    	}
    
    	@Override
    	protected void setAttribute(AttributeSetterV1_CustomValueInterface instance, TypedArray a, int attr) {
    		if (attr == R.styleable.CustomAttribute_example) {
    			String customValue = a.getString(attr);
    			instance.setAttributeValue(customValue == null ? "No Value Set" : customValue);
    		}
    	}
    }

(NOTE: You could just the same define the controller class instead of the interface if the attribute will be used ONLY for that controller, I recommend interfaces for cases like fonts where you cannot have a common parent class for TextView and EditText, except an interface)


Defining the attribute:

    <declare-styleable name="CustomAttribute">
        <attr name="example" format="string"/>
    </declare-styleable>


Layout XML for the controller:

    <com.nu.art.cyborg.core.CyborgView
        android:id="@+id/fragment"
        xmlns:android="http://schemas.android.com/apk/res/android"
        xmlns:custom="http://schemas.android.com/apk/res-auto"
        xmlns:custom1="http://schemas.android.com/apk/com.nu.art.cyborg.demo"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
        custom1:example1="1111111"
        custom1:example2="2222222"
        custom:controller="com.nu.art.cyborg.demo.ui.controllers.customAttributeExample.ControllerV1_CustomAttribute"
        custom:example="00000000"
        custom:tag="dasda"/>


And there you go... encapsulated reusable attributes. 