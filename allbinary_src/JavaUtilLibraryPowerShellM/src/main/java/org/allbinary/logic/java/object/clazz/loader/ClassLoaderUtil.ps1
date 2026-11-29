# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType.clazz.loader

class ClassLoaderUtil : JObject {

    [void] initFields_ClassLoaderUtil() {
    }
    [object] jinit_ClassLoaderUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ClassLoaderUtil()
        return $this
    }
    static [object] getName_1($anyType) {
        $classLoader = [JR]::getClass($anyType).getClassLoader_0()
        if ((-not [JR]::isNull($classLoader))) {
            return ('ClassLoader: ' + [JR]::getClass($classLoader).getName_0())
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1('Unable to get ClassLoader'))
        return $null
    }
}


