# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLImageSpecificFactory : JObject {
    [object] $imageFactory = $null
    [object] $updating = $false
    static [object] $instance = $null

    static OpenGLImageSpecificFactory() {
        [OpenGLImageSpecificFactory]::instance = [OpenGLImageSpecificFactory]::new().jinit_OpenGLImageSpecificFactory_0()
    }

    [void] initFields_OpenGLImageSpecificFactory() {
        $this.imageFactory = [OpenGLImageFactory]::NULL_OPENGL_IMAGE_FACTORY
        $this.updating = $false
    }

    [object] jinit_OpenGLImageSpecificFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLImageSpecificFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLImageSpecificFactory]::instance
        return $null
    }
    [void] setImageFactory_1($imageFactory_l) {
        $this.imageFactory = $imageFactory_l
        [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('Selected Image Factory: ').append_1([StringUtil]::getInstance_0().toString_1($this.imageFactory)).toString_0(), $this, 'setImageFactory')
    }
    [object] getImageFactory_0() {
        return $this.imageFactory
        return $null
    }
}


