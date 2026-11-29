# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLCapabilities : JObject {
    [object] $logUtil = $null
    [object] $CUSTOM_GL_SURFACE_VIEW = $false
    [object] $stringUtil = $null
    [object] $initialized = $false
    [object] $glVersionString = $null
    [object] $glShaderVersionString = $null
    [object] $shaderVersion = 0
    [object] $glRenderer = $null
    [object] $glVendor = $null
    [object] $glExtensions = $null
    [object] $possiblyAccelerated = $false
    [object] $acceleratedString = $null
    [object] $maxTextureSize = 0
    [object] $VERSION_1_0 = $null
    [object] $VERSION_1_1 = $null
    [object] $VERSION_2_0 = $null
    [object] $VERSION_3_0 = $null
    [object] $VERSION_3_1 = $null
    [object] $VERSION_3_2 = $null
    [object] $VERSION_HIGHER_THAN_EXISTS = $null
    [object] $VERSION_UNK = $null
    [object] $GL_EXT_GPU_SHADER_100 = $null
    [object] $GL_EXT_GPU_SHADER4 = $null
    [object] $glVersion = $null
    [object] $glInstanceVersion = $null
    [object] $glExtensionDrawTexture = $false
    [object] $glThreedDrawTexture = $false
    [object] $glExtensionGPUShader4 = $false
    [object] $glExtensionGPUShader100 = $false
    [object] $vertexBufferObjectSupport = $false
    static [object] $instance = $null

    static OpenGLCapabilities() {
        [OpenGLCapabilities]::instance = [OpenGLCapabilities]::new().jinit_OpenGLCapabilities_0()
    }

    [void] initFields_OpenGLCapabilities() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.CUSTOM_GL_SURFACE_VIEW = $true
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.initialized = $false
        $this.glVersionString = $this.stringUtil.EMPTY_STRING
        $this.glShaderVersionString = $this.stringUtil.EMPTY_STRING
        $this.shaderVersion = 0
        $this.glRenderer = $this.stringUtil.EMPTY_STRING
        $this.glVendor = $this.stringUtil.EMPTY_STRING
        $this.glExtensions = $this.stringUtil.EMPTY_STRING
        $this.acceleratedString = $this.stringUtil.EMPTY_STRING
        $this.maxTextureSize = 64
        $this.VERSION_1_0 = '1.0'
        $this.VERSION_1_1 = '1.1'
        $this.VERSION_2_0 = '2.0'
        $this.VERSION_3_0 = '3.0'
        $this.VERSION_3_1 = '3.1'
        $this.VERSION_3_2 = '3.2'
        $this.VERSION_HIGHER_THAN_EXISTS = '999.999'
        $this.VERSION_UNK = 'Unk'
        $this.GL_EXT_GPU_SHADER_100 = 'GL_ARB_shading_language_100'
        $this.GL_EXT_GPU_SHADER4 = 'GL_EXT_gpu_shader4'
        $this.glVersion = $this.glVersionString
        $this.glInstanceVersion = $this.VERSION_UNK
    }
    static [object] getInstance_0() {
        return [OpenGLCapabilities]::instance
        return $null
    }
    [object] jinit_OpenGLCapabilities_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLCapabilities()
        return $this
    }
    [object] isInitialized_0() {
        return $this.initialized
        return $null
    }
    [void] requireInitialization_0() {
    }
    [void] initCapabilities_1($gl) {
        $METHOD_NAME = 'initGLCapabilities'
        try {
            $features = [Features]::getInstance_0()
            $openGLFeatureFactory = [OpenGLFeatureFactory]::getInstance_0()
            $openGLImageSpecificFactory = [OpenGLImageSpecificFactory]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $this.glVersionString = $gl.glGetString_1([GL10]::GL_VERSION)
            $GL_SHADING_LANGUAGE_VERSION = 0x8b8c
            $this.glShaderVersionString = $gl.glGetString_1($GL_SHADING_LANGUAGE_VERSION)
            if (([JR]::isNull($this.glShaderVersionString))) {
                $this.glShaderVersionString = $this.stringUtil.EMPTY_STRING
            }
            try {
                if (((-not [JR]::isNull($this.glShaderVersionString)) -and ($this.glShaderVersionString.indexOf_1(46) -ge 0))) {
                    $startIndex = $this.glShaderVersionString.lastIndexOf_1(32)
                    if (($startIndex -ge 0)) {
                        $this.glShaderVersionString = $this.glShaderVersionString.substring_1([JR]::i32($startIndex + 1))
                    }
                    $this.shaderVersion = [JInteger]::parseInt_1($this.glShaderVersionString.replace_2([CommonSeps]::getInstance_0().PERIOD, [StringUtil]::getInstance_0().EMPTY_STRING))
                }
            } catch {
                $jcaughtN74499 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN74499, [Exception])) {
                    $e = $jcaughtN74499
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $METHOD_NAME, $e)
                } else {
                    throw $jcaughtN74499
                }
            }
            $this.glRenderer = $gl.glGetString_1([GL10]::GL_RENDERER)
            $this.glVendor = $gl.glGetString_1([GL10]::GL_VENDOR)
            $this.glExtensions = $gl.glGetString_1([GL10]::GL_EXTENSIONS)
            if (($this.glExtensions.indexOf_1($this.GL_EXT_GPU_SHADER_100) -ge 0)) {
                $this.glExtensionGPUShader100 = $true
            } else {
                $this.glExtensionGPUShader100 = $false
            }
            if (($this.glExtensions.indexOf_1($this.GL_EXT_GPU_SHADER4) -ge 0)) {
                $this.glExtensionGPUShader4 = $true
            } else {
                $this.glExtensionGPUShader4 = $false
            }
            if (([JR]::isNull($this.glRenderer))) {
                $this.glRenderer = $this.stringUtil.EMPTY_STRING
            }
            if (($this.glRenderer.toLowerCase_0().indexOf_1('pixelflinger') -ge 0)) {
                $this.acceleratedString = ('Probably Not for ' + $this.glRenderer)
                $this.possiblyAccelerated = $false
            } else {
                $this.acceleratedString = ('Probably for ' + $this.glRenderer)
                $this.possiblyAccelerated = $true
            }
            $this.glExtensionDrawTexture = $false
            if (([JR]::isNull($this.glVersionString))) {
                $this.glVersionString = $this.stringUtil.EMPTY_STRING
                $this.glVersion = $this.VERSION_UNK
            } elseif (($this.glVersionString.indexOf_1(' 1.0') -ge 0)) {
                $this.glVersion = $this.VERSION_1_0
            } elseif (($this.glVersionString.indexOf_1(' 1.1') -ge 0)) {
                $this.glVersion = $this.VERSION_1_1
            } else {
                $this.glVersion = $this.VERSION_UNK
            }
            if ([JR]::instanceOf($gl, [GL11])) {
                $this.glInstanceVersion = $this.VERSION_1_1
            } elseif ([JR]::instanceOf($gl, [GL10])) {
                $this.glInstanceVersion = $this.VERSION_1_0
            }
            if (([JR]::isNull($this.glVendor))) {
                $this.glVendor = $this.stringUtil.EMPTY_STRING
            }
            if (([JR]::isNull($this.glExtensions))) {
                $this.glExtensions = $this.stringUtil.EMPTY_STRING
            }
            if ($this.possiblyAccelerated) {
                [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1('VBO:?').appendboolean_1((([JR]::eq($this.glInstanceVersion, $this.VERSION_1_1)))).append_1('||').appendboolean_1($this.isExtension_1($openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)).toString_0(), $this, $METHOD_NAME)
                if (((([JR]::eq($this.glInstanceVersion, $this.VERSION_1_1)) -or $this.isExtension_1($openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)))) {
                    if ([AndroidUtil]::isAndroid_0()) {
                        [PreLogUtil]::put_3('VBO implementation was detected, but disabled by default for Android', $this, $METHOD_NAME)
                    } else {
                        [PreLogUtil]::put_3('VBO implementation was detected, but disabled for now', $this, $METHOD_NAME)
                    }
                }
            }
            $stringUtil_l = [StringUtil]::getInstance_0()
            if ($features.isDefault_1($openGLFeatureFactory.OPENGL_AUTO_SELECT)) {
                if ($this.vertexBufferObjectSupport) {
                    $openGLImageSpecificFactory.setImageFactory_1([OpenGLESGL11VBOImageFactory]::new().jinit_OpenGLESGL11VBOImageFactory_0())
                } else {
                    $stringBuffer.append_1('OpenGL is on but ')
                    $stringBuffer.append_1($stringUtil_l.toString_1($openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
                    $stringBuffer.append_1(' was not available')
                    [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
                    $openGLImageSpecificFactory.setImageFactory_1([OpenGLESGL10ImageFactory]::new().jinit_OpenGLESGL10ImageFactory_0())
                }
            } else {
                $stringBuffer.append_1($stringUtil_l.toString_1($openGLFeatureFactory.OPENGL_AUTO_SELECT))
                $stringBuffer.append_1(' is not on')
                [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, $METHOD_NAME)
                $openGLImageSpecificFactory.setImageFactory_1([OpenGLESGL10ImageFactory]::new().jinit_OpenGLESGL10ImageFactory_0())
            }
            $maxTextureSizeArray = [int[]]::new(1)
            $gl.glGetIntegerv_3([GL10]::GL_MAX_TEXTURE_SIZE, $maxTextureSizeArray, 0)
            $this.maxTextureSize = $maxTextureSizeArray[0]
            $this.initialized = $true
        } catch {
            $jcaughtN74086 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74086, [Exception])) {
                $e = $jcaughtN74086
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $METHOD_NAME, $e)
            } else {
                throw $jcaughtN74086
            }
        }
    }
    [object] isExtension_1($gameFeature) {
        $index = $this.glExtensions.indexOf_1($gameFeature.getName_0())
        if (($index -ge 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] isGlExtensionDrawTexture_0() {
        $this.requireInitialization_0()
        return $this.glExtensionDrawTexture
        return $null
    }
    [object] isGlExtensionGPUShader100_0() {
        return $this.glExtensionGPUShader100
        return $null
    }
    [object] isGlExtensionGPUShader4_0() {
        $this.requireInitialization_0()
        return $this.glExtensionGPUShader4
        return $null
    }
    [object] getGlVersion_0() {
        $this.requireInitialization_0()
        return $this.glVersion
        return $null
    }
    [object] getGlVersionString_0() {
        $this.requireInitialization_0()
        return $this.glVersionString
        return $null
    }
    [object] getGlShaderVersion_0() {
        $this.requireInitialization_0()
        return $this.glShaderVersionString
        return $null
    }
    [object] isGlThreedDrawTexture_0() {
        $this.requireInitialization_0()
        return $this.glThreedDrawTexture
        return $null
    }
    [object] getGlRenderer_0() {
        $this.requireInitialization_0()
        return $this.glRenderer
        return $null
    }
    [object] isVertexBufferObjectSupport_0() {
        $this.requireInitialization_0()
        return $this.vertexBufferObjectSupport
        return $null
    }
    [object] isTextureSizeValid_1($widthAndHeight) {
        $this.requireInitialization_0()
        if (($this.maxTextureSize -ge $widthAndHeight)) {
            return $true
        }
        return $false
        return $null
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('GL_VERSION: ')
        $stringBuffer.append_1($this.glVersionString)
        $stringBuffer.append_1(' GL_SHADING_LANGUAGE_VERSION: ')
        $stringBuffer.append_1($this.glShaderVersionString)
        $stringBuffer.append_1(' GL_RENDERER: ')
        $stringBuffer.append_1($this.glRenderer)
        $stringBuffer.append_1(' GL_VENDOR: ')
        $stringBuffer.append_1($this.glVendor)
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1(' Is Accelerated: ')
        $stringBuffer.append_1($this.acceleratedString)
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1(' VBO Support: ')
        $stringBuffer.appendboolean_1($this.isVertexBufferObjectSupport_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1(' Max Texture Size: ')
        $stringBuffer.appendint_1($this.maxTextureSize)
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1(' GL_EXTENSIONS: ')
        try {
            $tokenizer = [Tokenizer]::new().jinit_Tokenizer_1($commonSeps.SPACE)
            $list = $tokenizer.getTokensFromString_2($this.glExtensions, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
            $size = $list.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $stringBuffer.append_1($commonSeps.NEW_LINE)
                $stringBuffer.append_1($this.stringUtil.toString_1($list.objectArray[$index]))
            }
        } catch {
            $jcaughtN78963 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78963, [Exception])) {
                $e = $jcaughtN78963
            $commonStrings = [CommonStrings]::getInstance_0()
            [PreLogUtil]::putOE_4($commonStrings.EXCEPTION, $this, $commonStrings.TOSTRING, $e)
            } else {
                throw $jcaughtN78963
            }
        }
        return $stringBuffer.toString_0()
        return $null
    }
}


