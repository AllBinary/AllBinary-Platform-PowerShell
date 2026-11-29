# Generated Code Do Not Modify
# package org.platform

class ThreedObjResources : JObject {
    [object] $hashtable = $null
    static [object] $instance = $null

    static ThreedObjResources() {
        [ThreedObjResources]::instance = [ThreedObjResources]::new().jinit_ThreedObjResources_0()
    }

    [void] initFields_ThreedObjResources() {
        $this.hashtable = [StdUtil]::getInstance_0().createHashtable_0()
    }

    [object] jinit_ThreedObjResources_0() {
        $this.jinit_JObject_0()
        $this.initFields_ThreedObjResources()
        return $this
    }
    static [object] getInstance_0() {
        return [ThreedObjResources]::instance
        return $null
    }
    [object] get_1($resourceName) {
        $resourceName2 = $this.hashtable.get_1($resourceName)
        if ((-not [JR]::isNull($resourceName2))) {
            return $resourceName2
        }
        return $resourceName
        return $null
    }
}


