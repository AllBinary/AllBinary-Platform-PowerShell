# Generated Code Do Not Modify
# package javax.microedition.lcdui

class PostLoadPlatformImage : PlatformImage {
    static [object] $instance = $null

    static PostLoadPlatformImage() {
        [PostLoadPlatformImage]::instance = [PostLoadPlatformImage]::new().jinit_PostLoadPlatformImage_0()
    }

    [void] initFields_PostLoadPlatformImage() {
    }

    [object] jinit_PostLoadPlatformImage_0() {
        $this.jinit_PlatformImage_0()
        $this.initFields_PostLoadPlatformImage()
        return $this
    }
    static [object] getInstance_0() {
        return [PostLoadPlatformImage]::instance
        return $null
    }
}


