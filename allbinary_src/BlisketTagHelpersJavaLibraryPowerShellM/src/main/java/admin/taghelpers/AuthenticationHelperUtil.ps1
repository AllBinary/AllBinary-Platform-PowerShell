# Generated Code Do Not Modify
# package admin.taghelpers

class AuthenticationHelperUtil : JObject {
    [object] $logUtil = $null
    static [object] $instance = $null

    static AuthenticationHelperUtil() {
        [AuthenticationHelperUtil]::instance = [AuthenticationHelperUtil]::new().jinit_AuthenticationHelperUtil_0()
    }

    [void] initFields_AuthenticationHelperUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_AuthenticationHelperUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AuthenticationHelperUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [AuthenticationHelperUtil]::instance
        return $null
    }
    [object] isAuthorized_2($authenticationHelper, $filePath) {
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
            $this.logUtil.putF_3(([CommonLabels]::getInstance_0().START + $filePath), $this, 'isAuthorized()')
        }
        $endIndex = [HttpRequestUtil]::getInstance_0().getLastSeparatorIndex_1($filePath)
        $fullPath = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getWebappPath_0() + $filePath.substring_2(0, $endIndex)), [StringUtil]::getInstance_0().EMPTY_STRING)
        $downloadFilePermissions = [HttpFilePermissions]::new().jinit_HttpFilePermissions_1($fullPath)
        $userRoles = $downloadFilePermissions.getUserRoles_0()
        $userRole = $authenticationHelper.getRole_0()
        $basicUserRole = $userRole.getBasicUserRole_0()
        if ($userRoles.contains_1($basicUserRole)) {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3('Authorized', $this, 'isAuthorized()')
            }
            return $true
        } else {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.putF_3(('Not Authorized: ' + $basicUserRole.toString_0()), $this, 'isAuthorized()')
            }
            return $false
        }
        return $null
    }
}


