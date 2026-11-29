# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital

class HudCapital : Capital {
    [object] $capitalGraphic = $null

    [void] initFields_HudCapital() {
    }
    [object] jinit_HudCapital_1($moneyGraphic) {
        $this.jinit_Capital_0()
        $this.initFields_HudCapital()
        $this.capitalGraphic = $moneyGraphic
        return $this
    }
    [void] removeMoney_1($points) {
        ([Capital]$this).removeMoney_1($points)
        $this.capitalGraphic.reduce_1($points)
    }
    [object] getTotalMoney_0() {
        return $this.capitalGraphic.get_0()
        return $null
    }
    [void] addMoney_1($points) {
        ([Capital]$this).addMoney_1($points)
        $this.capitalGraphic.add_1($points)
    }
}


