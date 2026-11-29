# Generated Code Do Not Modify
# package org.allbinary

class AndroidUtil : JObject {
    static [object] $NULL_ACTIVITY = $null
    static [object] $version = 0

    static AndroidUtil() {
        [AndroidUtil]::NULL_ACTIVITY = [Activity]::new().jinit_Activity_0()
        [AndroidUtil]::version = [JInteger]::parseInt_1([Build]::VERSION.SDK)
    }

    [void] initFields_AndroidUtil() {
    }

    [object] jinit_AndroidUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidUtil()
        return $this
    }
    static [object] isMemoryRestrictive_0() {
        if (([AndroidUtil]::version -lt 30)) {
            return $true
        }
        return $false
        return $null
    }
    static [object] isAndroid_0() {
        return $true
        return $null
    }
}


