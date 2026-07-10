# MyClass
A lightweight library to implement simple classes in your lua script.

## Document
```lua
class.Class( obj ) -> Class
```
* ```obj```: An object which has all class methods and properties. You can define initializer function by using ```__init``` key. Please note that ```__init``` function should return `self`.