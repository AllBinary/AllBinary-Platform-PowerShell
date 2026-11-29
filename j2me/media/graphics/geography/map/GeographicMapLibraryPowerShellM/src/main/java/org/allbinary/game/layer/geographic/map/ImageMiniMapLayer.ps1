# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map

class ImageMiniMapLayer : MiniMapLayer {
    [object] $image = $null
    [object] $anchor = 0

    [void] initFields_ImageMiniMapLayer() {
        $this.image = [NullImage]::NULL_IMAGE
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_ImageMiniMapLayer_2($geographicMapInterface, $viewPosition_l) {
        $this.jinit_MiniMapLayer_2($geographicMapInterface, $viewPosition_l)
        $this.initFields_ImageMiniMapLayer()
        return $this
    }
    [void] init_0() {
        $aWidth = $this.allBinaryTiledLayer.getWidth_0()
        $aHeight = $this.allBinaryTiledLayer.getHeight_0()
        $this.image = [PaintableToImageUtil]::getImage_3($this.allBinaryTiledLayer, $aWidth, $aHeight)
    }
    [void] paint_1($graphics) {
        $graphics.drawImage_4($this.image, $this.x, $this.y, $this.anchor)
        $this.paintDots_1($graphics)
    }
}


