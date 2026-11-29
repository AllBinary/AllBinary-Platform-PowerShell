# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources

class GameGraphicsResourceUtil : JObject {
    [object] $logUtil = $null
    [object] $SPRITE = $null
    [object] $QUARTER = $null
    [object] $name = $null
    static [object] $instance = $null

    static GameGraphicsResourceUtil() {
        [GameGraphicsResourceUtil]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameGraphicsResourceUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.SPRITE = '_sprite'
        $this.QUARTER = '_quarter'
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameGraphicsResourceUtil]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameGraphicsResourceUtil]::instance = [GameGraphicsResourceUtil]::new().jinit_GameGraphicsResourceUtil_0()
        }
        return [GameGraphicsResourceUtil]::instance
        return $null
    }
    [object] jinit_GameGraphicsResourceUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameGraphicsResourceUtil()
        try {
            $this.name = $this.getString_0()
        } catch {
            $jcaughtN69071 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69071, [Exception])) {
                $e = $jcaughtN69071
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN69071
            }
        }
        return $this
    }
    [object] getString_0() {
        $graphicsFeatureFactory = [GraphicsFeatureFactory]::getInstance_0()
        $graphicsFeature = $graphicsFeatureFactory.NONE
        $features = [Features]::getInstance_0()
        if ($features.isFeature_1($graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) {
            $graphicsFeature = $graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS
        } elseif ($features.isFeature_1($graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)) {
            $graphicsFeature = $graphicsFeatureFactory.SPRITE_FULL_GRAPHICS
        } elseif ($features.isFeature_1($graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)) {
            $graphicsFeature = $graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS
        } elseif ($features.isFeature_1($graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)) {
            $graphicsFeature = $graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY
        }
        return $this.getStringForFeature_1($graphicsFeature)
        return $null
    }
    [object] getStringForFeature_1($graphicsFeature) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $graphicsFeatureFactory = [GraphicsFeatureFactory]::getInstance_0()
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $features = [Features]::getInstance_0()
        if ($features.isFeature_1($graphicsFeatureFactory.VECTOR_GRAPHICS)) {
        } elseif ($features.isFeature_1($graphicsFeatureFactory.IMAGE_GRAPHICS)) {
            if ((([JR]::eq($graphicsFeature, $graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) -or ([JR]::eq($graphicsFeature, $graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)))) {
            } elseif (([JR]::eq($graphicsFeature, $graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))) {
                $stringBuffer.append_1($this.SPRITE)
            } elseif (([JR]::eq($graphicsFeature, $graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))) {
                $stringBuffer.append_1($this.QUARTER)
                $stringBuffer.append_1($this.SPRITE)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('None/Unknown Sub Image Resource Type Specified'))
            }
        } elseif ([OpenGLFeatureUtil]::getInstance_0().isAnyThreed_0()) {
            $stringBuffer.append_1([CanvasStrings]::getInstance_0().OBJ_MODEL)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('None/Unknown Main Image Resource Type Specified'))
        }
        return $stringBuffer.toString_0()
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
}


