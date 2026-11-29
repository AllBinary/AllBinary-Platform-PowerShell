# Generated Code Do Not Modify
# package tags.transform.info

class TransformInfoTag : ModifyTag {
    [object] $logUtil = $null
    [object] $name = $null
    [object] $storeName = $null
    [object] $objectFile = $null
    [object] $anyType = $null
    [object] $objectConfigFile = $null
    [object] $objectConfig = $null
    [object] $templateFile = $null
    [object] $template = $null
    [object] $dataFile = $null
    [object] $data = $null
    [object] $type = $null

    [void] initFields_TransformInfoTag() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TransformInfoTag_0() {
        $this.jinit_ModifyTag_1([TransformInfoRequestHelperFactory]::new().jinit_TransformInfoRequestHelperFactory_0())
        $this.initFields_TransformInfoTag()
        return $this
    }
    [object] jinit_TransformInfoTag_1($tagHelperFactoryInterface_l) {
        $this.jinit_ModifyTag_1($tagHelperFactoryInterface_l)
        $this.initFields_TransformInfoTag()
        return $this
    }
    [void] setName_1($value) {
        $this.name = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().NAME, $this.name)
    }
    [void] setStoreName_1($value) {
        $this.storeName = $value
        $this.getPropertiesHashMap_0().put_2([StoreFrontData]::getInstance_0().NAME, $this.storeName)
    }
    [void] setObjectFile_1($value) {
        $this.objectFile = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().OBJECTFILENAME, $this.objectFile)
    }
    [void] setObject_1($value) {
        $this.anyType = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().OBJECT, $this.anyType)
    }
    [void] setTemplateFile_1($value) {
        $this.templateFile = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().TEMPLATEFILENAME, $this.templateFile)
    }
    [void] setTemplate_1($value) {
        $this.template = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().TEMPLATE, $this.template)
    }
    [void] setDataFile_1($value) {
        $this.dataFile = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().DATAFILENAME, $this.dataFile)
    }
    [void] setData_1($value) {
        $this.data = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().DATA, $this.data)
    }
    [void] setObjectConfigFile_1($value) {
        $this.objectConfigFile = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().OBJECTCONFIGFILENAME, $this.objectConfigFile)
    }
    [void] setObjectConfig_1($value) {
        $this.objectConfig = $value
        $this.getPropertiesHashMap_0().put_2([TransformInfoData]::getInstance_0().OBJECTCONFIG, $this.objectConfig)
    }
    [void] setType_1($value) {
        $this.type = $value
        $this.getPropertiesHashMap_0().put_2([OutputTypeData]::getInstance_0().NAME, $this.type)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().JSPTAG)) {
            $this.logUtil.putF_3(('TransformInfoTag type set: ' + $this.type), $this, 'setType')
        }
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getObjectFile_0() {
        return $this.objectFile
        return $null
    }
    [object] doStartTag_0() {
        try {
            return ([ModifyTag]$this).doStartTag_0()
        } catch {
            $jcaughtN71290 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71290, [Exception])) {
                $e = $jcaughtN71290
            [AbResponseHandler]::sendJspTagRedirect_2($this.pageContext, $e)
            return [JR]::getStatic([TransformInfoTag], 'SKIP_BODY')
            } else {
                throw $jcaughtN71290
            }
        }
        return $null
    }
}


