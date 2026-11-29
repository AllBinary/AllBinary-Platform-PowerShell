# Generated Code Do Not Modify
# package org.allbinary.game.layer

class LayerPlacer : JObject {
    [object] $enumerationUtil = $null
    [object] $layerInterfaceVisitor = $null
    [object] $dimension = $null

    [void] initFields_LayerPlacer() {
        $this.enumerationUtil = [EnumerationUtil]::getInstance_0()
    }
    [object] jinit_LayerPlacer_2($layerInterfaceVisitor_l, $dimension_l) {
        $this.jinit_JObject_0()
        $this.initFields_LayerPlacer()
        $this.layerInterfaceVisitor = $layerInterfaceVisitor_l
        $this.dimension = $dimension_l
        return $this
    }
    [void] processList_1($list) {
        $size = $list.size_0()
        $layerPlacementInterface = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $layerPlacementInterface = $list.objectArray[$index]
            $this.process_1($layerPlacementInterface)
        }
    }
    [void] process_1($layerPlacementInterface) {
        $relativePoint = $this.getPoint_1($layerPlacementInterface)
        $layerInterfaceFactory = [LayerInterfaceFactory]::getInstance_0()
        $hashtable = $layerPlacementInterface.getInstance_0()
        $enumeration = $hashtable.keys_0()
        $point = $null
        $layerHashtable = $null
        $x = 0
        $y = 0
        $z = 0
        $layerInterface = $null
        while ($this.enumerationUtil.hasMoreElements_1($enumeration)) {
            $point = $this.enumerationUtil.nextElement_1($enumeration)
            $layerHashtable = $hashtable.get_1($point)
            $x = [JR]::i32($point.getX_0() + $relativePoint.getX_0())
            $y = [JR]::i32($point.getY_0() + $relativePoint.getY_0())
            $z = [JR]::i32($point.getZ_0() + $relativePoint.getZ_0())
            $layerInterface = $layerInterfaceFactory.getNexInstance_4($layerHashtable, $x, $y, $z)
            $this.layerInterfaceVisitor.visit_1($layerInterface)
        }
    }
    [object] getPoint_1($layerPlacementInterface) {
        $pointFactory = [PointFactory]::getInstance_0()
        $layerPlacementType = $layerPlacementInterface.getLayerType_0()
        if (([JR]::eq($layerPlacementType, [LayerPlacementTypeFactory]::getInstance_0().MAP))) {
            $width = $layerPlacementInterface.getWidth_0()
            $height = $layerPlacementInterface.getHeight_0()
            $x = ([JR]::idiv(([JR]::i32($this.dimension.getX_0() - $width)), 2))
            $y = ([JR]::idiv(([JR]::i32($this.dimension.getY_0() - $height)), 2))
            return $pointFactory.createXY_2($x, $y)
        } elseif (([JR]::eq($layerPlacementType, [LayerPlacementTypeFactory]::getInstance_0().UP))) {
            $width = $layerPlacementInterface.getWidth_0()
            $height = $layerPlacementInterface.getHeight_0()
            $x = ([JR]::idiv(([JR]::i32($this.dimension.getX_0() - $width)), 2))
            $y = [JR]::i32(-$height)
            return $pointFactory.createXY_2($x, $y)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('PlacementType Not Recognized'))
        }
        return $null
    }
}


