# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageStrings : JObject {
    [object] $PNG = $null
    [object] $PNG_EXTENSION = $null
    static [object] $instance = $null

    static ImageStrings() {
        [ImageStrings]::instance = [ImageStrings]::new().jinit_ImageStrings_0()
    }

    [void] initFields_ImageStrings() {
        $this.PNG = 'PNG'
        $this.PNG_EXTENSION = '.png'
    }

    [object] jinit_ImageStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageStrings]::instance
        return $null
    }
}


