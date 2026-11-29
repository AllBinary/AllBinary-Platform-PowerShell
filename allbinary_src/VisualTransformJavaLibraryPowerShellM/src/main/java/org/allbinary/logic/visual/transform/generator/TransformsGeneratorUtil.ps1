# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.generator

class TransformsGeneratorUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static TransformsGeneratorUtil() {
        [TransformsGeneratorUtil]::instance = [TransformsGeneratorUtil]::new().jinit_TransformsGeneratorUtil_0()
    }

    [void] initFields_TransformsGeneratorUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformsGeneratorUtil]::instance
        return $null
    }
    [object] jinit_TransformsGeneratorUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformsGeneratorUtil()
        return $this
    }
    [object] generateComponentsFromObjectConfig_3($abeClientInformation, $transformInfoInterface, $group) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Started Group: ' + $group), $this, 'generateComponentsFromObjectConfig(2)')
        }
        $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0()
        $result = $this.generateComponentsFromObjectConfig_4($abeClientInformation, $transformInfoObjectConfigInterface, $transformInfoInterface, $group)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('End Group: ' + $group), $this, 'generateComponentsFromObjectConfig(2)')
        }
        return $result
        return $null
    }
    [object] generateComponentsFromObjectConfig_4($abeClientInformation, $transformInfoObjectConfigInterface, $transformInfoInterface, $group) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Started Group: ' + $group), $this, 'generateComponentsFromObjectConfig()')
        }
        $transformInfoObjectConfigComponentVector = $transformInfoObjectConfigInterface.getTransformsGroup_1($group)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Processing ')
            $stringBuffer.appendint_1($transformInfoObjectConfigComponentVector.size_0())
            $stringBuffer.append_1(' Components Group: ')
            $stringBuffer.append_1($group)
            $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'generateComponentsFromObjectConfig()')
        }
        if (($transformInfoObjectConfigComponentVector.size_0() -lt 1)) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Pages Generated For Template.'))
        }
        $size = $transformInfoObjectConfigComponentVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $transformInfoObjectConfigComponent = $transformInfoObjectConfigComponentVector.get_1($index)
            [TransformGeneratorUtil]::getInstance_0().generate_3($abeClientInformation, $transformInfoObjectConfigComponent, $transformInfoInterface)
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Done Group: ' + $group), $this, 'generateComponentsFromObjectConfig()')
        }
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('<!-- Generated all template views successfully for View: ')
        $stringBuffer.append_1($transformInfoInterface.getName_0())
        $stringBuffer.append_1('-->')
        return $stringBuffer.toString_0()
        return $null
    }
}


