# Generated Code Do Not Modify
# package org.allbinary.game.health

class HealthBarAnimation : Animation {
    [object] $basicColorFactory = $null
    [object] $x2 = 0
    [object] $thickness = 0
    [object] $location = 0
    [object] $allbinaryLayer = $null

    [void] initFields_HealthBarAnimation() {
        $this.basicColorFactory = [BasicColorFactory]::getInstance_0()
    }
    [object] jinit_HealthBarAnimation_2($layerInterface, $location_l) {
        $this.jinit_Animation_0()
        $this.initFields_HealthBarAnimation()
        $this.allbinaryLayer = $layerInterface
        $this.location = $location_l
        $basicHudFactory = [BasicHudFactory]::getInstance_0()
        if ((($this.location -ne $basicHudFactory.TOPLEFT) -and ($this.location -ne $basicHudFactory.BOTTOMLEFT))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Location Not Valid'))
        }
        if (($layerInterface.getWidth_0() -gt 40)) {
            $this.thickness = 3
        } elseif (($layerInterface.getWidth_0() -gt 20)) {
            $this.thickness = 2
        } else {
            $this.thickness = 1
        }
        return $this
    }
    [void] onHealthChange_1($newX2) {
        $this.x2 = $newX2
        $quarter = (([int]$this.allbinaryLayer.getWidth_0() -shr 2))
        if (($this.x2 -gt [JR]::imul($quarter, 3))) {
            $this.basicColor = $this.basicColorFactory.GREEN
            $this.colorP = $this.basicColor.intValue_0()
        } elseif (($this.x2 -gt [JR]::imul($quarter, 2))) {
            $this.basicColor = $this.basicColorFactory.YELLOW
            $this.colorP = $this.basicColor.intValue_0()
        } elseif (($this.x2 -gt $quarter)) {
            $this.basicColor = $this.basicColorFactory.ORANGE
            $this.colorP = $this.basicColor.intValue_0()
        } else {
            $this.basicColor = $this.basicColorFactory.RED
            $this.colorP = $this.basicColor.intValue_0()
        }
    }
    [object] getY_0() {
        $basicHudFactory = [BasicHudFactory]::getInstance_0()
        if (($this.location -eq $basicHudFactory.TOPLEFT)) {
            return ($this.allbinaryLayer.getViewPosition_0().getY_0() - 4)
        } elseif (($this.location -eq $basicHudFactory.BOTTOMLEFT)) {
            return [JR]::i32($this.allbinaryLayer.getViewPosition_0().getY2_0() + 4)
        }
        return [JR]::i32(-1)
        return $null
    }
}


