# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory : BaseResourceAnimationInterfaceFactoryInterfaceFactory {

    [void] initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory() {
    }
    static [object] createFactory_0() {
        return [TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory]::new().jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1('TouchButton Animations')
        return $null
    }
    [object] jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1($name_l) {
        $this.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4($name_l, [StdUtil]::getInstance_0().createHashtable_0(), [StdUtil]::getInstance_0().createHashtable_0(), [StdUtil]::getInstance_0().createHashtable_0())
        $this.initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory()
        return $this
    }
    [void] init_1($level) {
        $this.initImageCache_2([ImageCacheFactory]::getInstance_0(), $level)
    }
    [void] initImageCache_2($imageCache, $level) {
        if ($this.isInitialized_0()) {
            return
        }
        $portion = 140
        $loadingString = [StringMaker]::new().jinit_StringMaker_0().append_1($this.toString_0()).append_1(' Loading: ').toString_0()
        $index = 0
        $progressCanvas = [ProgressCanvasFactory]::getInstance_0()
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $touchButtonBlankResource = [TouchButtonBlankResource]::getInstance_0()
        $touchButtonGenericActionResource = [TouchButtonGenericActionResource]::getInstance_0()
        $touchButtonStartResource = [TouchButtonStartResource]::getInstance_0()
        $touchButtonUpResource = [TouchButtonUpResource]::getInstance_0()
        $touchButtonDownResource = [TouchButtonDownResource]::getInstance_0()
        $touchButtonTurnLeftResource = [TouchButtonTurnLeftResource]::getInstance_0()
        $touchButtonTurnRightResource = [TouchButtonTurnRightResource]::getInstance_0()
        $touchButtonStrafeLeftResource = [TouchButtonStrafeLeftResource]::getInstance_0()
        $touchButtonStrafeRightResource = [TouchButtonStrafeRightResource]::getInstance_0()
        $touchButtonBlankResourceImage = $imageCache.getWithKey_1($touchButtonBlankResource.RESOURCE)
        $touchButtonGenericActionResourceImage = $imageCache.getWithKey_1($touchButtonGenericActionResource.RESOURCE)
        $touchButtonStartResourceImage = $imageCache.getWithKey_1($touchButtonStartResource.RESOURCE)
        $touchButtonUpResourceImage = $imageCache.getWithKey_1($touchButtonUpResource.RESOURCE)
        $touchButtonDownResourceImage = $imageCache.getWithKey_1($touchButtonDownResource.RESOURCE)
        $touchButtonTurnLeftResourceImage = $imageCache.getWithKey_1($touchButtonTurnLeftResource.RESOURCE)
        $touchButtonTurnRightResourceImage = $imageCache.getWithKey_1($touchButtonTurnRightResource.RESOURCE)
        $touchButtonStrafeLeftResourceImage = $imageCache.getWithKey_1($touchButtonStrafeLeftResource.RESOURCE)
        $touchButtonStrafeRightResourceImage = $imageCache.getWithKey_1($touchButtonStrafeRightResource.RESOURCE)
        $nullAnimationFactory = [NullAnimationFactory]::getFactoryInstance_0()
        if ([OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            $imageCache.getWithKey_1([TouchButtonStartResource]::getInstance_0().HINT)
        }
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil = [ImageCompleteUtil]::getInstance_0()
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonBlankResourceImage, $touchButtonBlankResource.RESOURCE)
        $this.add_2($touchButtonBlankResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonBlankResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonBlankResource.HINT, $nullAnimationFactory)
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonGenericActionResourceImage, $touchButtonGenericActionResource.RESOURCE)
        $this.add_2($touchButtonGenericActionResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonGenericActionResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonGenericActionResource.HINT, $nullAnimationFactory)
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonStartResourceImage, $touchButtonStartResource.RESOURCE)
        $this.add_2($touchButtonStartResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonStartResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonUpResourceImage, $touchButtonUpResource.RESOURCE)
        $this.add_2($touchButtonUpResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonUpResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonUpResource.HINT, $nullAnimationFactory)
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonDownResourceImage, $touchButtonDownResource.RESOURCE)
        $this.add_2($touchButtonDownResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonDownResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonDownResource.HINT, $nullAnimationFactory)
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonTurnLeftResourceImage, $touchButtonTurnLeftResource.RESOURCE)
        $this.add_2($touchButtonTurnLeftResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonTurnLeftResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonTurnLeftResource.HINT, $nullAnimationFactory)
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonTurnRightResourceImage, $touchButtonTurnRightResource.RESOURCE)
        $this.add_2($touchButtonTurnRightResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonTurnRightResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonTurnRightResource.HINT, $nullAnimationFactory)
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonStrafeLeftResourceImage, $touchButtonStrafeLeftResource.RESOURCE)
        $this.add_2($touchButtonStrafeLeftResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonStrafeLeftResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonStrafeLeftResource.HINT, $nullAnimationFactory)
        $progressCanvas.addPortion_3($portion, $loadingString, ($index++))
        $imageCompleteUtil.waitForImage_2($touchButtonStrafeRightResourceImage, $touchButtonStrafeRightResource.RESOURCE)
        $this.add_2($touchButtonStrafeRightResource.RESOURCE, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonStrafeRightResourceImage, [AnimationBehaviorFactory]::getInstance_0()))
        $this.add_2($touchButtonStrafeRightResource.HINT, $nullAnimationFactory)
        if ([OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            $touchButtonStartHintResource = $imageCache.getWithKey_1([TouchButtonStartResource]::getInstance_0().HINT)
            $this.add_2($touchButtonStartResource.HINT, [OneRowSpriteIndexedAnimationFactory]::createFactory_2($touchButtonStartHintResource, [AnimationBehaviorFactory]::getInstance_0()))
        } else {
            $this.add_2($touchButtonStartResource.HINT, $nullAnimationFactory)
        }
        ([BaseResourceAnimationInterfaceFactoryInterfaceFactory]$this).init_1($level)
    }
    [object] isLoadingLevel_1($level) {
        $resourceLoadingLevelFactory = [ResourceLoadingLevelFactory]::getInstance_0()
        if (($level -eq $resourceLoadingLevelFactory.LOAD_TOUCH.getLevel_0())) {
            return $true
        } else {
            return ([BaseResourceAnimationInterfaceFactoryInterfaceFactory]$this).isLoadingLevel_1($level)
        }
        return $null
    }
    [object] isFeature_0() {
        if ((-not [Features]::getInstance_0().isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
}


