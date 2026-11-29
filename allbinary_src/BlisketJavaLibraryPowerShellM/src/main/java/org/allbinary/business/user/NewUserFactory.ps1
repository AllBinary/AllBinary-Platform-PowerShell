# Generated Code Do Not Modify
# package org.allbinary.business.user

class NewUserFactory : JObject {

    [void] initFields_NewUserFactory() {
    }
    [object] jinit_NewUserFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NewUserFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [User]::new().jinit_User_0()
        return $null
    }
    static [object] getInstance_1($transformInfoInterface) {
        $httpTransformInfoInterface = $transformInfoInterface
        $httpServletRequest = $httpTransformInfoInterface.getPageContext_0().getRequest_0()
        $hashMap = [RequestParams]::new().jinit_RequestParams_1($httpServletRequest).toHashMap_0()
        $role = $httpTransformInfoInterface.getPropertiesHashMap_0().get_1([UserRoleData]::NAME.toString_0())
        $hashMap.put_2([UserRoleData]::NAME.toString_0(), $role)
        return [CreateUserFactory]::getInstance_1($hashMap)
        return $null
    }
    static [object] getInstance_2($httpServletRequest, $propertiesHashMap) {
        if ((-not [JR]::isNull($propertiesHashMap))) {
            $requestHashMap = [RequestParams]::new().jinit_RequestParams_1($httpServletRequest).toHashMap_0()
            $roleString = $propertiesHashMap.get_1([UserRoleData]::NAME.toString_0())
            $requestHashMap.put_2([UserRoleData]::NAME.toString_0(), $roleString)
            return [CreateUserFactory]::getInstance_1($requestHashMap)
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Null HashMap'))
        }
        return $null
    }
}


