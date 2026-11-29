# Generated Code Do Not Modify
# package org.allbinary.game.input

class AndroidAPI1KeyFactory : AndroidKeyFactory {
    static [object] $instance = $null

    static AndroidAPI1KeyFactory() {
        [AndroidAPI1KeyFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_AndroidAPI1KeyFactory() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([AndroidAPI1KeyFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [AndroidAPI1KeyFactory]::instance = [AndroidAPI1KeyFactory]::new().jinit_AndroidAPI1KeyFactory_0()
        }
        return [AndroidAPI1KeyFactory]::instance
        return $null
    }
    [object] jinit_AndroidAPI1KeyFactory_0() {
        $this.jinit_AndroidKeyFactory_0()
        $this.initFields_AndroidAPI1KeyFactory()
        return $this
    }
}


