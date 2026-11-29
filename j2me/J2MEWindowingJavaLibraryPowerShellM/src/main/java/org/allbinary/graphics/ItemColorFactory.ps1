# Generated Code Do Not Modify
# package org.allbinary.graphics

class ItemColorFactory : JObject {
    [object] $INVERT_PAINT = 0
    [object] $PAINT = 0
    [object] $TEXT_FIELD_NO_FOCUS = 0
    static [object] $instance = $null

    static ItemColorFactory() {
        [ItemColorFactory]::instance = [ItemColorFactory]::new().jinit_ItemColorFactory_0()
    }

    [void] initFields_ItemColorFactory() {
        $this.INVERT_PAINT = 0xFF000000
        $this.PAINT = 0xFFe07718
        $this.TEXT_FIELD_NO_FOCUS = 0x7F7F7F
    }

    [object] jinit_ItemColorFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ItemColorFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ItemColorFactory]::instance
        return $null
    }
}


