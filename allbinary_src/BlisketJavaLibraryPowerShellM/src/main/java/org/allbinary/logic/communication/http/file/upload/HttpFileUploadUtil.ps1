# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload

class HttpFileUploadUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static HttpFileUploadUtil() {
        [HttpFileUploadUtil]::instance = [HttpFileUploadUtil]::new().jinit_HttpFileUploadUtil_0()
    }

    [void] initFields_HttpFileUploadUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [HttpFileUploadUtil]::instance
        return $null
    }
    [object] jinit_HttpFileUploadUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_HttpFileUploadUtil()
        return $this
    }
    [object] isValid_1($anyType) {
        if (((-not [JR]::isNull($anyType)) -and (-not ([JR]::instanceOf($anyType, [JString]))))) {
            if ([JR]::instanceOf($anyType, [FileItem])) {
                return $true
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Object Not Instance Of FileItem but is: ' + [ClassUtil]::viewAll_2($anyType, [CommonSeps]::getInstance_0().NEW_LINE))))
            }
        }
        return $false
        return $null
    }
    static [void] log_1([object]$fileItem) {
        $logUtil_l = [LogUtil]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer.append_1('FileItem Log:')
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Content Type:')
        $stringBuffer.append_1($fileItem.getContentType_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Field Name:')
        $stringBuffer.append_1($fileItem.getFieldName_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Name:')
        $stringBuffer.append_1($fileItem.getName_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Size:')
        $stringBuffer.append_1(' Not Calculated Yet')
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTP)) {
            $logUtil_l.putF_3($stringBuffer.toString_0(), [HttpFileUploadUtil]::getInstance_0(), 'log()')
        }
    }
    static [void] log_1([object]$fileItem) {
        $logUtil_l = [LogUtil]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $stringBuffer.append_1('FileItem Log:')
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Content Type:')
        $stringBuffer.append_1($fileItem.getContentType_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Field Name:')
        $stringBuffer.append_1($fileItem.getFieldName_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Name:')
        $stringBuffer.append_1($fileItem.getName_0())
        $stringBuffer.append_1($commonSeps.NEW_LINE)
        $stringBuffer.append_1('Size:')
        $stringBuffer.appendlong_1([JR]::d2l($fileItem.getSize_0()))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPREQUEST)) {
            $logUtil_l.putF_3($stringBuffer.toString_0(), [HttpFileUploadUtil]::getInstance_0(), 'log()')
        }
    }
}


