# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item

class CustomItemUtil : JObject {
    [object] $CUSTOM_ITEM_ARRAY = $null
    static [object] $instance = $null

    static CustomItemUtil() {
        [CustomItemUtil]::instance = [CustomItemUtil]::new().jinit_CustomItemUtil_0()
    }

    [void] initFields_CustomItemUtil() {
        $this.CUSTOM_ITEM_ARRAY = [object[]]::new(0)
    }

    [object] jinit_CustomItemUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomItemUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [CustomItemUtil]::instance
        return $null
    }
}


