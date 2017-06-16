So... before you read on, how many line of code would you need to make a multi item type recycler view in pure Android?

[Maybe watch the video tutorial](https://youtu.be/F8ftkh45eBA)

[Check out the tutorial project](https://github.com/nu-art/cyborg-video-demo/tree/master/_tutorials/007-recycler/recycler)

This is with [Cyborg](https://github.com/nu-art/cyborg-video-demo/blob/master/_tutorials/007-recycler/recycler/src/main/java/com/nu/art/cyborg/tutorial/recycler/Controller_Recycler.java):

    public class Controller_Recycler
    		extends CyborgController {
    
    	@SuppressWarnings("unchecked")
    	private Class<? extends ItemRenderer<? extends Number>>[] RendererTypes = new Class[]{
    			Renderer_Integer.class,
    			Renderer_Float.class,
    			Renderer_Double.class
    	};
    
    	@SuppressWarnings("unchecked")
    	private Class<? extends Number>[] ItemTypes = new Class[]{
    			Integer.class,
    			Float.class,
    			Double.class
    	};
    
    	@ViewIdentifier(viewId = R.id.RV_Example,
    									listeners = {
    											ViewListener.OnRecyclerItemClicked,
    											ViewListener.OnRecyclerItemLongClicked
    									})
    	private CyborgRecycler recycler;
    
    	private DataModelGetter resolver;
    
    	private CyborgAdapter<Number> adapter;
    
    	public Controller_Recycler() {
    		super(R.layout.controller__recycler);
    	}
    
    	@Override
    	protected void onCreate() {
    		adapter = new CyborgAdapter<Number>(this, RendererTypes);
    		resolver = new DataModelGetter();
    		adapter.setResolver(resolver);
    		recycler.setAdapter(adapter);
    	}
    
    	@Override
    	protected void onResume() {
    		adapter.invalidateDataModel();
    	}
    
    	@Override
    	protected void onPause() {
    		super.onPause();
    		resolver.startingIndex += 1;
    	}
    
    	@Override
    	public boolean onRecyclerItemLongClicked(RecyclerView parentView, View view, int position) {
    		logInfo("long clicked: " + resolver.dataModel.getItemForPosition(position));
    		return super.onRecyclerItemLongClicked(parentView, view, position);
    	}
    
    	@Override
    	public void onRecyclerItemClicked(RecyclerView parentView, View view, int position) {
    		logInfo("clicked: " + resolver.dataModel.getItemForPosition(position));
    	}
    
    	@Override
    	public boolean onLongClick(View v) {
    		return true;
    	}
    
    	private class DataModelGetter
    			implements Getter<DataModel<Number>> {
    
    		int startingIndex = 0;
    
    		private ListDataModel<Number> dataModel = new ListDataModel<Number>(ItemTypes);
    
    		@Override
    		public DataModel<Number> get() {
    			dataModel.clear();
    
    			for (int i = startingIndex; i < 100; i++) {
    				if (i % 5 == 0)
    					dataModel.add(i * 1.1);
    				else if (i % 2 == 0)
    					dataModel.add(i * 1.1f);
    				else
    					dataModel.add(i);
    			}
    			return dataModel;
    		}
    	}
    
    	private class Renderer_Integer
    			extends ItemRenderer<Integer> {
    
    		@ViewIdentifier(viewId = R.id.TV_Number,
    										listeners = {})
    		private TextView number;
    
    		Renderer_Integer() {
    			super(R.layout.renderer__number);
    		}
    
    		@Override
    		protected void renderItem(Integer item) {
    			number.setText("int: " + item);
    		}
    	}
    
    	private class Renderer_Float
    			extends ItemRenderer<Float> {
    
    		@ViewIdentifier(viewId = R.id.TV_Number,
    										listeners = {})
    		private TextView number;
    
    		Renderer_Float() {
    			super(R.layout.renderer__number);
    		}
    
    		@Override
    		protected void renderItem(Float item) {
    			number.setText("float: " + item);
    		}
    	}
    
    	private class Renderer_Double
    			extends ItemRenderer<Double> {
    
    		@ViewIdentifier(viewId = R.id.TV_Number,
    										listeners = {})
    		private TextView number;
    
    		Renderer_Double() {
    			super(R.layout.renderer__number);
    		}
    
    		@Override
    		protected void renderItem(Double item) {
    			number.setText("double: " + item);
    		}
    	}
    }

So how does sit work:
 - CyborgAdapter is the entity that renders the items on screen so the parameters are the activity bridge, and a list of ItemRenderers, that define how to render each item type.
[Cyborg](https://github.com/nu-art/cyborg-video-demo/blob/master/_tutorials/007-recycler/recycler/src/main/java/com/nu/art/cyborg/tutorial/recycler/Controller_Recycler.java)
 - DataModel is the entity that holds all the items that will be rendered in the list, bounded by the type defined in the generic parameter, in the above case Number.

NOTE: Item types and ItemRenderer type **MUST** be in the same orderer in the above example Integer.class and IntegerRenderer.class are first, and the rest follows... again... **MUST**!!