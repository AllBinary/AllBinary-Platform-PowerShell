# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

class UnitItemArrayFactory : JObject {
    static [string] $jinterfaces = ' ItemArraySingletonFactoryInterface '
    [object] $commonSeps = $null
    [object] $basicColor = $null
    [object] $resources = $null
    static [object] $ITEMS = $null

    static UnitItemArrayFactory() {
        [UnitItemArrayFactory]::ITEMS = [CustomItemUtil]::getInstance_0().CUSTOM_ITEM_ARRAY
    }

    [void] initFields_UnitItemArrayFactory() {
        $this.commonSeps = [CommonSeps]::getInstance_0()
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
    }
    [object] jinit_UnitItemArrayFactory_1($resources_l) {
        $this.jinit_JObject_0()
        $this.initFields_UnitItemArrayFactory()
        $this.resources = $resources_l
        return $this
    }
    [object] createFlagItem_2($flagResources, $layerInterfaceFactoryInterface) {
        $name = $flagResources.NAME
        $index = $name.indexOf_1($this.commonSeps.SPACE)
        if (($index -ge 0)) {
            $name = $name.substring_1($index)
        }
        return $this.createNamedFlagItem_3($flagResources, $name, $layerInterfaceFactoryInterface)
        return $null
    }
    [object] createNamedFlagItem_3($flagResources, $name, $layerInterfaceFactoryInterface) {
        $IMAGE_CACHE = [GameFeatureImageCacheFactory]::getInstance_0()
        $image = $IMAGE_CACHE.getWithKey_1($flagResources.RESOURCE_ICON)
        $item = [LayerInterfaceFactoryImageItem]::new().jinit_LayerInterfaceFactoryImageItem_7($name, $image, [LcduiImageItem]::LAYOUT_DEFAULT, $flagResources.NAME, $this.basicColor, [object[]]@(,([RTSLayerTextAnimation]::new().jinit_RTSLayerTextAnimation_2([RTSGameStrings]::getInstance_0().DRAGGABLE, $image))), $layerInterfaceFactoryInterface)
        return $item
        return $null
    }
    [object] getItems_0() {
        return [UnitItemArrayFactory]::ITEMS
        return $null
    }
    [object] getResources_0() {
        return $this.resources
        return $null
    }
    [object] indexOf_1($basicGameResources) {
        $index = [JR]::i32($this.resources.Length - 1)
        for (; ($index -ge 0); $index--) {
            if (([JR]::eq($this.resources[$index], $basicGameResources))) {
                return $index
            }
        }
        return [JR]::i32(-1)
        return $null
    }
}


