# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class Shader : JObject {
    [object] $shaderName = $null
    [object] $shaderStringList = $null
    [object] $shaderAsString = $null
    [object] $shaderHandle = 0

    [void] initFields_Shader() {
        $this.shaderName = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.shaderStringList = [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
        $this.shaderAsString = [StringUtil]::getInstance_0().EMPTY_STRING
    }

    [object] jinit_Shader_0() {
        $this.jinit_JObject_0()
        $this.initFields_Shader()
        return $this
    }
}


