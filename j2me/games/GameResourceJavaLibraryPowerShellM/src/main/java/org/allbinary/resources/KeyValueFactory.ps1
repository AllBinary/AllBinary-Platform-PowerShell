# Generated Code Do Not Modify
# package org.allbinary.resources

class KeyValueFactory : JObject {
    [object] $MAP = $null
    static [object] $instance = $null

    static KeyValueFactory() {
        [KeyValueFactory]::instance = [KeyValueFactory]::new().jinit_KeyValueFactory_0()
    }

    [void] initFields_KeyValueFactory() {
        $this.MAP = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [object] jinit_KeyValueFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_KeyValueFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [KeyValueFactory]::instance
        return $null
    }
    [object] get_1($key) {
        if ((-not $this.MAP.containsKey_1($key))) {
            return $key
        }
        return $this.MAP.get_1($key)
        return $null
    }
}


