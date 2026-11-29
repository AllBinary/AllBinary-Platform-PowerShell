# Generated Code Do Not Modify
# package org.allbinary.game.health

class HealthBarThreedAnimation : HealthBarAnimation {
    [object] $rectangle = $null
    [object] $basicColorFactory = $null
    [object] $object3dProcessor = $null

    [void] initFields_HealthBarThreedAnimation() {
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
        $this.object3dProcessor = [Object3dProcessorUtil]::getInstance_0().getInstanceObject3dProcessor_0()
    }
    [object] jinit_HealthBarThreedAnimation_2($layerInterface, $location_l) {
        $this.jinit_HealthBarAnimation_2($layerInterface, $location_l)
        $this.initFields_HealthBarThreedAnimation()
        $this.basicColor = $this.basicColorFactory.GREEN
        $this.colorP = $this.basicColor.intValue_0()
        $this.rectangle = [Rectangle]::new().jinit_Rectangle_5(0, 0, 1, 1, $this.basicColor)
        $this.rectangle.setDoubleSidedEnabled_1($true)
        $this.rectangle.setNormalsEnabled_1($false)
        $this.rectangle.setTexturesEnabled_1($false)
        return $this
    }
    [void] updateColor_0() {
        $colorBufferList = $this.rectangle.getVertices_0().getColor4BufferList_0()
        $size = $colorBufferList.size_0()
        $index = $size
        for (; ((--$index) -ge 0); ) {
            $colorBufferList.set_2($index, $this.basicColor)
        }
    }
    [void] updateSize_0() {
        $number3dBufferList = $this.rectangle.getVertices_0().getPointsOnFacesNumber3dBufferList_0()
        $width = $this.x2
        $height = ($this.thickness * 2)
        $segsH = 1
        $segsW = 1
        $row = 0
        $col = 0
        $w = [JR]::f32([JR]::idiv($width, $segsW))
        $h = [JR]::f32([JR]::idiv($height, $segsH))
        $width5 = [JR]::f32([JR]::f32($width) / [JR]::f32(2.0))
        $height5 = [JR]::f32([JR]::f32($height) / [JR]::f32(2.0))
        $index = 0
        $row = 0
        for (; ($row -le $segsH); $row++) {
            $col = 0
            for (; ($col -le $segsW); $col++) {
                $number3dBufferList.set_4(($index++), [JR]::f32([JR]::f32([JR]::f32($col) * $w) - $width5), [JR]::f32([JR]::f32([JR]::f32($row) * $h) - $height5), [JR]::f32(0.0))
            }
        }
    }
    [void] onHealthChange_1($newX2) {
        ([HealthBarAnimation]$this).onHealthChange_1($newX2)
        $this.updateColor_0()
        $this.updateSize_0()
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
        $openGLESGraphics = $graphics
        $gl = $openGLESGraphics.getGl10_0()
        $viewPosition = $this.allbinaryLayer.getViewPosition_0()
        $positionNumber3d = $this.rectangle.getPosition_0()
        $positionNumber3d.x = (-([JR]::f32($viewPosition.getX_0())))
        $positionNumber3d.z = (-([JR]::f32($viewPosition.getY_0())))
        $positionNumber3d.y = [JR]::f32([JR]::i32($viewPosition.getZ_0() + $this.allbinaryLayer.getHeight_0()))
        $this.object3dProcessor.drawObject_2($gl, $this.rectangle)
    }
}


