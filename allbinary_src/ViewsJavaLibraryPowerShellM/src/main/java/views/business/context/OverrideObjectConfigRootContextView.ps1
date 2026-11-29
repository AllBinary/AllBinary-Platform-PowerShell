# Generated Code Do Not Modify
# package views.business.context

class OverrideObjectConfigRootContextView : HttpStoreComponentView {
    [object] $logUtil = $null

    [void] initFields_OverrideObjectConfigRootContextView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OverrideObjectConfigRootContextView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_OverrideObjectConfigRootContextView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, 'OverrideObjectRootContextView()')
        }
        return $this
    }
    [object] view_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('View Name: ' + $this.getTransformInfoInterface_0().getName_0()), $this, 'view()')
            }
            $rootTransformInfoInterface = [TransformInfoHttp]::new().jinit_TransformInfoHttp_1($this.getTransformInfoInterface_0())
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.getTransformInfoInterface_0().getStoreName_0())
            $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
            $nameStart = $stringBuffer.toString_0()
            if (($this.getTransformInfoInterface_0().getName_0().indexOf_1([GeneratorTransformInfoData]::NAME) -gt 0)) {
                $rootTransformInfoInterface.setName_1(($nameStart + [GeneratorTransformInfoData]::NAME))
            } elseif (($this.getTransformInfoInterface_0().getName_0().indexOf_1([RootTransformInfoData]::NAME) -gt 0)) {
                $rootTransformInfoInterface.setName_1(($nameStart + [RootTransformInfoData]::NAME))
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Override Currently Not Supported'))
            }
            $overrideObjectConfigDocument = $this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Retrieved OverrideObjectConfig: ' + [XmlDocumentHelper]::toString_1($overrideObjectConfigDocument)), $this, 'view()')
            }
            $transformFactory = [TransformFactory]::getInstance_0()
            $rootComponentInterface = $transformFactory.getInstance_3($this.abeClientInformation, $rootTransformInfoInterface.getName_0(), $rootTransformInfoInterface)
            $transformTemplateInterface = $rootComponentInterface
            $componentInterface = $transformFactory.getInstance_3($this.abeClientInformation, $transformTemplateInterface.getName_0(), $rootComponentInterface.getTransformInfoInterface_0())
            $transformInfoObjectConfigInterface = [TransformInfoObjectConfigAndManipulatorFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $componentInterface.getTransformInfoInterface_0(), $overrideObjectConfigDocument)
            $componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1($transformInfoObjectConfigInterface)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Set OverrideObjectConfig: ' + $componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toString_0()), $this, 'view()')
            }
            return $componentInterface.view_0()
        } catch {
            $jcaughtN71129 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71129, [Exception])) {
                $e = $jcaughtN71129
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71129
            }
        }
        return $null
    }
}


