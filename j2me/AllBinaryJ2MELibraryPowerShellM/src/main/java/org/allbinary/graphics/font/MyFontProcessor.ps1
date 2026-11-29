# Generated Code Do Not Modify
# package org.allbinary.graphics.font

class MyFontProcessor : JObject {
    static [object] $instance = $null

    static MyFontProcessor() {
        [MyFontProcessor]::instance = [MyFontProcessor]::new().jinit_MyFontProcessor_0()
    }

    [void] initFields_MyFontProcessor() {
    }

    [object] jinit_MyFontProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_MyFontProcessor()
        return $this
    }
    static [object] defaultCharWidth_1($font) {
        return $font.charWidth_1(67)
        return $null
    }
    static [object] defaultStringWidth_2($font, $size) {
        return ([MyFontProcessor]::defaultCharWidth_1($font) * $size)
        return $null
    }
    static [object] getInstance_0() {
        return [MyFontProcessor]::instance
        return $null
    }
    [void] process_1($graphics) {
    }
}


