# Generated Code Do Not Modify
# package org.allbinary.data.resource

class ResourceUtil : JObject {
    [object] $logUtil = $null
    static [object] $classLoader = $null
    static [object] $instance = $null

    static ResourceUtil() {
        [ResourceUtil]::classLoader = [NullUtil]::getInstance_0().NULL_OBJECT
        [ResourceUtil]::instance = [ResourceUtil]::new().jinit_ResourceUtil_0()
    }

    [void] initFields_ResourceUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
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
    [void] setClassLoader_1($classLoader_l) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Resource Loader: ').append_1([JR]::getClass($classLoader_l).getName_0()).toString_0(), $this, 'setClassLoader')
        [ResourceUtil]::classLoader = $classLoader_l
    }
    [object] getResourceAsStream_1($resource) {
        $inputStream = $this.getResourceAsStreamAtStart_2($resource, 2)
        if (([JR]::isNull($inputStream))) {
            $inputStream = $this.getResourceAsStreamAtStart_2($resource, 1)
            if (([JR]::isNull($inputStream))) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1([StringMaker]::new().jinit_StringMaker_0().append_1('Unable to obtain: ').append_1($resource).toString_0()))
            }
        }
        return $inputStream
        return $null
    }
    [object] getResourceAsStreamAtStart_2($resource, $startIndex) {
        $commonSeps = [CommonSeps]::getInstance_0()
        $index = $resource.indexOf_1($commonSeps.COLON)
        $resourcePath = $resource.substring_1([JR]::i32($index + $startIndex))
        $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
        if ((-not [JR]::isNull($inputStream))) {
            return $inputStream
        }
        $classLoader_l = [ResourceUtil]::classLoader
        $inputStream = $classLoader_l.getResourceAsStream_1($resourcePath)
        if ((-not [JR]::isNull($inputStream))) {
            return $inputStream
        }
        $inputStream = [Thread]::currentThread_0().getContextClassLoader_0().getResourceAsStream_1($resourcePath)
        if ((-not [JR]::isNull($inputStream))) {
            return $inputStream
        }
        return $inputStream
        return $null
    }
    [void] addResource_2($resource, $value) {
    }
}


