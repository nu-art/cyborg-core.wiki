# Module Packs

In most cases your application would consist of more than one **Module** that would need to be initialized, some of these modules could be packed together and be setup altogether in a **ModulesPack**.

For example Cyborg has [BasePack](../blob/master/src/main/java/com/nu/art/cyborg/core/modules/CyborgBasePack.java) that is added with all the core functionality Modules.

Your application SHOULD consist of at least one ModulesPack class that you pass when initializing Cyborg (See [Create new app](core--new-app)) if is has a state you would like to preserve of api calls to perform.

```java
@SuppressWarnings("unchecked")
public class MyModulePack
  extends ModulesPack {
    
  private MyModulePack() {
    super(MyModule1.class, MyModule2.class);
  }
    
  @Override
  protected void preBuildModules() {
    // You can get any module declared in the constructor and PRE-CONFIGURE it before it is initialized.
    getModule(MyModule.class).addString("0");
  }
    
  @Override
  protected void postBuildModules() {
    // Technically you can ask for any module and POST-CONFIGURE after it has initialized.
    getModule(MyModule.class).addString("4");
  }
}
```

NOTE: Also if you'r app has a single Module, you'd still need to declare a **ModulePack**.
