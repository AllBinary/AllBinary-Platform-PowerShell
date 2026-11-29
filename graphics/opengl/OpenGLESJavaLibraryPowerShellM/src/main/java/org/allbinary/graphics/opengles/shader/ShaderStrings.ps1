# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class ShaderStrings : JObject {
    [object] $NO_PROGRAM_HANDLE = $null
    [object] $UNIFORM_BLOCK_HANDLE = $null
    [object] $UNIFORM_HANDLE = $null
    [object] $UNIFORM_ATTRIBUTE_HANDLE = $null
    static [object] $instance = $null

    static ShaderStrings() {
        [ShaderStrings]::instance = [ShaderStrings]::new().jinit_ShaderStrings_0()
    }

    [void] initFields_ShaderStrings() {
        $this.NO_PROGRAM_HANDLE = 'No program handle'
        $this.UNIFORM_BLOCK_HANDLE = 'Uniform Block Handle: '
        $this.UNIFORM_HANDLE = 'Uniform Handle: '
        $this.UNIFORM_ATTRIBUTE_HANDLE = 'Uniform Attribute Handle: '
    }

    [object] jinit_ShaderStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShaderStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [ShaderStrings]::instance
        return $null
    }
}


