# Generated Code Do Not Modify
# package org.allbinary.bounds

class TopULayerBounds : LayerBounds {

    [void] initFields_TopULayerBounds() {
    }
    [object] jinit_TopULayerBounds_1($rectangle_l) {
        $this.jinit_LayerBounds_1($rectangle_l)
        $this.initFields_TopULayerBounds()
        return $this
    }
    [void] visit_1($boundsVisitorInterface) {
        if (($boundsVisitorInterface.getX_0() -gt $this.rectangle.getMaxX_0())) {
            $boundsVisitorInterface.maxX_0()
        }
        if (($boundsVisitorInterface.getX_0() -lt $this.rectangle.getPoint_0().getX_0())) {
            $boundsVisitorInterface.minX_0()
        }
        if (($boundsVisitorInterface.getY_0() -lt $this.rectangle.getPoint_0().getY_0())) {
            $boundsVisitorInterface.minY_0()
        }
    }
}


