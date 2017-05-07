# CyborgReceiver

The receiver remains practically the same, you can pre-define the module type you want to work with, and once the onReceive will be called you would have access to the intent and module.

    public final class MyReceiver
    		extends CyborgReceiver<MyModule> {
    
    	public MyReceiver() {
    		super(MyModule.class);
    	}
    
    	@Override
    	protected void onReceive(final Intent intent, final MyModule module) {
    		module.doSomethingWithTheIntent(intent);
    	}
    }

If you don't want to be module dependent you could always do this:

    public final class MyReceiver
    		extends CyborgReceiverBase {

    	protected MyReceiver() {
    	}

    	@Override
    	public final void onReceive(Intent intent) {
    		... do what you need ...
    	}
    }


And if you wonder where did the context disappeared to, just call it... **getApplicationContext** it will come :)