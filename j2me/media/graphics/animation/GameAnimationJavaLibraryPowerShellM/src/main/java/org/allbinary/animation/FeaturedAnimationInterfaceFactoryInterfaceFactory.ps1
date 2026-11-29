# Generated Code Do Not Modify
# package org.allbinary.animation

class FeaturedAnimationInterfaceFactoryInterfaceFactory : FeaturedResourceFactory {
    static [object] $INSTANCE = $null

    static FeaturedAnimationInterfaceFactoryInterfaceFactory() {
        [FeaturedAnimationInterfaceFactoryInterfaceFactory]::INSTANCE = [FeaturedAnimationInterfaceFactoryInterfaceFactory]::new().jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0()
    }

    [void] initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory() {
    }
    [object] jinit_FeaturedAnimationInterfaceFactoryInterfaceFactory_0() {
        $this.jinit_FeaturedResourceFactory_0()
        $this.initFields_FeaturedAnimationInterfaceFactoryInterfaceFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [FeaturedAnimationInterfaceFactoryInterfaceFactory]::INSTANCE
        return $null
    }
    [object] getRectangle_1($resource) {
        return $this.getRectangleXY_3($resource, 0, 0)
        return $null
    }
    [object] getRectangleXY_3($resource, $x, $y) {
        $pointFactory = [PointFactory]::getInstance_0()
        $list_l = $this.getList_0()
        $scale = [GameConfigurationCentral]::getInstance_0().SCALE.getValue_0().intValue_0()
        $size = $this.getList_0().size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $featureInterface = $list_l.objectArray[$index]
            if ($featureInterface.isFeature_0()) {
                $rectangle = $featureInterface.getRectangle_1($resource)
                if ((-not [JR]::eq($rectangle, [RectangleFactory]::SINGLETON))) {
                    return [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2($x, $y), (([int]([JR]::imul($rectangle.getWidth_0(), $scale)) -shr 1)), (([int]([JR]::imul($rectangle.getHeight_0(), $scale)) -shr 1)))
                }
            }
        }
        throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('No rectangle available for current feature selection or Resource: ').append_1($resource).toString_0()))
        return $null
    }
    [object] getProcedural_1($resource) {
        return $this.getBasicAnimationInterfaceFactoryInstance_1($resource)
        return $null
    }
    [object] get_1($resource) {
        return $this.getBasicAnimationInterfaceFactoryInstance_1($resource)
        return $null
    }
    [object] getBasicAnimationInterfaceFactoryInstance_1($resource) {
        $list_l = $this.getList_0()
        $resourceTypeAvailableList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $size = $this.getList_0().size_0()
        $featureInterface = $null
        $animationInterfaceFactoryInterface = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $featureInterface = $list_l.objectArray[$index]
            if ($featureInterface.isFeature_0()) {
                $resourceTypeAvailableList.add_1($featureInterface)
                $animationInterfaceFactoryInterface = $featureInterface.getBasicAnimationInterfaceFactoryInstance_1($resource)
                if ((-not [JR]::eq($animationInterfaceFactoryInterface, [NullAnimationFactory]::NULL_NOT_FOR_USE_ANIMATION_FACTORY))) {
                    return $animationInterfaceFactoryInterface
                }
            }
        }
        if (($resourceTypeAvailableList.size_0() -gt 0)) {
            $NO_ANIMATION_AVAILABLE_FROM = 'No animation available from: '
            $FOR_FACTORIES = ' factories: '
            $FOR_RESOURCE = ' for Resource: '
            $HAS_KEY = ' has: '
            $RESOURCES_LABEL = ' resources '
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($NO_ANIMATION_AVAILABLE_FROM)
            $stringBuffer.appendint_1($resourceTypeAvailableList.size_0())
            $stringBuffer.append_1([CommonSeps]::getInstance_0().FORWARD_SLASH)
            $stringBuffer.appendint_1($size)
            $stringBuffer.append_1($FOR_FACTORIES)
            $size2 = $resourceTypeAvailableList.size_0()
            $index = 0
            for (; ($index -lt $size2); $index++) {
                $stringBuffer.append_1($resourceTypeAvailableList.get_1($index).toString_0())
                $stringBuffer.append_1([CommonSeps]::getInstance_0().COMMA_SEP)
            }
            $stringBuffer.append_1($FOR_RESOURCE)
            $stringBuffer.append_1($resource)
            $index = 0
            for (; ($index -lt $size); $index++) {
                $stringBuffer.append_1([CommonSeps]::getInstance_0().NEW_LINE)
                $featureInterface = $list_l.objectArray[$index]
                if ($featureInterface.isFeature_0()) {
                    $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($featureInterface))
                    $stringBuffer.append_1($HAS_KEY)
                    $stringBuffer.appendint_1($featureInterface.getHashtable_0().size_0())
                    $stringBuffer.append_1($RESOURCES_LABEL)
                }
            }
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.toString_0()))
        } else {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $featureInterface = $list_l.objectArray[$index]
                $stringBuffer.append_1($featureInterface.toString_0())
                $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
            }
            $result = $stringBuffer.toString_0()
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringBuffer.append_1('No feature resource type available for Resource: ').append_1($resource).append_1(' Resource Factories Available: ').append_1($result).toString_0()))
        }
        return $null
    }
}


