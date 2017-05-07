# Recycler-View

So... before you read on, how many line of code would you need to make a multi item type recycler view in pure Android?

This is with Cyborg:

    public class ControllerV1_Recycler
    		extends CyborgController {
    
    	@ViewIdentifier(viewId = R.id.RecyclerExample,
    					listeners = {ViewListener.OnRecyclerItemClicked})
    	private CyborgRecycler recycler;
    
    	private ControllerV1_Recycler() {
    		super(R.layout.v1_controller__recycler_example);
    	}
    
    	@Override
    	@SuppressWarnings("unchecked")
    	public void onCreate() {
    		CyborgAdapter<Number> numbers = new CyborgAdapter<Number>(activityBridge, IntegerRenderer.class, DoubleRenderer.class, FloatRenderer.class);
    		ListDataModel<Number> dataModel = new ListDataModel<Number>(Integer.class, Double.class, Float.class);
    		for (int i = 0; i < 500; i++) {
    			if (i % 2 == 0)
    				dataModel.addItems(i);
    			else if (i % 5 == 0)
    				dataModel.addItems((float) (i + 0.01 * i));
    			else
    				dataModel.addItems(i + 0.01 * i);
    		}
    		numbers.setDataModel(dataModel);
    		recycler.setAdapter(numbers);
    	}
    }