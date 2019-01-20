# Module Packs

In most cases your application would consist of more than one **Module** that would need to be initialized, some of these modules could be packed together and be setup altogether in a **ModulesPack**. 

Your application MUST consist of at least one ModulesPack class that you pass when initializing Cyborg (See [Initializing-Cyborg](https://github.com/nu-art/cyborg-core/wiki/Initializing-Cyborg))

```java
@SuppressWarnings("unchecked")
public class MyModu‰lePack
  extends ModulesPack {
    
  private MyModulePack() {
    super(MyModule.class);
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
NOTE: You'd need to declare a **ModulePack** for single or multiple Modules.
