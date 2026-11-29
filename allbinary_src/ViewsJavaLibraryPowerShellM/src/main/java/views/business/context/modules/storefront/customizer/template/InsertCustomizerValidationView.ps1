# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.template

class InsertCustomizerValidationView : HttpStoreComponentView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null
    [object] $viewName = $null

    [void] initFields_InsertCustomizerValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InsertCustomizerValidationView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_InsertCustomizerValidationView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        $requestHashMap = [RequestParams]::new().jinit_RequestParams_1($this.getPageContext_0()).toHashMap_0()
        $this.viewName = $requestHashMap.get_1([TransformInfoData]::getInstance_0().NAME)
        return $this
    }
    [object] isValid_0() {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Started Validation', $this, $this.commonStrings.IS_VALID)
            }
            $isValid = $true
            if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.viewName)) {
                $isValid = $false
            } else {
                $objectConfig = [NoTemplateTransformInfoObjectConfig]::new().jinit_NoTemplateTransformInfoObjectConfig_2($this.getTransformInfoInterface_0(), $this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
                $componentVector = $objectConfig.getGroupTransforms_0()
                $size = $componentVector.size_0()
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1('Pointing ')
                    $stringBuffer.appendint_1($componentVector.size_0())
                    $stringBuffer.append_1(' Components')
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                }
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $transformInfo = $componentVector.get_1($index)
                    $transformInfoName = $transformInfo.getName_0()
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $this.logUtil.putF_3(('Setting Template Component with ViewName: ' + $transformInfoName), $this, $this.commonStrings.IS_VALID)
                    }
                    $componentInterface = [TransformFactory]::getInstance_0().getInstance_3($this.abeClientInformation, $transformInfoName, $this.getTransformInfoInterface_0())
                    $templateViewObjectConfig = [InsertTemplateCustomizerTransformInfoObjectConfig]::new().jinit_InsertTemplateCustomizerTransformInfoObjectConfig_2($componentInterface.getTransformInfoInterface_0(), $componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
                    $storeName = $this.getTransformInfoInterface_0().getStoreName_0()
                    $endIndex = [JR]::i32($this.viewName.indexOf_1($storeName) + $storeName.length_0())
                    $storePrepend = $this.viewName.substring_2(0, $endIndex)
                    $viewNamePostfix = $this.viewName.substring_2($endIndex, $this.viewName.length_0())
                    $newViewNameStringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $newViewNameStringBuffer.append_1($storePrepend)
                    $commonSeps = [CommonSeps]::getInstance_0()
                    $transformInfosData = [TransformInfosData]::getInstance_0()
                    if (($transformInfoName.indexOf_1($transformInfosData.SMALL_PREVIEW) -ge 0)) {
                        $newViewNameStringBuffer.append_1($commonSeps.SPACE)
                        $newViewNameStringBuffer.append_1($transformInfosData.SMALL_PREVIEW)
                    } elseif (($transformInfoName.indexOf_1($transformInfosData.PREVIEW) -ge 0)) {
                        $newViewNameStringBuffer.append_1($commonSeps.SPACE)
                        $newViewNameStringBuffer.append_1($transformInfosData.PREVIEW)
                    }
                    $newViewNameStringBuffer.append_1($commonSeps.SPACE)
                    $newViewNameStringBuffer.append_1($viewNamePostfix)
                    if (($transformInfoName.indexOf_1([GeneratorTransformInfoData]::NAME) -ge 0)) {
                        $newViewNameStringBuffer.append_1($commonSeps.SPACE)
                        $newViewNameStringBuffer.append_1([GeneratorTransformInfoData]::NAME)
                    }
                    $newViewName = $newViewNameStringBuffer.toString_0()
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1('Template Component: ')
                        $stringBuffer.append_1($transformInfoName)
                        $stringBuffer.append_1("`n Now Pointing To View Name: ")
                        $stringBuffer.append_1($newViewName)
                        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                    }
                    $templateViewObjectConfig.set_1($newViewName)
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1('Template Component: ')
                        $stringBuffer.append_1($transformInfoName)
                        $stringBuffer.append_1("`n with ObjectConfig: ")
                        $stringBuffer.append_1($templateViewObjectConfig.toString_0())
                        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                    }
                    $componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1($templateViewObjectConfig)
                    $updatedTransformInfoHashMap = $componentInterface.getTransformInfoInterface_0().toHashMap_0()
                    [TransformInfoEntityBuilder]::getInstance_0().update_1($updatedTransformInfoHashMap)
                }
            }
            return $isValid
        } catch {
            $jcaughtN73014 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73014, [Exception])) {
                $e = $jcaughtN73014
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN73014
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Error: Template Name Is Empty.')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN76078 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76078, [Exception])) {
                $e = $jcaughtN76078
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN76078
            }
        }
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] view_0() {
        return [ValidationOnlyTempUtil]::getInstance_0().view_1($this)
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([HttpStoreComponentView]$this).getTransformInfoInterface_0()
        return $null
    }
}


