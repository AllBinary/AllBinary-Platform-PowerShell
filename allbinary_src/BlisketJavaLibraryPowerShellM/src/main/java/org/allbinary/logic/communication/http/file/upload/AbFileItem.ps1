# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload

class AbFileItem : JObject {
    static [string] $jinterfaces = ' FileItem '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $name = $null
    [object] $fieldName = $null
    [object] $byteArray = $null

    [void] initFields_AbFileItem() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_AbFileItem_3($name_l, $fieldName_l, $byteArray_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbFileItem()
        $this.name = $name_l
        $this.fieldName = $fieldName_l
        $this.byteArray = $byteArray_l
        return $this
    }
    [object] getInputStream_0() {
        throw [JR]::throwable([IOException]::new().jinit_IOException_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] getContentType_0() {
        return $null
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] isInMemory_0() {
        return $true
        return $null
    }
    [object] getSize_0() {
        return [long]($this.byteArray.Length)
        return $null
    }
    [object] get_0() {
        return $this.byteArray
        return $null
    }
    [object] getString_1($encoding) {
        return [JString]::newString_2($this.byteArray, $encoding)
        return $null
    }
    [object] getString_0() {
        try {
            return [FileItemUtil]::getInstance_0().getString_1($this.byteArray)
        } catch {
            $jcaughtN72058 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72058, [Exception])) {
                $e = $jcaughtN72058
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'getString', $e)
            }
            return [StringUtil]::getInstance_0().EMPTY_STRING
            } else {
                throw $jcaughtN72058
            }
        }
        return $null
    }
    [void] write_1([object]$file) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] write_1([object]$file) {
        throw [JR]::throwable([Exception]::new().jinit_Exception_1($this.commonStrings.NOT_IMPLEMENTED))
    }
    [void] delete_0() {
        [ForcedLogUtil]::log_2($this.commonStrings.NOT_IMPLEMENTED, 'delete()')
    }
    [object] getFieldName_0() {
        return $this.fieldName
        return $null
    }
    [void] setFieldName_1($name_l) {
        $this.fieldName = $name_l
    }
    [object] isFormField_0() {
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($this.fieldName)) {
            return $false
        } else {
            return $true
        }
        return $null
    }
    [void] setFormField_1($state) {
    }
    [object] getOutputStream_0() {
        throw [JR]::throwable([IOException]::new().jinit_IOException_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [object] getHeaders_0() {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_1($this.commonStrings.NOT_IMPLEMENTED))
        return $null
    }
    [void] setHeaders_1($fih) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_1($this.commonStrings.NOT_IMPLEMENTED))
    }
}


