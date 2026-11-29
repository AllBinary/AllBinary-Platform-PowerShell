# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class CompositeShaderUpdater : ShaderUpdater {
    [object] $commonSeps = $null
    [object] $shaderStrings = $null
    [object] $uniformBlockHandleArray = $null
    [object] $uniformBlockArray = $null
    [object] $uniformHandleArray = $null
    [object] $uniformArray = $null
    [object] $attributeHandleArray = $null
    [object] $attributeArray = $null
    static [object] $instanceC = $null

    static CompositeShaderUpdater() {
        [CompositeShaderUpdater]::instanceC = [CompositeShaderUpdater]::new().jinit_CompositeShaderUpdater_4([StringUtil]::getInstance_0().getArrayInstance_0(), [StringUtil]::getInstance_0().getArrayInstance_0(), [StringUtil]::getInstance_0().getArrayInstance_0(), [NullUtil]::getInstance_0().NULL_INT_ARRAY)
    }

    [void] initFields_CompositeShaderUpdater() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.shaderStrings = [ShaderStrings]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [CompositeShaderUpdater]::instanceC
        return $null
    }
    [object] jinit_CompositeShaderUpdater_4($uniformBlockArray_l, $uniformArray_l, $attributeArray_l, $attributeHandleArray_l) {
        $this.jinit_ShaderUpdater_0()
        $this.initFields_CompositeShaderUpdater()
        $this.uniformBlockArray = $uniformBlockArray_l
        $this.uniformBlockHandleArray = [int[]]::new($this.uniformBlockArray.Length)
        $this.uniformArray = $uniformArray_l
        $this.uniformHandleArray = [int[]]::new($this.uniformArray.Length)
        $this.attributeArray = $attributeArray_l
        $this.attributeHandleArray = $attributeHandleArray_l
        return $this
    }
    [void] onSurfaceCreated_3($gl, $eglConfig, $programHandle) {
    }
    [void] onSurfaceDestroyed_1($gl) {
    }
}


