# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload

class FileUploadData : JObject {
    [object] $FILE = $null
    [object] $UPLOAD_TO_FILE_PATH = $null
    [object] $FILE_DATA = $null
    static [object] $instance = $null

    static FileUploadData() {
        [FileUploadData]::instance = [FileUploadData]::new().jinit_FileUploadData_0()
    }

    [void] initFields_FileUploadData() {
        $this.FILE = 'download_file_permissions.xml'
        $this.UPLOAD_TO_FILE_PATH = 'FILE_UPLOAD_UPLOAD_TO_FILE_PATH'
        $this.FILE_DATA = 'FILE_UPLOAD_FILE_DATA'
    }

    [object] jinit_FileUploadData_0() {
        $this.jinit_JObject_0()
        $this.initFields_FileUploadData()
        return $this
    }
    static [object] getInstance_0() {
        return [FileUploadData]::instance
        return $null
    }
}


