# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

class NullShaderComposite : ShaderComposite {
    static [object] $instance = $null

    static NullShaderComposite() {
        [NullShaderComposite]::instance = [NullShaderComposite_NullShaderComposite_Anon_instance_1]::new().jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8([OpenGLCapabilities]::getInstance_0().VERSION_2_0, [object[]]@([Shader]::new().jinit_Shader_0(), [Shader]::new().jinit_Shader_0()), [CompositeShaderUpdater]::getInstance_0(), [ShaderInitializer]::getInstance_0(), [ModelViewProjection]::getInstance_0(), [NullOpenGLProcessorFactory]::getInstance_0(), [NullOpenGLProcessorFactory]::getInstance_0(), [NullOpenGLProcessorFactory]::getInstance_0())
    }

    [void] initFields_NullShaderComposite() {
    }
    static [object] getInstance_0() {
        return [NullShaderComposite]::instance
        return $null
    }
    [object] jinit_NullShaderComposite_8($requiresOpenGLVersion_l, $shaderArray_l, $compositeShaderUpdater_l, $shaderInitializer_l, $modelViewProjection_l, $colorOpenGLProcessor_l, $vertexOpenGLProcessor_l, $disableProgramShaderOpenGLProcessor_l) {
        $this.jinit_ShaderComposite_8($requiresOpenGLVersion_l, $shaderArray_l, $compositeShaderUpdater_l, $shaderInitializer_l, $modelViewProjection_l, $colorOpenGLProcessor_l, $vertexOpenGLProcessor_l, $disableProgramShaderOpenGLProcessor_l)
        $this.initFields_NullShaderComposite()
        $this.useProgramShaderOpenGLProcessor = [NullOpenGLProcessorFactory]::getInstance_0()
        return $this
    }
}

class NullShaderComposite_NullShaderComposite_Anon_instance_1 : NullShaderComposite {

    [void] initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1() {
    }
        [object] jinit_NullShaderComposite_NullShaderComposite_Anon_instance_1_8($jarg0, $jarg1, $jarg2, $jarg3, $jarg4, $jarg5, $jarg6, $jarg7) {
            $this.jinit_NullShaderComposite_8($jarg0, $jarg1, $jarg2, $jarg3, $jarg4, $jarg5, $jarg6, $jarg7)
            $this.initFields_NullShaderComposite_NullShaderComposite_Anon_instance_1()
            return $this
        }
        [void] init_1($gl) {
        }
}


