# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AlphaProcessor : AlphaBaseProcessor {
    static [object] $instanceC = $null

    static AlphaProcessor() {
        [AlphaProcessor]::instanceC = [AlphaProcessor]::new().jinit_AlphaProcessor_0()
    }

    [void] initFields_AlphaProcessor() {
    }

    [object] jinit_AlphaProcessor_0() {
        $this.jinit_AlphaBaseProcessor_0()
        $this.initFields_AlphaProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [AlphaProcessor]::instanceC
        return $null
    }
    [void] setAlpha_4($imageModifierUtil, $originalImage, $imageToShow, $alpha) {
        $imageModifierUtil.setAlpha3_2($imageToShow, $alpha)
    }
}


