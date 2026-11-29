# Generated Code Do Not Modify
# package org.allbinary.business.user

class CreateUserFactory : JObject {

    [void] initFields_CreateUserFactory() {
    }
    [object] jinit_CreateUserFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CreateUserFactory()
        return $this
    }
    static [object] getInstance_1($hashMap) {
        if ((-not [JR]::isNull($hashMap))) {
            $roleString = $hashMap.get_1([UserRoleData]::NAME.toString_0())
            if ((-not [StringValidationUtil]::getInstance_0().isEmpty_1($roleString))) {
                $role = [UserRoleB]::getRole_1($roleString)
                return $role.getUserFactory_0().getInstance_1($hashMap)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('No Role Specified'))
            }
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1('Null HashMap'))
        }
        return $null
    }
}


