# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request.session

class WeblisketSession : JObject {
    static [string] $jinterfaces = ' WeblisketSessionInterface '
    [object] $session = $null

    [void] initFields_WeblisketSession() {
    }
    [object] jinit_WeblisketSession_2([object]$hashMap, [object]$pageContext) {
        $this.jinit_WeblisketSession_2($hashMap, $pageContext.getRequest_0())
        return $this
    }
    [object] jinit_WeblisketSession_2([object]$hashMap, [object]$httpServletRequest) {
        $this.jinit_JObject_0()
        $this.initFields_WeblisketSession()
        $propertiesHashMap = $hashMap
        $request = $httpServletRequest
        $this.session = $request.getSession_1($true)
        if (([JR]::isNull($this.getStoreName_0()))) {
            $this.setStoreName_1($propertiesHashMap.get_1([StoreFrontData]::getInstance_0().NAME))
        }
        return $this
    }
    [object] getId_0() {
        return $this.session.getId_0()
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
    [void] setRole_1($aRole) {
        $this.session.setAttribute_2([UserRoleData]::NAME.toString_0(), $aRole)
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
    [object] getRole_0() {
        $userRole = $this.session.getAttribute_1([UserRoleData]::NAME.toString_0())
        if ((-not [JR]::isNull($userRole))) {
            return [UserRoleB]::getRole_1($userRole.getBasicUserRole_0().getRole_0())
        } else {
            return $null
        }
        return $null
    }
    [object] getOrder_0() {
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getStoreName_0())
        $basketName = $storeFrontInterface.getBasketName_0()
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($basketName))) {
            $orderInterface = $this.session.getAttribute_1($basketName)
            if (([JR]::isNull($orderInterface))) {
                $orderInterface = [Order]::new().jinit_Order_1([Basket]::new().jinit_Basket_0())
            }
            $this.session.setAttribute_2($basketName, $orderInterface)
            return $orderInterface
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Basket Name Not Found'))
        }
        return $null
    }
    [void] setAuthenticated_1($value) {
        $this.session.setAttribute_2([WeblisketSessionData]::AUTHENTICATED, [BooleanFactory]::getInstance_0().FALSE_STRING)
    }
    [void] clear_0() {
        $this.session.removeAttribute_1([WeblisketSessionData]::AUTHENTICATED)
        $this.session.removeAttribute_1([WeblisketSessionData]::TIMEOUT)
        $this.session.removeAttribute_1([UserRoleData]::NAME.toString_0())
        $this.session.removeAttribute_1([UserData]::USERNAME)
    }
    [object] getCreationTime_0() {
        return $this.session.getCreationTime_0()
        return $null
    }
    [object] getLastAccessedTime_0() {
        return $this.session.getLastAccessedTime_0()
        return $null
    }
    [void] removeBasket_0() {
        $storeFrontInterface = [StoreFrontFactory]::getInstance_1($this.getStoreName_0())
        $basketName = $storeFrontInterface.getBasketName_0()
        if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($basketName))) {
            $this.session.removeAttribute_1($basketName)
        }
    }
}


