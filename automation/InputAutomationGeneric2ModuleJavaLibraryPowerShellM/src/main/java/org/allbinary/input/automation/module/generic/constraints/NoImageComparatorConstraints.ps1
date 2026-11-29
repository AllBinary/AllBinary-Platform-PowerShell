# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.constraints

class NoImageComparatorConstraints : ImageComparatorConstraints {

    [void] initFields_NoImageComparatorConstraints() {
    }
    [object] jinit_NoImageComparatorConstraints_0() {
        $this.jinit_ImageComparatorConstraints_1(1)
        $this.initFields_NoImageComparatorConstraints()
        $this.setMaxNonMatchingPixelDeltas_1([JInteger]::MAX_VALUE)
        return $this
    }
    [object] isColorAllowed_3($frame, $point, $color) {
        return $true
        return $null
    }
    [object] isImageValid_1($bufferedImage) {
        return $true
        return $null
    }
}


