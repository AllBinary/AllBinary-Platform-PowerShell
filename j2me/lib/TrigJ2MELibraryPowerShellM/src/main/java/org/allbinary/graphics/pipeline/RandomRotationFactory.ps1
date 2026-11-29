# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline

class RandomRotationFactory : JObject {
    [object] $myRandomFactory = $null
    [object] $angleFactory = $null
    static [object] $instance = $null

    static RandomRotationFactory() {
        [RandomRotationFactory]::instance = [RandomRotationFactory]::new().jinit_RandomRotationFactory_0()
    }

    [void] initFields_RandomRotationFactory() {
        $this.myRandomFactory = [MyRandomFactory]::getInstance_0()
        $this.angleFactory = [AngleFactory]::getInstance_0()
    }

    [object] jinit_RandomRotationFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RandomRotationFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [RandomRotationFactory]::instance
        return $null
    }
    [object] getInstanceList_2($vector, $howMuch) {
        $graphicsPipe = [BasicGraphicsPipeline]::new().jinit_BasicGraphicsPipeline_1($vector)
        $graphicsPipe.createMatrix_0()
        $graphicsPipe.rotateToAngle_1($this.angleFactory.getAt_1($this.getNextRandomAngle_1($howMuch)))
        return $graphicsPipe.getMatrix_0()
        return $null
    }
    [object] getNextRandomAngle_1($howMuch) {
        return $this.myRandomFactory.getNextInt_1([JR]::imul($howMuch, 10))
        return $null
    }
}


