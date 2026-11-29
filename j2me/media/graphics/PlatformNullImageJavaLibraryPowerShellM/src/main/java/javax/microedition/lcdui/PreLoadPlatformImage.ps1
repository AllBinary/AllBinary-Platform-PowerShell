# Generated Code Do Not Modify
# package javax.microedition.lcdui

class PreLoadPlatformImage : PlatformImage {
    static [object] $instance = $null

    static PreLoadPlatformImage() {
        [PreLoadPlatformImage]::instance = [PreLoadPlatformImage]::new().jinit_PreLoadPlatformImage_0()
    }

    [void] initFields_PreLoadPlatformImage() {
    }

    [object] jinit_PreLoadPlatformImage_0() {
        $this.jinit_PlatformImage_0()
        $this.initFields_PreLoadPlatformImage()
        return $this
    }
    static [object] getInstance_0() {
        return [PreLoadPlatformImage]::instance
        return $null
    }
}


