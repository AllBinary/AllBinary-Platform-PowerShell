# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class AppRendererShaderUpdaterFactory : ShaderUpdater {
    [object] $NULL_SHADER_COMPOSITE_ARRAY = $null
    [object] $shaderCompositeArray = $null
    [object] $shaderOpenGLProcessorArray = $null
    static [object] $instanceC = $null

    static AppRendererShaderUpdaterFactory() {
        [AppRendererShaderUpdaterFactory]::instanceC = [AppRendererShaderUpdaterFactory]::new().jinit_AppRendererShaderUpdaterFactory_0()
    }

    [void] initFields_AppRendererShaderUpdaterFactory() {
        $this.NULL_SHADER_COMPOSITE_ARRAY = [object[]]::new(0)
        $this.shaderCompositeArray = $this.NULL_SHADER_COMPOSITE_ARRAY
        $this.shaderOpenGLProcessorArray = [object[]]::new(0)
    }

    [object] jinit_AppRendererShaderUpdaterFactory_0() {
        $this.jinit_ShaderUpdater_0()
        $this.initFields_AppRendererShaderUpdaterFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [AppRendererShaderUpdaterFactory]::instanceC
        return $null
    }
    [object] getTestShaders_0() {
        return $this.shaderOpenGLProcessorArray
        return $null
    }
    [void] setShaderComposite_1($object3d) {
    }
}


