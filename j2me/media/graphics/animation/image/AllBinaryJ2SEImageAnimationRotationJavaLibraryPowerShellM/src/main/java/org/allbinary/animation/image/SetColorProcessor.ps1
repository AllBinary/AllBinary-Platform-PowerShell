# Generated Code Do Not Modify
# package org.allbinary.animation.image

class SetColorProcessor : ModifierBaseProcessor {
    static [object] $instanceC = $null

    static SetColorProcessor() {
        [SetColorProcessor]::instanceC = [SetColorProcessor]::new().jinit_SetColorProcessor_0()
    }

    [void] initFields_SetColorProcessor() {
    }

    [object] jinit_SetColorProcessor_0() {
        $this.jinit_ModifierBaseProcessor_0()
        $this.initFields_SetColorProcessor()
        return $this
    }
    static [object] getInstance_0() {
        return [SetColorProcessor]::instanceC
        return $null
    }
    [void] updateColor_5($imageModifierUtil, $originalImage, $imageToShow, $index, $basicColor) {
        $imageModifierUtil.setColor_4($originalImage, $imageToShow, $index, $basicColor)
    }
}


