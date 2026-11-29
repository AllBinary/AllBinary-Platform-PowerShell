# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.style.theme

class EditThemeValidationView : ThemeCustomizerView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_EditThemeValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_EditThemeValidationView_1($transformInfoInterface_l) {
        $this.jinit_ThemeCustomizerView_1($transformInfoInterface_l)
        $this.initFields_EditThemeValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            $categoryFactoryInterface = [StoreThemeCategoryFactory]::new().jinit_StoreThemeCategoryFactory_1($this.getTransformInfoInterface_0())
            $categoryLoaderInterface = [CategoryLoaderFactory]::getInstance_1($categoryFactoryInterface)
            $rootStoreThemeCategoryInterface = $categoryFactoryInterface.getRootInstance_0()
            $storeThemeCategoryInterface = $categoryLoaderInterface.getAll_1($rootStoreThemeCategoryInterface)
            $this.validationInterface = [StoreThemeCategoryPathValidationView]::new().jinit_StoreThemeCategoryPathValidationView_1($storeThemeCategoryInterface)
            $isValid = $this.validationInterface.isValid_0()
            $domNodeInterface = $this.validationInterface
            $document = [DomDocumentHelper]::create_0()
            $document.appendChild_1($domNodeInterface.toXmlNode_1($document))
            $documentString = [XmlDocumentHelper]::toString_1($document)
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.putF_3(('Setting Data: ' + $documentString), $this, $this.commonStrings.CONSTRUCTOR)
            }
            $this.getTransformInfoInterface_0().setData_1($documentString)
            return $isValid
        } catch {
            $jcaughtN71123 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71123, [Exception])) {
                $e = $jcaughtN71123
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN71123
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.validationInterface.validationInfo_0())
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN72089 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72089, [Exception])) {
                $e = $jcaughtN72089
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN72089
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
        return ([ThemeCustomizerView]$this).getTransformInfoInterface_0()
        return $null
    }
}


