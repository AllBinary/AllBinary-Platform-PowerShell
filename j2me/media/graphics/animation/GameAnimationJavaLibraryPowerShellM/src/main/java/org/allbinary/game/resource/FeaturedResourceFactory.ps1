# Generated Code Do Not Modify
# package org.allbinary.game.resource

class FeaturedResourceFactory : JObject {
    [object] $logUtil = $null
    [object] $list = $null
    [object] $commonStrings = $null
    [object] $ANIMATION_FEATURES = $null
    [object] $IMAGE_LABEL = $null
    [object] $IMAGE_GRAPHICS_ARRAY = $null
    [object] $IMAGE_GRAPHICS_ROTATION = $null
    [object] $SPRITE_QUARTER = $null
    [object] $SPRITE_FULL = $null
    [object] $IS_LOADING_LEVEL_LABEL = $null
    [object] $IS_FEATURE = $null
    [object] $GAME_FEATURE_CONTROLLED = $null

    [void] initFields_FeaturedResourceFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.ANIMATION_FEATURES = 'Animation Features: Vector: '
        $this.IMAGE_LABEL = ' Image: '
        $this.IMAGE_GRAPHICS_ARRAY = 'Image Array: '
        $this.IMAGE_GRAPHICS_ROTATION = 'Image Rotate: '
        $this.SPRITE_QUARTER = ' Sprite Quarter: '
        $this.SPRITE_FULL = ' Sprite Full: '
        $this.IS_LOADING_LEVEL_LABEL = ' isLoadingLevel '
        $this.IS_FEATURE = ' isFeature: '
        $this.GAME_FEATURE_CONTROLLED = 'GameFeatureControlledInterface: '
    }
    [object] jinit_FeaturedResourceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_FeaturedResourceFactory()
        return $this
    }
    [void] init_1($level) {
        $size = $this.list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $featureInterface = $this.list.objectArray[$index]
            $isLoadingLevel = $featureInterface.isLoadingLevel_1($level)
            $isFeature = $featureInterface.isFeature_0()
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.GAME_FEATURE_CONTROLLED).append_1($featureInterface.toString_0()).append_1($this.IS_LOADING_LEVEL_LABEL).append_1([ResourceLoadingLevelFactory]::getInstance_0().getLevelString_1($level)).append_1([CommonSeps]::getInstance_0().COLON_SEP).appendboolean_1($isLoadingLevel).append_1($this.IS_FEATURE).appendboolean_1($isFeature).toString_0(), $this, $this.commonStrings.INIT)
            if (($isLoadingLevel -and $isFeature)) {
                $featureInterface.init_1($level)
            }
        }
        $features = [Features]::getInstance_0()
        $graphicsFeatureFactory = [GraphicsFeatureFactory]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($this.ANIMATION_FEATURES)
        $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.VECTOR_GRAPHICS))
        $stringBuffer.append_1($this.IMAGE_LABEL)
        $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.IMAGE_GRAPHICS))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.INIT)
        if ($features.isFeature_1($graphicsFeatureFactory.IMAGE_GRAPHICS)) {
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($this.IMAGE_GRAPHICS_ARRAY)
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
            $stringBuffer.append_1($this.IMAGE_GRAPHICS_ROTATION)
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS))
            $stringBuffer.append_1($this.SPRITE_QUARTER)
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS))
            $stringBuffer.append_1($this.SPRITE_FULL)
            $stringBuffer.appendboolean_1($features.isFeature_1($graphicsFeatureFactory.SPRITE_FULL_GRAPHICS))
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.INIT)
        }
    }
    [void] clear_0() {
        $this.list.clear_0()
    }
    [void] add_1($featureInterface) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).append_1([StringUtil]::getInstance_0().toString_1($featureInterface)).toString_0(), $this, $this.commonStrings.ADD)
        $this.list.add_1($featureInterface)
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
}


