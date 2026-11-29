# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.util

class TransformTemplateCustomizerUtil : JObject {
    [object] $logUtil = $null
    [object] $CUSTOMIZER_NAME = $null
    [object] $BODY_VIEWNAMEKEY = $null
    [object] $TITLE_VIEWNAMEKEY = $null
    [object] $GLOBALS_NEW = $null
    [object] $GLOBALS_INSERT = $null
    [object] $GLOBALS_DELETE = $null
    [object] $GLOBALS_EDIT = $null
    [object] $GLOBALS_UPDATE = $null
    static [object] $instance = $null

    static TransformTemplateCustomizerUtil() {
        [TransformTemplateCustomizerUtil]::instance = [TransformTemplateCustomizerUtil]::new().jinit_TransformTemplateCustomizerUtil_0()
    }

    [void] initFields_TransformTemplateCustomizerUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [TransformTemplateCustomizerUtil]::instance
        return $null
    }
    [object] jinit_TransformTemplateCustomizerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_TransformTemplateCustomizerUtil()
        $commonStrings = [CommonStrings]::getInstance_0()
        $SPACE = [CommonSeps]::getInstance_0().SPACE
        $this.CUSTOMIZER_NAME = ($SPACE + [CustomizerTransformInfoData]::NAME)
        $this.BODY_VIEWNAMEKEY = ($SPACE + [BodyData]::getInstance_0().VIEWNAMEKEY)
        $this.TITLE_VIEWNAMEKEY = ($SPACE + [TitleData]::getInstance_0().VIEWNAMEKEY)
        $this.GLOBALS_NEW = ([GLOBALS2]::NEW + $SPACE)
        $this.GLOBALS_INSERT = ($commonStrings.INSERT + $SPACE)
        $this.GLOBALS_DELETE = ($commonStrings.DELETE_6 + $SPACE)
        $this.GLOBALS_EDIT = ([GLOBALS2]::EDIT + $SPACE)
        $this.GLOBALS_UPDATE = ($commonStrings.UPDATE + $SPACE)
        return $this
    }
    [object] getPageNameHack_2($viewName, $storeName) {
        $SPACE = [CommonSeps]::getInstance_0().SPACE
        $ONE_EMPTY_STRING_ARRAY = [StringUtil]::getInstance_0().ONE_EMPTY_STRING_ARRAY
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $hashMap.put_2([object[]]@(,(($viewName + $SPACE))), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,(($storeName + $SPACE))), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.CUSTOMIZER_NAME)), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.BODY_VIEWNAMEKEY)), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.TITLE_VIEWNAMEKEY)), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.GLOBALS_NEW)), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.GLOBALS_INSERT)), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.GLOBALS_DELETE)), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.GLOBALS_EDIT)), $ONE_EMPTY_STRING_ARRAY)
        $hashMap.put_2([object[]]@(,($this.GLOBALS_UPDATE)), $ONE_EMPTY_STRING_ARRAY)
        $replace = $null
        $rootViewName = $replace.all_1($viewName)
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
            $this.logUtil.putF_3(('RootViewName for ObjectConfig: ' + $rootViewName), $this, 'getPageNameHack')
        }
        return $rootViewName
        return $null
    }
}


