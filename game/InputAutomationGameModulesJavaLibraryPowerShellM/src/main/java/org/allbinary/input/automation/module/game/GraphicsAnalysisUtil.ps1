# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game

class GraphicsAnalysisUtil : JObject {
    static [object] $MAX = 122

    [void] initFields_GraphicsAnalysisUtil() {
    }
    [object] jinit_GraphicsAnalysisUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GraphicsAnalysisUtil()
        return $this
    }
    static [object] getNominator_4($bufferedImage, $min_x, $max_x, $y) {
        $index = $max_x.intValue_0()
        for (; ($index -gt $min_x.intValue_0()); $index = [JR]::i32($index - 1)) {
            $colorInteger = [JInteger]::valueOf_1($bufferedImage.getRGB_2($index, $y.intValue_0()))
            $automaticCacheInterface = [ColorCacheFactory]::getInstance_0()
            $colorCacheable = $automaticCacheInterface.get_1($colorInteger)
            $color = $colorCacheable.getColor_0()
            if (((($color.getRed_0() -lt [GraphicsAnalysisUtil]::MAX) -and ($color.getGreen_0() -lt [GraphicsAnalysisUtil]::MAX)) -and ($color.getBlue_0() -lt [GraphicsAnalysisUtil]::MAX))) {
            } else {
                return [double]([JR]::i32($index - $min_x.intValue_0()))
            }
        }
        return 0.0
        return $null
    }
}


