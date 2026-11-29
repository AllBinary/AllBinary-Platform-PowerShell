# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader

class NativeLibraryClassLoader : ClassLoader {
    [object] $message = $null

    [void] initFields_NativeLibraryClassLoader() {
        $this.message = 'This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries'
    }
    [object] jinit_NativeLibraryClassLoader_1($parent) {
        $this.jinit_ClassLoader_1($parent)
        $this.initFields_NativeLibraryClassLoader()
        return $this
    }
}


