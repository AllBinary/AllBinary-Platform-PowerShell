# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic

class ImageHealthGraphic : HealthGraphic {
    [object] $image = $null

    [void] initFields_ImageHealthGraphic() {
    }
    [object] jinit_ImageHealthGraphic_4($animationInterface, $healthInterface, $location, $direction) {
        $this.jinit_HealthGraphic_4($animationInterface, $healthInterface, $location, $direction)
        $this.initFields_ImageHealthGraphic()
        $this.image = [object[]]::new($this.healthInterface.getMaxHealth_0())
        $imageCacheFactory = [ImageCacheFactory]::getInstance_0()
        $numOfHealth = 0
        for (; ($numOfHealth -le $this.max); $numOfHealth++) {
            $this.image[$numOfHealth] = $imageCacheFactory.get_3($this, [JR]::i32($numOfHealth + [JR]::imul(1, 10)), 10)
        }
        $numOfHealth = 0
        for (; ($numOfHealth -le $this.max); $numOfHealth++) {
            $index = 0
            for (; ($index -lt $numOfHealth); $index++) {
                $this.animationInterface.paint_3($this.image[$numOfHealth].getGraphics_0(), [JR]::imul($numOfHealth, 10), 0)
            }
        }
        return $this
    }
    [void] paint_1($graphics) {
        $graphics.drawImage_4($this.image[$this.max], $this.x, $this.y, [Anchor]::TOP_LEFT)
    }
}


