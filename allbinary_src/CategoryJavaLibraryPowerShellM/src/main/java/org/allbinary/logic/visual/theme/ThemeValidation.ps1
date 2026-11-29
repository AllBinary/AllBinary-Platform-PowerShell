# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme

class ThemeValidation : JObject {
    static [string] $jinterfaces = ' ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $transformInfoInterface = $null
    [object] $styleValidationInterface = $null
    [object] $themeName = $null
    [object] $themePreviewImageName = $null
    [object] $webAppAbPath = $null
    [object] $categoryAbPath = $null
    [object] $fileAbPath = $null

    [void] initFields_ThemeValidation() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_ThemeValidation_3($transformInfoInterface_l, $cssStyleValidation, $categoryThemePath) {
        $this.jinit_JObject_0()
        $this.initFields_ThemeValidation()
        $this.transformInfoInterface = $transformInfoInterface_l
        $pathData = [AbPathData]::getInstance_0()
        $pathUtil = [PathUtil]::getInstance_0()
        $this.categoryAbPath = $pathUtil.removeNameFromPath_1($categoryThemePath)
        $this.themeName = $pathData.getNameFromPath_1($categoryThemePath)
        $this.styleValidationInterface = $cssStyleValidation
        $this.init_0()
        return $this
    }
    [object] jinit_ThemeValidation_2([object]$transformInfoInterface_l, [object]$hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_ThemeValidation()
        $this.transformInfoInterface = $transformInfoInterface_l
        $categoryThemeAbPath = [AbPath]::new().jinit_AbPath_2($hashMap.get_1([ThemeData]::getInstance_0().PATH), [StringUtil]::getInstance_0().EMPTY_STRING)
        $pathData = [AbPathData]::getInstance_0()
        $pathUtil = [PathUtil]::getInstance_0()
        $this.categoryAbPath = $pathUtil.removeNameFromPath_1($categoryThemeAbPath.toString_0())
        $this.themeName = $pathData.getNameFromPath_1($categoryThemeAbPath.toString_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('CategoryThemePath: ')
            $stringBuffer.append_1($categoryThemeAbPath.toString_0())
            $stringBuffer.append_1(' & CategoryPath: ')
            $stringBuffer.append_1($this.categoryAbPath.toString_0())
            $stringBuffer.append_1(' & ThemeName: ')
            $stringBuffer.append_1($this.themeName)
            $this.logUtil.putF_3('Http Request Constructor', $this, $stringBuffer.toString_0())
        }
        $this.init_0()
        return $this
    }
    [object] jinit_ThemeValidation_2([object]$storeThemeCategoryInterface, [object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_ThemeValidation()
        $this.transformInfoInterface = $storeThemeCategoryInterface.getTransformInfoInterface_0()
        $this.categoryAbPath = $storeThemeCategoryInterface.getPath_0()
        $themeNameNode = [DomSearchHelper]::getNode_2([ThemeData]::getInstance_0().NAME, $node.getChildNodes_0())
        $valueNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $themeNameNode.getChildNodes_0())
        $this.themeName = [DomNodeHelper]::getTextNodeValue_1($valueNode)
        $previewImageNameNode = [DomSearchHelper]::getNode_2([ThemeData]::getInstance_0().PREVIEW_IMAGE_NAME, $node.getChildNodes_0())
        $previewImageNameValueNode = [DomSearchHelper]::getNode_2([DomData]::VALUE, $previewImageNameNode.getChildNodes_0())
        $this.themePreviewImageName = [DomNodeHelper]::getTextNodeValue_1($previewImageNameValueNode)
        $this.webAppAbPath = $storeThemeCategoryInterface.getWebAppPath_0()
        $this.init_1($storeThemeCategoryInterface)
        return $this
    }
    [void] init_0() {
        $categoryFactoryInterface = [StoreThemeCategoryFactory]::new().jinit_StoreThemeCategoryFactory_1($this.getTransformInfoInterface_0())
        $categoryLoaderInterface = [CategoryLoaderFactory]::getInstance_1($categoryFactoryInterface)
        $rootStoreThemeCategoryInterface = $categoryFactoryInterface.getRootInstance_0()
        $this.init_1($rootStoreThemeCategoryInterface)
    }
    [void] init_1($storeThemeCategoryInterface) {
        $this.fileAbPath = [AbPath]::new().jinit_AbPath_2(($storeThemeCategoryInterface.getRootFilePath_0().toString_0() + $this.categoryAbPath.toString_0()), [StringUtil]::getInstance_0().EMPTY_STRING)
        $this.webAppAbPath = $storeThemeCategoryInterface.getWebAppPath_0()
    }
    [object] getTransformInfoInterface_0() {
        return $this.transformInfoInterface
        return $null
    }
    [object] getName_0() {
        return $this.themeName
        return $null
    }
    [object] getPreviewImageName_0() {
        return $this.themePreviewImageName
        return $null
    }
    [object] getPreviewImagePath_0() {
        return ($this.webAppAbPath.toString_0() + $this.categoryAbPath.toString_0())
        return $null
    }
    [object] getPath_0() {
        return $this.categoryAbPath.toString_0()
        return $null
    }
    [object] getCssStyleValidation_0() {
        if (([JR]::isNull($this.styleValidationInterface))) {
            $cssStyleFileAbPath = [AbPath]::new().jinit_AbPath_2($this.fileAbPath.toString_0(), (($this.themeName + [AbPathData]::getInstance_0().EXTENSION_SEP) + [CategoryData]::getInstance_0().UNCRYPTED_EXTENSION))
            $cryptFileReader = [CryptFileReader]::new().jinit_CryptFileReader_2([CategoryData]::getInstance_0().UNCRYPTED_EXTENSION, [CategoryData]::getInstance_0().ENCRYPTED_EXTENSION)
            $document = [DomDocumentHelper]::create_1($cryptFileReader.get_1($cssStyleFileAbPath))
            $this.styleValidationInterface = [CssStyleValidation]::new().jinit_CssStyleValidation_1($document)
        }
        return $this.styleValidationInterface
        return $null
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.IS_VALID)
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.categoryAbPath.toString_0(), [AbSqlData]::MINSTRING, [AbSqlData]::MAXSTRING))) {
                $isValid = $false
            }
            if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.themeName, [AbSqlData]::MINSTRING, [AbSqlData]::MAXSTRING))) {
                $isValid = $false
            }
            if ((-not $this.getCssStyleValidation_0().isValid_0().booleanValue_0())) {
                $isValid = $false
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('End: ' + [JR]::str($isValid)), $this, $this.commonStrings.IS_VALID)
            }
            return $isValid
        } catch {
            $jcaughtN76443 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76443, [Exception])) {
                $e = $jcaughtN76443
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN76443
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Theme Validation Error')
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN77290 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77290, [Exception])) {
                $e = $jcaughtN77290
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN77290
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
    [object] getKey_0() {
        return $this.getName_0()
        return $null
    }
    [object] toVector_0() {
        $vector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $vector.add_1($this.getName_0())
        $vector.add_1($this.getPath_0())
        $vector.add_1($this.getPreviewImageName_0())
        $vector.add_1($this.getPreviewImagePath_0())
        return $vector
        return $null
    }
    [object] toHashMap_0() {
        $themeData = [ThemeData]::getInstance_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2($themeData.NAME, $this.getName_0())
        $hashMap.put_2($themeData.PATH, $this.getPath_0())
        $hashMap.put_2($themeData.PREVIEW_IMAGE_NAME, $this.getPreviewImageName_0())
        $hashMap.put_2($themeData.PREVIEW_IMAGE_PATH, $this.getPreviewImagePath_0())
        return $hashMap
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createNameValueNodes_3($document, [ThemeData]::getInstance_0().NAME, $this.toHashMap_0())
        $domNodeInterface = $this.getCssStyleValidation_0()
        $node.appendChild_1($domNodeInterface.toXmlNode_1($document))
        return $node
        return $null
    }
}


