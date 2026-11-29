# Generated Code Do Not Modify
# package org.allbinary.data.resource

class ResourceUtil : JObject {
    [object] $logUtil = $null
    [object] $context = $null
    [object] $resources = $null
    [object] $hashMap = $null
    static [object] $instance = $null

    static ResourceUtil() {
        [ResourceUtil]::instance = [ResourceUtil]::new().jinit_ResourceUtil_0()
    }

    [void] initFields_ResourceUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.context = [NullUtil]::getInstance_0().NULL_OBJECT
        $this.resources = [NullUtil]::getInstance_0().NULL_OBJECT
        $this.hashMap = [StdUtil]::getInstance_0().createHashtable_0()
    }
    static [object] getInstance_0() {
        return [ResourceUtil]::instance
        return $null
    }
    [object] jinit_ResourceUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ResourceUtil()
        return $this
    }
    [void] setLoadingPaths_2($path, $ext) {
        $this.logUtil.putF_3([CommonStrings]::getInstance_0().NOT_IMPLEMENTED, $this, 'setLoadingPaths')
    }
    [object] getContext_0() {
        return $this.context
        return $null
    }
    [void] setContextFromActivity_1($activity) {
        $this.context = $activity
    }
    [void] setContext_1($aContext) {
        $this.context = $aContext
    }
    [object] getResourceId_1($resource) {
        $value = $this.hashMap.get_1($resource)
        if ((-not [JR]::eq([DebugFactory]::getInstance_0(), [NoDebug]::getInstance_0()))) {
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($resource).append_1([CommonSeps]::getInstance_0().COLON).append_1($value.toString_0()).toString_0(), $this, 'getResourceId')
        }
        return $value
        return $null
    }
    [void] addResource_2($resource, $value) {
        if ((-not [JR]::eq([DebugFactory]::getInstance_0(), [NoDebug]::getInstance_0()))) {
            [PreLogUtil]::put_3([StringMaker]::new().jinit_StringMaker_0().append_1($resource).append_1([CommonSeps]::getInstance_0().COLON).append_1($value.toString_0()).toString_0(), $this, 'addResource')
            if ($this.containsDuplicate_2($resource, $value)) {
                [ForcedLogUtil]::log_2([StringMaker]::new().jinit_StringMaker_0().append_1('Found Duplicate Resource: ').append_1($resource).toString_0(), $this)
            }
        }
        $this.hashMap.put_2($resource, $value)
    }
    [object] containsDuplicate_2($resource, $value) {
        $objectArray = [HashtableUtil]::getInstance_0().getKeysAsArray_1($this.hashMap)
        $index = $objectArray.Length
        for (; ((--$index) -ge 0); ) {
            $integer = $this.hashMap.get_1($objectArray[$index])
            if ((-not [JR]::eq($resource, $objectArray[$index]))) {
                if ((-not [JR]::eq($value, $integer))) {
                    if (($value.intValue_0() -eq $integer.intValue_0())) {
                        return $true
                    }
                }
            }
        }
        return $false
        return $null
    }
    [void] setResources_1($resources_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Resource Loader: ').append_1([JR]::getClass($resources_l).getName_0()).toString_0(), $this, 'setResources')
        $this.resources = $resources_l
    }
    [object] getResourceAsStream_1($resource) {
        $integer = $this.hashMap.get_1($resource)
        $id = $integer.intValue_0()
        $resources_l = ($this.resources)
        $inputStream = $resources_l.openRawResource_1($id)
        if ((-not [JR]::isNull($inputStream))) {
            return $inputStream
        }
        return $inputStream
        return $null
    }
}


