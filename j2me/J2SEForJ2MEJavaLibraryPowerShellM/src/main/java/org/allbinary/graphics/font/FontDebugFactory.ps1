# Generated Code Do Not Modify
# package org.allbinary.graphics.font

class FontDebugFactory : JObject {
    static [object] $instance = $null

    static FontDebugFactory() {
        [FontDebugFactory]::instance = [FontDebugFactory]::new().jinit_FontDebugFactory_0()
    }

    [void] initFields_FontDebugFactory() {
    }

    [object] jinit_FontDebugFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_FontDebugFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [FontDebugFactory]::instance
        return $null
    }
    [void] setFont_2($font, $graphics) {
        $graphics.setFont_1($font)
    }
}


