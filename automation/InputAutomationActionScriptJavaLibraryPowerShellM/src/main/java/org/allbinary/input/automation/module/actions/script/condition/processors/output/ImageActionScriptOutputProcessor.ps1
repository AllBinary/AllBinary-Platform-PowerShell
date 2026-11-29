# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageActionScriptOutputProcessor : JObject {
    [object] $logUtil = $null

    [void] initFields_ImageActionScriptOutputProcessor() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ImageActionScriptOutputProcessor_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageActionScriptOutputProcessor()
        return $this
    }
    static [void] process_2($imageActionScriptOutputInterface, $frame) {
        $logUtil_l = [LogUtil]::getInstance_0()
        $commonStrings = [CommonStrings]::getInstance_0()
        $logUtil_l.putF_3(('Start - Processing at: ' + $imageActionScriptOutputInterface.toString_0()), 'ImageActionScriptOutputProcessor', $commonStrings.PROCESS)
        $imageTypes = $imageActionScriptOutputInterface.getImageTypes_0()
        $vector = $imageTypes.getVector_0()
        $size = $vector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $imageType = $vector.get_1($index)
            $imageIOInterface = [InputImageIOInterfaceFactory]::getInstance_1($imageType)
            $imageIOInterface.save_1($frame)
        }
    }
}


