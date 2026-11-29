# Generated Code Do Not Modify
# package org.allbinary.game.layer.item

class LayerInterfaceFactoryImageItem : ABCustomImageItem {
    [object] $animationArray = $null
    [object] $layerInterfaceFactoryInterface = $null

    [void] initFields_LayerInterfaceFactoryImageItem() {
    }
    [object] jinit_LayerInterfaceFactoryImageItem_7($label, $img, $layout_l, $altText, $basicColor, $animationArray_l, $layerInterfaceFactoryInterface_l) {
        $this.jinit_ABCustomImageItem_6($label, $img, $layout_l, $altText, $basicColor, 0)
        $this.initFields_LayerInterfaceFactoryImageItem()
        $this.animationArray = $animationArray_l
        $this.layerInterfaceFactoryInterface = $layerInterfaceFactoryInterface_l
        return $this
    }
    [object] getLayerInterfaceFactoryInterface_0() {
        return $this.layerInterfaceFactoryInterface
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        ([ABCustomImageItem]$this).paintXY_3($graphics, $x, $y)
        $index_l = $this.animationArray.Length
        for (; ((--$index_l) -ge 0); ) {
            $this.animationArray[$index_l].paintXY_3($graphics, $x, $y)
        }
    }
}


