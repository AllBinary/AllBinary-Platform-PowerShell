# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class ShaderComposite : JObject {
    [object] $disableProgramShaderOpenGLProcessor = $null
    [object] $requiresOpenGLVersion = $null
    [object] $shaderArray = $null
    [object] $shaderInitializer = $null
    [object] $compositeShaderUpdater = $null
    [object] $modelViewProjection = $null
    [object] $colorOpenGLProcessor = $null
    [object] $vertexOpenGLProcessor = $null
    [object] $useProgramShaderOpenGLProcessor = $null
    [object] $shaderMatrixOpenGLProcessor = $null
    [object] $colorEnableVertexAttribArrayOpenGLProcessor = $null
    [object] $normalEnableVertexAttribArrayOpenGLProcessor = $null
    [object] $vertexEnableVertexAttribArrayOpenGLProcessor = $null
    [object] $textureEnableVertexAttribArrayOpenGLProcessor = $null
    [object] $colorDisableVertexAttribArrayOpenGLProcessor = $null
    [object] $normalDisableVertexAttribArrayOpenGLProcessor = $null
    [object] $vertexDisableVertexAttribArrayOpenGLProcessor = $null
    [object] $textureDisableVertexAttribArrayOpenGLProcessor = $null
    [object] $uniformLightPositionOpenGLProcessor = $null
    [object] $uniformLightColorOpenGLProcessor = $null
    [object] $uniformCameraPositionOpenGLProcessor = $null
    [object] $uniformTextureUnitOpenGLProcessor = $null
    [object] $programHandle = 0

    [void] initFields_ShaderComposite() {
        $this.useProgramShaderOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.shaderMatrixOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.colorEnableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.normalEnableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.vertexEnableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.textureEnableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.colorDisableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.normalDisableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.vertexDisableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.textureDisableVertexAttribArrayOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        $this.uniformLightPositionOpenGLProcessor = [NullOpenGLTextureProcessor]::getInstance_0()
        $this.uniformLightColorOpenGLProcessor = [NullOpenGLTextureProcessor]::getInstance_0()
        $this.uniformCameraPositionOpenGLProcessor = [NullOpenGLTextureProcessor]::getInstance_0()
        $this.uniformTextureUnitOpenGLProcessor = [NullOpenGLTextureProcessor]::getInstance_0()
    }
    [object] jinit_ShaderComposite_8($requiresOpenGLVersion_l, $shaderArray_l, $compositeShaderUpdater_l, $shaderInitializer_l, $modelViewProjection_l, $colorOpenGLProcessor_l, $vertexOpenGLProcessor_l, $disableProgramShaderOpenGLProcessor_l) {
        $this.jinit_JObject_0()
        $this.initFields_ShaderComposite()
        $this.requiresOpenGLVersion = $requiresOpenGLVersion_l
        $this.shaderArray = $shaderArray_l
        $this.shaderInitializer = $shaderInitializer_l
        $this.compositeShaderUpdater = $compositeShaderUpdater_l
        $this.modelViewProjection = $modelViewProjection_l
        $this.colorOpenGLProcessor = $colorOpenGLProcessor_l
        $this.vertexOpenGLProcessor = $vertexOpenGLProcessor_l
        $this.disableProgramShaderOpenGLProcessor = $disableProgramShaderOpenGLProcessor_l
        return $this
    }
    [void] init_1($gl) {
        $this.programHandle = $this.shaderInitializer.init_3($gl, $this.shaderArray, [StringUtil]::getInstance_0().getArrayInstance_0())
    }
}


