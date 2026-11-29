# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class ShaderInitializer : JObject {
    [object] $commonStrings = $null
    static [object] $instance = $null

    static ShaderInitializer() {
        [ShaderInitializer]::instance = [ShaderInitializer]::new().jinit_ShaderInitializer_0()
    }

    [void] initFields_ShaderInitializer() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }

    [object] jinit_ShaderInitializer_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShaderInitializer()
        return $this
    }
    static [object] getInstance_0() {
        return [ShaderInitializer]::instance
        return $null
    }
    [object] init_3($gl, $shader, $attributeArray) {
        return [JR]::i32(-1)
        return $null
    }
}


