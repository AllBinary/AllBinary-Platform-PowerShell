# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

class BasicGenerator : TransformInfoObjectConfigGenerator {
    [object] $logUtil = $null

    [void] initFields_BasicGenerator() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_BasicGenerator_0() {
        $this.jinit_TransformInfoObjectConfigGenerator_0()
        $this.initFields_BasicGenerator()
        return $this
    }
    [object] process_1($input_) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3('Processing', $this, $this.commonStrings.PROCESS)
        }
        return $input_
        return $null
    }
}


