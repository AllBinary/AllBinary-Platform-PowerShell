# Generated Code Do Not Modify
# package org.allbinary.game.paint

class BasicGameDemoPaintable : StatePaintable {
    [object] $mainDemoStatePaintable = $null
    [object] $ownershipPaintable = $null
    [object] $helpPaintableInterface = $null
    [object] $currentStatePaintable = $null

    [void] initFields_BasicGameDemoPaintable() {
        $this.currentStatePaintable = [NullPaintable]::getInstance_0()
    }
    [object] jinit_BasicGameDemoPaintable_3($mainDemoStatePaintable_l, $ownershipPaintable_l, $helpPaintableInterface_l) {
        $this.jinit_StatePaintable_0()
        $this.initFields_BasicGameDemoPaintable()
        $this.mainDemoStatePaintable = $mainDemoStatePaintable_l
        $this.setCurrentStatePaintable_1([NullPaintable]::getInstance_0())
        $this.ownershipPaintable = $ownershipPaintable_l
        $this.helpPaintableInterface = $helpPaintableInterface_l
        return $this
    }
    [void] setState_1($state) {
        if (($state -eq 0)) {
            $this.setCurrentStatePaintable_1($this.getMainDemoStatePaintable_0())
        } elseif (($state -eq 1)) {
            $this.setCurrentStatePaintable_1($this.helpPaintableInterface)
        } else {
            $this.setCurrentStatePaintable_1($this.ownershipPaintable)
        }
    }
    [void] paint_1($graphics) {
        $this.getCurrentStatePaintable_0().paint_1($graphics)
    }
    [object] getHelpPaintableInterface_0() {
        return $this.helpPaintableInterface
        return $null
    }
    [void] setCurrentStatePaintable_1($currentStatePaintable_l) {
        $this.currentStatePaintable = $currentStatePaintable_l
    }
    [object] getCurrentStatePaintable_0() {
        return $this.currentStatePaintable
        return $null
    }
    [object] getMainDemoStatePaintable_0() {
        return $this.mainDemoStatePaintable
        return $null
    }
}


