# Generated Code Do Not Modify
# package javax.microedition.lcdui

class NullImage : JObject {
    static [object] $NULL_IMAGE_ARRAY = $null
    static [object] $NULL_IMAGE = $null

    static NullImage() {
        [NullImage]::NULL_IMAGE_ARRAY = [object[]]::new(0)
        [NullImage]::NULL_IMAGE = [Image]::new().jinit_Image_0()
    }

    [void] initFields_NullImage() {
    }

    [object] jinit_NullImage_0() {
        $this.jinit_JObject_0()
        $this.initFields_NullImage()
        return $this
    }
}


