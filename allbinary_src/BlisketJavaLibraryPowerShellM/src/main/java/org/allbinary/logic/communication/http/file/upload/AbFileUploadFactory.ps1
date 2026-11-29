# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload

class AbFileUploadFactory : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static AbFileUploadFactory() {
        [AbFileUploadFactory]::instance = [AbFileUploadFactory]::new().jinit_AbFileUploadFactory_0()
    }

    [void] initFields_AbFileUploadFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [AbFileUploadFactory]::instance
        return $null
    }
    [object] jinit_AbFileUploadFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_AbFileUploadFactory()
        return $this
    }
    [object] getFileItemStreamList_1($httpServletRequest) {
        try {
            $fileUpload = [AbFileUpload]::new().jinit_AbFileUpload_1([AbFileItemFactory]::new().jinit_AbFileItemFactory_0())
            $iterator = $fileUpload.getItemIterator_1($httpServletRequest)
            $items = [ArrayList]::new().jinit_ArrayList_0()
            while ($iterator.hasNext_0()) {
                $fileItemStream = $iterator.next_0()
                [HttpFileUploadUtil]::log_1($fileItemStream)
                $fileItem = [AbFileItem]::new().jinit_AbFileItem_3($fileItemStream.getName_0(), $fileItemStream.getFieldName_0(), [FileItemUtil]::getInstance_0().getBytes_1($fileItemStream))
                $items.add_1($fileItem)
            }
            return $items
        } catch {
            $jcaughtN77741 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77741, [Exception])) {
                $e = $jcaughtN77741
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPERROR)) {
                $commonStrings = [CommonStrings]::getInstance_0()
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'get()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN77741
            }
        }
        return $null
    }
    [object] getFileItemList_1($httpServletRequest) {
        try {
            $abFileUpload = [AbFileUpload]::new().jinit_AbFileUpload_1([AbFileItemFactory]::new().jinit_AbFileItemFactory_0())
            return $abFileUpload.parseRequest_1($httpServletRequest)
        } catch {
            $jcaughtN78425 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN78425, [Exception])) {
                $e = $jcaughtN78425
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().HTTPERROR)) {
                $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'get()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN78425
            }
        }
        return $null
    }
}


