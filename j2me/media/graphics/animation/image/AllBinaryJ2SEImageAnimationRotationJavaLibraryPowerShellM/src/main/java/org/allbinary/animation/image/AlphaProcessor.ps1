# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AlphaProcessor : ModifierBaseProcessor {
    static [object] $instanceC = $null

    static AlphaProcessor() {
        [AlphaProcessor]::instanceC = [AlphaProcessor]::new().jinit_AlphaProcessor_0()
    }

    [void] initFields_AlphaProcessor() {
    }

    [object] jinit_AlphaProcessor_0() {
        $this.jinit_ModifierBaseProcessor_0()
        $this.initFields_AlphaProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [AlphaProcessor]::instanceC
        return $null
    }
    [void] updateAlpha_5($imageModifierUtil, $originalImage, $imageToShow, $index, $alpha) {
        $imageModifierUtil.setAlpha_4($originalImage, $imageToShow, $index, $alpha)
    }
}


