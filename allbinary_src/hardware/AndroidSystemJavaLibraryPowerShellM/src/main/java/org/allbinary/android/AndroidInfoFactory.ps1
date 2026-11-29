# Generated Code Do Not Modify
# package org.allbinary.android

class AndroidInfoFactory : JObject {
    [object] $version = 0
    static [object] $instance = $null

    static AndroidInfoFactory() {
        [AndroidInfoFactory]::instance = [AndroidInfoFactory]::new().jinit_AndroidInfoFactory_0()
    }

    [void] initFields_AndroidInfoFactory() {
        $this.version = [JInteger]::parseInt_1([Build]::VERSION.SDK)
    }

    [object] jinit_AndroidInfoFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AndroidInfoFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [AndroidInfoFactory]::instance
        return $null
    }
    [object] getVersion_0() {
        return $this.version
        return $null
    }
}


