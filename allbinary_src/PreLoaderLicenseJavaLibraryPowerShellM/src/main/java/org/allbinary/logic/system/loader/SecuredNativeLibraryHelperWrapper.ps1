# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader

class SecuredNativeLibraryHelperWrapper : NativeLibraryHelperWrapper {
    [object] $securedNativeLibraryInterface = $null

    [void] initFields_SecuredNativeLibraryHelperWrapper() {
    }
    [object] jinit_SecuredNativeLibraryHelperWrapper_1($securedNativeLibraryInterface_l) {
        $this.jinit_NativeLibraryHelperWrapper_1($securedNativeLibraryInterface_l.getLibraryName_0())
        $this.initFields_SecuredNativeLibraryHelperWrapper()
        $this.securedNativeLibraryInterface = $securedNativeLibraryInterface_l
        return $this
    }
    [object] unlock_1($abeClientInformation) {
        return $this.securedNativeLibraryInterface.unlock_1([AbKeys]::getInstance_0().getKey_2($abeClientInformation, $this.securedNativeLibraryInterface.getName_0()))
        return $null
    }
}


