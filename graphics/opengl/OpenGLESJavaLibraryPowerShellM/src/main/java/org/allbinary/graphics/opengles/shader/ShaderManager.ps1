# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class ShaderManager : JObject {
    [object] $commonStrings = $null
    [object] $LOAD_SHADER = $null
    [object] $__VERSION__ = $null
    [object] $GL_VERTEX_SHADER = 0
    [object] $GL_FRAGMENT_SHADER = 0
    static [object] $instance = $null

    static ShaderManager() {
        [ShaderManager]::instance = [ShaderManager]::new().jinit_ShaderManager_2([JR]::i32(-1), [JR]::i32(-1))
    }

    [void] initFields_ShaderManager() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.LOAD_SHADER = 'loadShader'
        $this.__VERSION__ = '__VERSION__'
    }
    static [object] getInstance_0() {
        return [ShaderManager]::instance
        return $null
    }
    [object] jinit_ShaderManager_2($GL_VERTEX_SHADER_l, $GL_FRAGMENT_SHADER_l) {
        $this.jinit_JObject_0()
        $this.initFields_ShaderManager()
        $this.GL_VERTEX_SHADER = $GL_VERTEX_SHADER_l
        $this.GL_FRAGMENT_SHADER = $GL_FRAGMENT_SHADER_l
        return $this
    }
    [object] load_4($gl, $resource, $shaderAsStringArray, $shaderType) {
        return [JR]::i32(-1)
        return $null
    }
    [object] loadShader_4($gl, $resource, $stringList, $shaderType) {
        return [JR]::i32(-1)
        return $null
    }
}


