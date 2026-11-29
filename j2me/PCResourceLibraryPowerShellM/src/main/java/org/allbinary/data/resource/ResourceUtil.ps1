# Generated Code Do Not Modify
# package org.allbinary.data.resource

class ResourceUtil : JObject {
    [object] $logUtil = $null
    [object] $path = $null
    [object] $ext = $null
    static [object] $instance = $null

    static ResourceUtil() {
        [ResourceUtil]::instance = [ResourceUtil]::new().jinit_ResourceUtil_0()
    }

    [void] initFields_ResourceUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.path = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.ext = [StringUtil]::getInstance_0().EMPTY_STRING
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
    [void] setLoadingPaths_2($path_l, $ext_l) {
        $this.path = $path_l
        $this.ext = $ext_l
    }
    [void] setClassLoader_1($classLoader) {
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
        $inputStream = [FileInputStream]::new().jinit_FileInputStream_1([StringMaker]::new().jinit_StringMaker_0().append_1($this.path).append_1($resource).append_1($this.ext).toString_0())
        if ((-not [JR]::isNull($inputStream))) {
            $byteArray = [sbyte[]]::new($inputStream.available_0())
            [StreamUtil]::getInstance_0().getByteArray_3($inputStream, [ByteArrayOutputStream]::new().jinit_ByteArrayOutputStream_0(), $byteArray)
            return [ByteArrayInputStream]::new().jinit_ByteArrayInputStream_1($byteArray)
        }
        return $inputStream
        return $null
    }
    [void] addResource_2($resource, $value) {
    }
}


