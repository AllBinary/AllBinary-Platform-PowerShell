# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader

class NativeLibraryHelperWrapper : JObject {
    [object] $libraryName = $null
    [object] $loader = $null
    [object] $anyType = $null

    [void] initFields_NativeLibraryHelperWrapper() {
    }
    [object] jinit_NativeLibraryHelperWrapper_1($libraryName_l) {
        $this.jinit_JObject_0()
        $this.initFields_NativeLibraryHelperWrapper()
        $this.setLibraryName_1($libraryName_l)
        return $this
    }
    [void] load_0() {
        $params = [object[]]::new(1)
        $params[0] = $this.getLibraryName_0()
        $classes = [object[]]::new(1)
        $classes[0] = [JR]::getClass($this.getLibraryName_0())
        $this.loader = [NativeLibraryClassLoader]::new().jinit_NativeLibraryClassLoader_1([JR]::getClass($this).getClassLoader_0())
        $myClass = $this.loader.loadClass_1('dynamic.NativeLibraryHelper')
        $constructor = $myClass.getConstructor_1($classes)
        $this.anyType = $constructor.newInstance_1($params)
        $commonStrings = [CommonStrings]::getInstance_0()
        $method = [JR]::getClass($this.anyType).getMethod_2($commonStrings.LOAD, $null)
        $method.invoke_2($this.anyType, $null)
    }
    [void] unload_0() {
        $this.anyType = $null
        $this.loader = $null
        [JSystem]::gc_0()
        [JSystem]::gc_0()
    }
    [object] toString_0() {
        return ('Library: ' + [JR]::str($this.getLibraryName_0()))
        return $null
    }
    [object] getLibraryName_0() {
        return $this.libraryName
        return $null
    }
    [void] setLibraryName_1($libraryName_l) {
        $this.libraryName = $libraryName_l
    }
}


