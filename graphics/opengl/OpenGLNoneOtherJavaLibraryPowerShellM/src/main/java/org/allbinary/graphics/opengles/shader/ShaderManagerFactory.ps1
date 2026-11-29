# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class ShaderManagerFactory : JObject {
    static [object] $instance = $null

    static ShaderManagerFactory() {
        [ShaderManagerFactory]::instance = [ShaderManagerFactory]::new().jinit_ShaderManagerFactory_0()
    }

    [void] initFields_ShaderManagerFactory() {
    }

    [object] jinit_ShaderManagerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShaderManagerFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ShaderManagerFactory]::instance
        return $null
    }
    [object] create_0() {
        return [ShaderManager]::getInstance_0()
        return $null
    }
}


