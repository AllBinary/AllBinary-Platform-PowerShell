# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request

class MultipartRequestParams : RequestParams {
    [object] $logUtil = $null
    [object] $special = $false

    [void] initFields_MultipartRequestParams() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.special = $false
    }
    [object] jinit_MultipartRequestParams_1([object]$request) {
        $this.jinit_RequestParams_0()
        $this.initFields_MultipartRequestParams()
        $this.processMultipartRequest_1($request)
        return $this
    }
    [object] jinit_MultipartRequestParams_1([object]$pageContext) {
        $this.jinit_RequestParams_0()
        $this.initFields_MultipartRequestParams()
        $this.processMultipartRequest_1($pageContext.getRequest_0())
        return $this
    }
    [void] setSpecial_0() {
        $this.special = $true
    }
    [void] processMultipartRequest_1($request) {
        try {
            $specialRequest = [StdUtil]::getInstance_0().createHashMap_0()
            $multipartRequestList = [AbFileUploadFactory]::getInstance_0().getFileItemStreamList_1($request)
            if ((-not [JR]::isNull($multipartRequestList))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3(('FileItem List Size: ' + [JR]::str($multipartRequestList.size_0())), $this, 'processMultipartRequest()')
                }
                $fileItemArray = $multipartRequestList.toArray_0()
                $size = $fileItemArray.Length
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $fileItem = $fileItemArray[$index]
                    $name = $fileItem.getName_0()
                    if ([StringValidationUtil]::getInstance_0().isEmpty_1($name)) {
                        $specialRequest.put_2($fileItem.getFieldName_0(), $fileItem.getString_0())
                    } else {
                        $specialRequest.put_2($fileItem.getFieldName_0(), $fileItem)
                    }
                }
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                    $this.logUtil.putF_3(('Special Request Data: ' + $specialRequest.toString_0()), $this, 'processMultipartRequest()')
                }
                $this.setSpecial_0()
                $this.setMap_1($specialRequest)
            }
        } catch {
            $jcaughtN78769 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78769, [InvalidContentTypeException])) {
                $e = $jcaughtN78769
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
                $this.logUtil.putF_3('Using Normal RequestParams', $this, 'processMultipartRequest()')
            }
            ([RequestParams]$this).setMap_1($request.getParameterMap_0())
            } elseif ([JR]::instanceOf($jcaughtN78769, [Exception])) {
                $e = $jcaughtN78769
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUESTERROR)) {
                $this.logUtil.putF_3('Should Not Occur', $this, 'processMultipartRequest()')
            }
            ([RequestParams]$this).setMap_1($request.getParameterMap_0())
            } else {
                throw $jcaughtN78769
            }
        }
    }
    [object] toHashMap_0() {
        if ($this.special) {
            return $this.getMap_0()
        } else {
            return ([RequestParams]$this).toHashMap_0()
        }
        return $null
    }
}


