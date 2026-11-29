# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline

class RandomTranslation : JObject {

    [void] initFields_RandomTranslation() {
    }

    [object] jinit_RandomTranslation_0() {
        $this.jinit_JObject_0()
        $this.initFields_RandomTranslation()
        return $this
    }
    static [object] getInstance_2($vector, $howMuch) {
        $myRandomFactory = [MyRandomFactory]::getInstance_0()
        $x = [JR]::i32(-$myRandomFactory.getNextInt_1($howMuch))
        $y = $myRandomFactory.getNextInt_1($howMuch)
        $graphicsPipe = [BasicGraphicsPipeline]::new().jinit_BasicGraphicsPipeline_1($vector)
        $graphicsPipe.createMatrix_0()
        $graphicsPipe.translate_2($x, $y)
        return $graphicsPipe.getMatrix_0()
        return $null
    }
}


