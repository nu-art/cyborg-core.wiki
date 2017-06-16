So here is an example of a storage module:

[Watch the video tutorial](https://youtu.be/McaOy9z9G7k)

[Check out the tutorial project](https://github.com/nu-art/cyborg-video-demo/tree/master/_tutorials/005-shared-preferences/shared-preferences)


(NOTE: All of the preferences members MUST be in a module, why...? read my Cyborg best practices.)

    @ModuleDescriptor
    public final class MyStorageModule
    		extends CyborgModule {
    
    	/**
    	 * These represent the {@link SharedPreferences} details for the {@link PreferencesStorage} to use!
    	 *
    	 * @author TacB0sS
    	 */
    	public enum CyborgDemoPreferences
    			implements PreferencesStorage {
    		Persistent("Persistent", Application.MODE_PRIVATE),
    		Private("Default", Application.MODE_PRIVATE),
    		OtherStuff("OtherStuff", Application.MODE_PRIVATE),;
    
    		private String preferencesName;
    
    		private int mode;
    
    		CyborgDemoPreferences(String name, int mode) {
    			this.preferencesName = name;
    			this.mode = mode;
    		}
    
    		@Override
    		public String getPreferencesName() {
    			return preferencesName;
    		}
    
    		@Override
    		public int getMode() {
    			return mode;
    		}
    	}
    
    	/**
    	 * The value set will expire 30 seconds after setting it.
    	 */
    	public PreferenceKey<String> expiredString;
    
    	/**
    	 * This will be stored in the private shared preferences.
    	 */
    	public PreferenceKey<String> privateString;
    
    	/**
    	 * This will be a public integer.
    	 */
    	public PreferenceKey<Integer> integerValue;
    
    	/**
    	 * Just another example to emphasis the type restriction this Architecture have.
    	 */
    	public PreferenceKey<Long> longValue;
    
    	@Override
    	protected void init() {
    		PreferencesModule preferences = getModule(PreferencesModule.class);
    		expiredString = preferences.new StringPreference("Private - This will expire", "No Value Set", 30000, CyborgDemoPreferences.Persistent);
    		privateString = preferences.new StringPreference("Private - This Key Saves String", "If I would ever need a default value it would be here with the rest of the default values I would ever use in the entire app!!!");
    		integerValue = preferences.new IntegerPreference("Public - This Key Saves an int", -111, CyborgDemoPreferences.OtherStuff);
    		longValue = preferences.new LongPreference("Public - This Key Saves a long", -1L, CyborgDemoPreferences.OtherStuff);
    	}
    }
    
You can define a storage key, that will be used for specific data, or just use the general one for everything... your choice.

The added value that this setup gives a developer is to set and get the value of the preference with a predefined type and default value.

and all just by calling for example:

    String value = privateString.get();

or 
    
    privateString.set("Some other value");


SharedPreferences just got simpler....