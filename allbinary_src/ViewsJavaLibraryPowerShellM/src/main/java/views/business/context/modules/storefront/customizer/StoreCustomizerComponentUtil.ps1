# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer

class StoreCustomizerComponentUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static StoreCustomizerComponentUtil() {
        [StoreCustomizerComponentUtil]::instance = [StoreCustomizerComponentUtil]::new().jinit_StoreCustomizerComponentUtil_0()
    }

    [void] initFields_StoreCustomizerComponentUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [StoreCustomizerComponentUtil]::instance
        return $null
    }
    [object] jinit_StoreCustomizerComponentUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreCustomizerComponentUtil()
        return $this
    }
    [object] generate_2($abeClientInformation, $transformInfoInterface) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('Generating Modified Views For: ' + $transformInfoInterface.getName_0()), $this, 'generateModifiedViews()')
        }
        $customizerUtil = [CustomizerUtil]::getInstance_0()
        $allCustomizedViews = $customizerUtil.getTransformInfoObjectConfigGroupComponentNodes_1($transformInfoInterface)
        $size = $allCustomizedViews.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextTransformInfoInterface = $allCustomizedViews.get_1($index)
            $allViewsToBeModified = $customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize_2($transformInfoInterface, $nextTransformInfoInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('View or component that was modified by a Customizer: ' + $nextTransformInfoInterface.getName_0()), $this, 'generateModifiedViews()')
            }
            $this.generate_3($abeClientInformation, $transformInfoInterface, $allViewsToBeModified)
        }
        return [StringUtil]::getInstance_0().EMPTY_STRING
        return $null
    }
    [void] generate_3($abeClientInformation, $transformInfoInterface, $allViewsToBeModifiedVector) {
        $customizerUtil = [CustomizerUtil]::getInstance_0()
        $size = $allViewsToBeModifiedVector.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextTransformInfoInterface = $allViewsToBeModifiedVector.get_1($index)
            $specifiedTransformInfoInterface = $customizerUtil.getTransformInfoInterfaceToCustomize_2($transformInfoInterface, $nextTransformInfoInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Retrieved: ' + $specifiedTransformInfoInterface.getName_0()), $this, 'generateModifiedViews()')
            }
            [TransformGeneratorUtil]::getInstance_0().generate_3($abeClientInformation, $nextTransformInfoInterface, $specifiedTransformInfoInterface)
        }
    }
}


