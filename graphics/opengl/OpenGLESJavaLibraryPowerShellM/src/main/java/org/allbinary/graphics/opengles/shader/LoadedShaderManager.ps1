# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class LoadedShaderManager : JObject {
    static [object] $instance = $null

    static LoadedShaderManager() {
        [LoadedShaderManager]::instance = [ShaderManager]::new().jinit_ShaderManager_2([JR]::i32(-1), [JR]::i32(-1))
    }

    [void] initFields_LoadedShaderManager() {
    }

    [object] jinit_LoadedShaderManager_0() {
        $this.jinit_JObject_0()
        $this.initFields_LoadedShaderManager()
        return $this
    }
    static [object] getInstance_0() {
        return [LoadedShaderManager]::instance
        return $null
    }
}


