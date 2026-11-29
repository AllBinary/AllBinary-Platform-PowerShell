# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class SmallBasicColorCacheFactory : JObject {
    [object] $SIZE = 0
    [object] $INDEX_TO_COLOR = $null
    [object] $BASIC_COLOR_ARRAY = $null
    [object] $colorIndex = 0
    static [object] $instance = $null

    static SmallBasicColorCacheFactory() {
        [SmallBasicColorCacheFactory]::instance = [SmallBasicColorCacheFactory]::new().jinit_SmallBasicColorCacheFactory_0()
    }

    [void] initFields_SmallBasicColorCacheFactory() {
        $this.SIZE = 255
        $this.INDEX_TO_COLOR = [int[]]::new($this.SIZE)
        $this.BASIC_COLOR_ARRAY = [object[]]::new($this.SIZE)
        $this.colorIndex = 0
    }
    static [object] getInstance_0() {
        return [SmallBasicColorCacheFactory]::instance
        return $null
    }
    [object] jinit_SmallBasicColorCacheFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SmallBasicColorCacheFactory()
        return $this
    }
    [void] add_1($basicDefaultColor) {
        $this.BASIC_COLOR_ARRAY[$this.colorIndex] = $basicDefaultColor
        $this.INDEX_TO_COLOR[$this.colorIndex] = $basicDefaultColor.intValue_0()
        $this.colorIndex++
    }
    [object] getAndOrCreate_1($colorAsInt) {
        $basicColor = $null
        $index = 0
        for (; ($index -lt $this.SIZE); $index++) {
            if (($this.INDEX_TO_COLOR[$index] -eq $colorAsInt)) {
                return $this.BASIC_COLOR_ARRAY[$index]
            }
        }
        $ALPHA_MASK = 0xFF000000
        $basicColor = [BasicColorFactory]::getInstance_0().createInstanceAN_3(($colorAsInt -band $ALPHA_MASK), ($colorAsInt -band 0x00FFFFFF), [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.add_1($basicColor)
        return $basicColor
        return $null
    }
}


