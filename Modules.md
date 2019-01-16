Most problematic issue in Android is the Model management, the lack in the ability to pass instances between Activities is a real hole in the design of Android, and this is where Cyborg takes every corner of Android to the next level.

[Maybe watch the video tutorial?](https://youtu.be/qh7ddVq1Rr4)

[Check out the tutorial project](https://github.com/nu-art/cyborg-video-demo/tree/master/_tutorials/003-module-basics/module-basics)

If you had ever tried to use some feature of Android like: track the location of the device, catch networks drop events, develop a Bluetooth or NFC based application, integrate ads, use JNI libs, use Google analytics and anything else you might consider, together with the vast versions of Android, you'll find out that this requires a lot of configuration and is not trivial also for experienced developers but especially for beginners, and this is where the Modules come in...

Modules encapsulate the problematic logic and provide a consistent API for you to use, hiding all the possible overhead and can be accessed from \*\***ANYWHERE** in the code.

So if you have an application and you need to wrap some logic, you can create your own Module and access it from ANY part of the code, for example:
```java
@ModuleDescriptor
public class MyModule
  extends CyborgModule {
    
  private ArrayList<String> listOfStrings = new ArrayList<String>();
    
  @Override
  protected void init() {
    // if your module require initialization it can be performed here
    listOfStrings.add("1");
    listOfStrings.add("2");
    listOfStrings.add("3");
  }
    
  public String getString(int index) {
    return listOfStrings.get(index);
  }
    
  public void addString(String string) {
    listOfStrings.add(string);
  }
    
  public int getCount() {
    return listOfStrings.size();
  }
}
```
Next: [Module-Packs](https://github.com/nu-art/cyborg-core/wiki/Module-Packs)

** Read [Best-Practices](https://github.com/nu-art/cyborg-core/wiki/Best-Practices)