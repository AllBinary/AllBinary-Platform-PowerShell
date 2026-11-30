# Generated Code Do Not Modify
# package org.allbinary.image

class ImageTypeUtil : JObject {
    [object] $PNG = $null
    [object] $JPG = $null
    [object] $GIF = $null
    [object] $list = $null
    static [object] $SINGLETON = $null

    static ImageTypeUtil() {
        [ImageTypeUtil]::SINGLETON = [ImageTypeUtil]::new().jinit_ImageTypeUtil_0()
    }

    [void] initFields_ImageTypeUtil() {
        $this.PNG = 'png'
        $this.JPG = 'jpg'
        $this.GIF = 'gif'
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_ImageTypeUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageTypeUtil()
        $this.list.add_1($this.JPG)
        $this.list.add_1($this.GIF)
        $this.list.add_1($this.PNG)
        return $this
    }
    [object] isSupported_1($mediaFileType) {
        $mediaFileType = $mediaFileType.toLowerCase_0()
        $index = [JR]::i32($this.list.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $name = $this.list.get_1($index)
            if (([JR]::eq($mediaFileType.compareTo_1($name), 0))) {
                return $true
            }
        }
        return $false
        return $null
    }
    static [object] getInstance_0() {
        return [ImageTypeUtil]::SINGLETON
        return $null
    }
}


