# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache

class ImageCacheable : JObject {
    [object] $name = $null

    [void] initFields_ImageCacheable() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_ImageCacheable_2($name_l, $anyType) {
        $this.jinit_JObject_0()
        $this.initFields_ImageCacheable()
        return $this
    }
    [object] getKey_0() {
        return $this.name
        return $null
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


