# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload

class HttpFilePermissions : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $file = $null
    [object] $userRoles = $null

    [void] initFields_HttpFilePermissions() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.userRoles = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_HttpFilePermissions_1($fullPath) {
        $this.jinit_JObject_0()
        $this.initFields_HttpFilePermissions()
        $this.file = [AbFile]::createAbFileFromAbPath_1([AbPath]::new().jinit_AbPath_2($fullPath.toFileSystemString_0(), [FileUploadData]::getInstance_0().FILE))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
            $this.logUtil.putF_3(('Loading Privileges: ' + $fullPath.toFileSystemString_0()), $this, $this.commonStrings.CONSTRUCTOR)
        }
        if ($this.isFile_0()) {
            $this.userRoles.add_1([BasicUserRoleFactory]::getInstance_0().ADMINISTRATOR)
        }
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
            $this.logUtil.putF_3(('User Roles: ' + [JR]::str($this.userRoles)), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] isFile_0() {
        return $this.file.isFile_0()
        return $null
    }
    [object] getUserRoles_0() {
        return $this.userRoles
        return $null
    }
}


