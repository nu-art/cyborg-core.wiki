# "Shared Preferences"

So after years and years of using the crappy API of Android SharedPreferences, I have encountered a situation where saving
a large entry of 5mb causes a deadlock, and the thread calling the apply method would die along with any other thread calling
it in the future..

So I have just implemented a pure Java [local-storage] solution:

We will look into [this example]:
**NOTE:** MOST of the preferences members SHOULD be in a module, why...? read Cyborg's [Best Practices]

The default storage folder is set in CyborgBasePack, we could however define an extra storage group that would be saved outside
the scope of the app folder, but managing it and the permissions is up to us!!

**NOTE:** If we would want to manipulate the PreferencesModule we would need to define declare our ModulePack Would be using it!!

Then in the init callback we define a new group and pass a file path that would be in stored on the sdcard

```java
@SuppressWarnings("unchecked")
public class BasicModulePack
	extends ModulesPack {

	private static final Class[] ModuleClasses = {
		PreferencesModule.class,
		TestPrefsModule.class
	};

	BasicModulePack() {
		super(ModuleClasses);
	}

	@Override
	protected void init() {
    	getModule(PreferencesModule.class).defineGroup("external", new File(Environment.getExternalStorageDirectory(), "external.json"));
	}
}
```

# Using the preferences

```java
public class TestPrefsModule
	extends CyborgModule {

	private IntegerPreference integer = new IntegerPreference("integer", -10);

	private StringPreference string = new StringPreference("string", "we have no value").setStorageGroup("my-new-storage");

	private BooleanPreference bool = new BooleanPreference("bool", false).setExpires(DateTimeTools.Minute);

	@Override
	protected void init() {
		getModule(PreferencesModule.class).dropPreferences("my-new-storage");

		//		string.set(30);
	}

	public void updateBool(boolean bool) {
		this.bool.set(bool);
		this.bool.get();
	}

	public void updateInteger(int integer) {
		this.integer.set(integer);
	}

	public int getInteger() {
		return this.integer.get();
	}
}
```    

### Preferences can come in all types..

The following would create an IntegerPreference with key "integer" and a default value of -10.

```java
	private IntegerPreference integer = new IntegerPreference("integer", -10);
```

The following would create an StringPreference with key "string" and a default value of "we have no value"
that would be stored in another file/group called "my-new-storage".

```java
	private StringPreference string = new StringPreference("string", "we have no value").setStorageGroup("my-new-storage");
```

The following would create an BooleanPreference with key "bool" and a default value of "false" the value stored in this pref
would only be valid till the expiration interval passes after your last set, once expired the entry if queried would be deleted
from the storage.

```java
	private BooleanPreference bool = new BooleanPreference("bool", false).setExpires(DateTimeTools.Minute);
```

The following would create an CustomPreference with key "pref-custom" and a default value of "new HashMap()".
You can append items to the map and save it as shown bellow.

```java
	private CustomPreference<HashMap> mapPref = new CustomPreference<>("pref-custom", new HashMap()).setItemType(HashMap.class);

	public void addToMap(String key, String value) {
		HashMap map = this.mapPref.get();
		map.put(key, value);
		this.mapPref.set(map);
	}
```

You can also define an EnumPreference, to save enum values...

```java
	private EnumPreference<TestEnum> enumPref = new EnumPreference<>("pref-enum", TestEnum.class, TestEnum.DefaultValue).setEnumType(TestEnum.class);
```

The following would delete the file and the content of the respective group provided.

```java
    getModule(PreferencesModule.class).dropPreferences("my-new-storage");
```


SharedPreferences just got simpler....

[the ModulePack]:
[this example]: https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/005-shared-preferences/shared-preferences
[local-storage]: https://github.com/nu-art/local-storage
[Best Practices]: other--best-practices