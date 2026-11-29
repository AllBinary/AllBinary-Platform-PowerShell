# Generated Code Do Not Modify
# package views.business.context

class RootContextView : HttpStoreComponentView {
    static [string] $jinterfaces = ' TransformTemplateInterface '
    [object] $logUtil = $null

    [void] initFields_RootContextView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_RootContextView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_RootContextView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, 'RootContextView()')
        }
        return $this
    }
    [object] view_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('View Name: ' + $this.getTransformInfoInterface_0().getName_0()), $this, 'view()')
            }
            $viewName = $this.getName_0()
            $componentInterface = [TransformFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $viewName, $this.getTransformInfoInterface_0())
            return $componentInterface.view_0()
        } catch {
            $jcaughtN70884 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN70884, [Exception])) {
                $e = $jcaughtN70884
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN70884
            }
        }
        return $null
    }
    [object] getName_0() {
        try {
            $objectConfig = [NoTemplateTransformInfoObjectConfig]::new().jinit_NoTemplateTransformInfoObjectConfig_2($this.getTransformInfoInterface_0(), $this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
            $componentsVector = $objectConfig.getTransforms_0()
            if (($componentsVector.size_0() -eq 0)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Template View Not Set - No Components'))
            }
            if (($componentsVector.size_0() -gt 1)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('To Many Root Template Views: ' + [JR]::str($componentsVector.size_0()))))
            }
            $transformInfoInterface_l = $componentsVector.get_1(0)
            $viewName = $transformInfoInterface_l.getName_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Root Template With View Name: ' + $viewName), $this, 'getName()')
            }
            if ([StringValidationUtil]::getInstance_0().isEmpty_1($viewName)) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Template View Not Set - No View Name'))
            }
            return $viewName
        } catch {
            $jcaughtN71370 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71370, [Exception])) {
                $e = $jcaughtN71370
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getName()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN71370
            }
        }
        return $null
    }
}


