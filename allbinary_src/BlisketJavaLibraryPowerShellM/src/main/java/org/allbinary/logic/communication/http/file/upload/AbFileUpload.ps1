# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload

class AbFileUpload : FileUpload {

    [void] initFields_AbFileUpload() {
    }
    [object] jinit_AbFileUpload_1($fileItemFactory) {
        $this.jinit_FileUpload_1($fileItemFactory)
        $this.initFields_AbFileUpload()
        return $this
    }
    [object] getItemIterator_1($request) {
        return ([FileUpload]$this).getItemIterator_1([ServletRequestContext]::new().jinit_ServletRequestContext_1($request))
        return $null
    }
}


