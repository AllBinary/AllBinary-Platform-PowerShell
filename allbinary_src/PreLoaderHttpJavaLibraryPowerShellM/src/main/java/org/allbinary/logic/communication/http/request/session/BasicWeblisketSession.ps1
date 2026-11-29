# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request.session

class BasicWeblisketSession : JObject {
    [object] $session = $null
    [object] $pageContext = $null

    [void] initFields_BasicWeblisketSession() {
    }
    [object] jinit_BasicWeblisketSession_1($pageContext_l) {
        $this.jinit_JObject_0()
        $this.initFields_BasicWeblisketSession()
        $this.pageContext = $pageContext_l
        $request = $pageContext_l.getRequest_0()
        $this.session = $request.getSession_1($true)
        return $this
    }
    [void] setRole_1($aRole) {
        $this.session.setAttribute_2([BasicUserRoleData]::NAME.toString_0(), $aRole)
    }
    [object] getRole_0() {
        return $this.session.getAttribute_1([BasicUserRoleData]::NAME.toString_0())
        return $null
    }
    [void] setPassword_1($password) {
        $this.session.setAttribute_2([UserData]::PASSWORD, $password)
    }
    [void] setUserName_1($userName) {
        $this.session.setAttribute_2([UserData]::USERNAME, $userName)
    }
    [void] setPaymentMethod_1($value) {
        $this.session.setAttribute_2([PaymentGatewayData]::NAME.toString_0(), $value)
    }
    [void] setAuthenticated_0() {
        $this.session.setAttribute_2([WeblisketSessionData]::AUTHENTICATED, [BooleanFactory]::getInstance_0().TRUE_STRING)
    }
    [void] setAttempts_1($value) {
        $this.session.setAttribute_2([WeblisketSessionData]::ATTEMPTS, $value)
    }
    [void] setTimeout_1($value) {
        $this.session.setAttribute_2([WeblisketSessionData]::TIMEOUT, $value)
    }
    [void] setStoreName_1($value) {
        $this.session.setAttribute_2([StoreFrontData]::getInstance_0().NAME, $value)
    }
    [object] getWebAppPath_0() {
        return $this.session.getAttribute_1([GLOBALS2]::WEBAPPPATH)
        return $null
    }
    [object] getUserName_0() {
        return $this.session.getAttribute_1([UserData]::USERNAME)
        return $null
    }
    [object] getPassword_0() {
        return $this.session.getAttribute_1([UserData]::PASSWORD)
        return $null
    }
    [object] getPaymentMethod_0() {
        return $this.session.getAttribute_1([PaymentGatewayData]::NAME.toString_0())
        return $null
    }
    [object] getAuthentication_0() {
        return $this.session.getAttribute_1([WeblisketSessionData]::AUTHENTICATED)
        return $null
    }
    [object] getAttempts_0() {
        return $this.session.getAttribute_1([WeblisketSessionData]::ATTEMPTS)
        return $null
    }
    [object] getTimeout_0() {
        return $this.session.getAttribute_1([WeblisketSessionData]::TIMEOUT)
        return $null
    }
    [object] getStoreName_0() {
        return $this.session.getAttribute_1([StoreFrontData]::getInstance_0().NAME)
        return $null
    }
    [void] setAuthenticated_1($value) {
        $this.session.setAttribute_2([WeblisketSessionData]::AUTHENTICATED, [BooleanFactory]::getInstance_0().FALSE_STRING)
    }
    [void] clear_0() {
        $this.session.removeAttribute_1([WeblisketSessionData]::AUTHENTICATED)
        $this.session.removeAttribute_1([WeblisketSessionData]::TIMEOUT)
        $this.session.removeAttribute_1([BasicUserRoleData]::NAME.toString_0())
        $this.session.removeAttribute_1([UserData]::USERNAME)
    }
    [object] getCreationTime_0() {
        return $this.session.getCreationTime_0()
        return $null
    }
    [object] getLastAccessedTime_0() {
        $lastAccessedTime = $this.session.getLastAccessedTime_0()
        return $lastAccessedTime
        return $null
    }
}


