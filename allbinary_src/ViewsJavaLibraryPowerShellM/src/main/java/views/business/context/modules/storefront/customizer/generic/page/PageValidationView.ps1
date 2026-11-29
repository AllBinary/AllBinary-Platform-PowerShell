# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.generic.page

class PageValidationView : PageView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_PageValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_PageValidationView_1($transformInfoInterface_l) {
        $this.jinit_PageView_1($transformInfoInterface_l)
        $this.initFields_PageValidationView()
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('View Name: ' + $transformInfoInterface_l.getName_0()), $this, 'PageViewValidation()')
        }
        return $this
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.IS_VALID)
            }
            $transformInfoEntityInterface = [TransformInfoEntityBuilder]::getInstance_0()
            $pageObjectConfigInterface = $this.getTransformInfoInterface_0().getObjectConfigInterface_0()
            $allViewsToBeModifiedVector = $pageObjectConfigInterface.getGroupTransforms_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Views To Be Modified: ' + [JR]::str($allViewsToBeModifiedVector.size_0())), $this, 'get(transformInfoInterface)')
            }
            $size = $allViewsToBeModifiedVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $transformInfoInterface_l = $allViewsToBeModifiedVector.get_1($index)
                $viewNameOfViewToBeModified = $transformInfoInterface_l.getName_0()
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1($this.getTransformInfoInterface_0().getName_0())
                    $stringBuffer.append_1(' is modifying view: ')
                    $stringBuffer.append_1($viewNameOfViewToBeModified)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'insert()')
                }
                $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
                $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0())
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                    $stringBuffer.append_1($this.getTransformInfoInterface_0().getName_0())
                    $stringBuffer.append_1(' is adding data to view: ')
                    $stringBuffer.append_1($viewNameOfViewToBeModified)
                    $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'insert()')
                }
                $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
                $title = $specifiedTransformInfoInterface.getName_0().substring_1($this.getTransformInfoInterface_0().getStoreName_0().length_0())
                if (($title.compareTo_1('index') -eq 0)) {
                    $hashMap.put_2([TitleData]::getInstance_0().TEXT, ($this.getTransformInfoInterface_0().getStoreName_0() + ' - Home Page'))
                } else {
                    $hashMap.put_2([TitleData]::getInstance_0().TEXT, (($this.getTransformInfoInterface_0().getStoreName_0() + ' -') + $title))
                }
                $pageValidation = [PageValidation]::new().jinit_PageValidation_1($hashMap)
                if (([JR]::eq($pageValidation.isValid_0(), $false))) {
                    $isValid = $false
                }
                if (([JR]::eq($isValid, $true))) {
                    $document = [DomDocumentHelper]::create_0()
                    $document.appendChild_1($pageValidation.toXmlNode_1($document))
                    $documentString = [XmlDocumentHelper]::toString_1($document)
                    if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                        $stringBuffer.append_1($viewNameOfViewToBeModified)
                        $stringBuffer.append_1(' is changing data in ')
                        $stringBuffer.append_1($specifiedTransformInfoInterface.getDataFilePath_0().toString_0())
                        $stringBuffer.append_1(" to the following data:`n")
                        $stringBuffer.append_1($documentString)
                        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
                    }
                    [CustomizerUtil]::getInstance_0().write_2($specifiedTransformInfoInterface, $documentString)
                }
            }
            return $isValid
        } catch {
            $jcaughtN75274 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN75274, [Exception])) {
                $e = $jcaughtN75274
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN75274
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $transformInfoEntityInterface = [TransformInfoEntityBuilder]::getInstance_0()
            $objectConfig = $this.getTransformInfoInterface_0().getObjectConfigInterface_0()
            $httpTransformInfoInterface = $this.getTransformInfoInterface_0()
            $allViewsToBeModifiedVector = $objectConfig.getGroupTransforms_0()
            $size = $allViewsToBeModifiedVector.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $transformInfoInterface_l = $allViewsToBeModifiedVector.get_1($index)
                $viewNameOfViewToBeModified = $transformInfoInterface_l.getName_0()
                $specifiedTransformInfoInterface = $transformInfoEntityInterface.get_3($viewNameOfViewToBeModified, $httpTransformInfoInterface.getPropertiesHashMap_0(), $httpTransformInfoInterface.getPageContext_0())
                $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
                $title = $specifiedTransformInfoInterface.getName_0().substring_1($this.getTransformInfoInterface_0().getStoreName_0().length_0())
                if (($title.compareTo_1('index') -eq 0)) {
                    $hashMap.put_2([TitleData]::getInstance_0().TEXT, ($this.getTransformInfoInterface_0().getStoreName_0() + ' - Home Page'))
                } else {
                    $hashMap.put_2([TitleData]::getInstance_0().TEXT, (($this.getTransformInfoInterface_0().getStoreName_0() + ' -') + $title))
                }
                $pageValidation = [PageValidation]::new().jinit_PageValidation_1($hashMap)
                if (([JR]::eq($pageValidation.isValid_0(), $false))) {
                    $stringBuffer.append_1(('TransformInfo Name for PageValidation:' + $specifiedTransformInfoInterface.getName_0()))
                    $stringBuffer.append_1(('PageValidation:' + [JR]::str($hashMap)))
                    $stringBuffer.append_1(('PageValidation Info:' + [JR]::str($pageValidation.validationInfo_0())))
                }
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN77847 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77847, [Exception])) {
                $e = $jcaughtN77847
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'An auto generated page name was invalid.'
            } else {
                throw $jcaughtN77847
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
    [object] getTransformInfoInterface_0() {
        return ([PageView]$this).getTransformInfoInterface_0()
        return $null
    }
}


