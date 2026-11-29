# Generated Code Do Not Modify
# package org.allbinary.game.layer

class SpriteFactory : JObject {
    static [string] $jinterfaces = ' SpriteFactoryInterface '
    [object] $logUtil = $null
    static [object] $instance = $null

    static SpriteFactory() {
        [SpriteFactory]::instance = [SpriteFactory]::new().jinit_SpriteFactory_0()
    }

    [void] initFields_SpriteFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_SpriteFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SpriteFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [SpriteFactory]::instance
        return $null
    }
    [object] createSprite_3($image, $frameWidth, $frameHeight) {
        return [Sprite]::new().jinit_Sprite_5($image, $frameWidth, $frameHeight, [JR]::idiv($image.getWidth_0(), $frameWidth), [JR]::idiv($image.getHeight_0(), $frameHeight))
        return $null
    }
}


