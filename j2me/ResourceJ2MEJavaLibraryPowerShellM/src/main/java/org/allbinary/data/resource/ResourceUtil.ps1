# Generated Code Do Not Modify
# package org.allbinary.data.resource

class ResourceUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static ResourceUtil() {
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
    [object] getResourceAsStream_1($resource) {
        $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resource)
        if (([JR]::isNull($inputStream))) {
            $inputStream = $this.getResourceAsStreamAtStart_2($resource, 2)
            if (([JR]::isNull($inputStream))) {
                $inputStream = $this.getResourceAsStreamAtStart_2($resource, 1)
                if (([JR]::isNull($inputStream))) {
                    $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
                    $index = $resource.lastIndexOf_1(47)
                    $resourcePath = $resource.substring_1([JR]::i32($index + 1))
                    $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                    if (([JR]::isNull($inputStream))) {
                        $resourcePath = $resource.substring_1($index)
                        $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                        if (([JR]::isNull($inputStream))) {
                            $RES = 'res'
                            $resourcePath = $stringMaker.append_1($RES).append_1($resource.substring_1($index)).toString_0()
                            $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                            if (([JR]::isNull($inputStream))) {
                                $stringMaker.delete_2(0, $stringMaker.length_0())
                                $resourcePath = $stringMaker.append_1('/').append_1($RES).append_1($resource.substring_1($index)).toString_0()
                                $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                                $COLON = [CommonSeps]::getInstance_0().COLON
                                if (([JR]::isNull($inputStream))) {
                                    $stringMaker.delete_2(0, $stringMaker.length_0())
                                    $resourcePath = $stringMaker.append_1($RES).append_1($COLON).append_1($resource.substring_1($index)).toString_0()
                                    $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                                    if (([JR]::isNull($inputStream))) {
                                        $stringMaker.delete_2(0, $stringMaker.length_0())
                                        $resourcePath = $stringMaker.append_1($RES).append_1($COLON).append_1($resource.substring_1([JR]::i32($index + 1))).toString_0()
                                        $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                                        if (([JR]::isNull($inputStream))) {
                                            $RESOURCE_STRING = 'resource'
                                            $stringMaker.delete_2(0, $stringMaker.length_0())
                                            $resourcePath = $stringMaker.append_1($RESOURCE_STRING).append_1($COLON).append_1($resource.substring_1($index)).toString_0()
                                            $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                                            if (([JR]::isNull($inputStream))) {
                                                $stringMaker.delete_2(0, $stringMaker.length_0())
                                                $resourcePath = $stringMaker.append_1($RESOURCE_STRING).append_1($COLON).append_1($resource.substring_1([JR]::i32($index + 1))).toString_0()
                                                $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
                                                if (([JR]::isNull($inputStream))) {
                                                    $stringMaker.delete_2(0, $stringMaker.length_0())
                                                    throw [JR]::throwable([Exception]::new().jinit_Exception_1($stringMaker.append_1('Unable to obtain: ').append_1($resource).toString_0()))
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        return $inputStream
        return $null
    }
    [object] getResourceAsStreamAtStart_2($resource, $startIndex) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $index = $resource.indexOf_1([CommonSeps]::getInstance_0().COLON)
        $resourcePath = $resource.substring_1([JR]::i32($index + $startIndex))
        $inputStream = [JR]::getClass($resource).getResourceAsStream_1($resourcePath)
        if ((-not [JR]::isNull($inputStream))) {
            return $inputStream
        }
        return $inputStream
        return $null
    }
    [void] addResource_2($resource, $value) {
    }
}


