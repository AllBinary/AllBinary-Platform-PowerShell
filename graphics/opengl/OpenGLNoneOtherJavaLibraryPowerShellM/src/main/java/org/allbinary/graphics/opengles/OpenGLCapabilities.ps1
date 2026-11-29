# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLCapabilities : JObject {
    [object] $CUSTOM_GL_SURFACE_VIEW = $false
    [object] $VERSION_1_0 = $null
    [object] $VERSION_1_1 = $null
    [object] $VERSION_2_0 = $null
    [object] $VERSION_3_0 = $null
    [object] $VERSION_3_1 = $null
    [object] $VERSION_3_2 = $null
    [object] $VERSION_HIGHER_THAN_EXISTS = $null
    [object] $glVersion = $null
    [object] $shaderVersion = 0
    [object] $glInstanceVersion = $null
    [object] $maxTextureSize = 0
    static [object] $instance = $null

    static OpenGLCapabilities() {
        [OpenGLCapabilities]::instance = [OpenGLCapabilities]::new().jinit_OpenGLCapabilities_0()
    }

    [void] initFields_OpenGLCapabilities() {
        $this.CUSTOM_GL_SURFACE_VIEW = $true
        $this.VERSION_1_0 = '1.0'
        $this.VERSION_1_1 = '1.1'
        $this.VERSION_2_0 = '2.0'
        $this.VERSION_3_0 = '3.0'
        $this.VERSION_3_1 = '3.1'
        $this.VERSION_3_2 = '3.2'
        $this.VERSION_HIGHER_THAN_EXISTS = '999.999'
        $this.glVersion = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.shaderVersion = 0
        $this.glInstanceVersion = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.maxTextureSize = 64
    }
    static [object] getInstance_0() {
        return [OpenGLCapabilities]::instance
        return $null
    }
    [object] jinit_OpenGLCapabilities_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLCapabilities()
        return $this
    }
    [object] isInitialized_0() {
        return $true
        return $null
    }
    [void] initCapabilities_1($gl) {
    }
    [object] isGlExtensionDrawTexture_0() {
        return $false
        return $null
    }
    [object] getGlVersion_0() {
        return $this.glVersion
        return $null
    }
    [object] isVertexBufferObjectSupport_0() {
        return $false
        return $null
    }
    [object] isTextureSizeValid_1($widthAndHeight) {
        return $true
        return $null
    }
}


