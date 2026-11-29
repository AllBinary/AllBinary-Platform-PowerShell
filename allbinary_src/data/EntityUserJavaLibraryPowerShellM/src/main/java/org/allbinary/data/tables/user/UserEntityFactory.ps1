# Generated Code Do Not Modify
# package org.allbinary.data.tables.user

class UserEntityFactory : JObject {

    [void] initFields_UserEntityFactory() {
    }
    [object] jinit_UserEntityFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserEntityFactory()
        return $this
    }
    static [object] getInstance_0() {
        $logUtil = [LogUtil]::getInstance_0()
        try {
            return [UserEntity]::new().jinit_UserEntity_0()
        } catch {
            $jcaughtN71480 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN71480, [Exception])) {
                $e = $jcaughtN71480
            $commonStrings = [CommonStrings]::getInstance_0()
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.EXCEPTION, 'UserEntityFactory', $commonStrings.GET_INSTANCE, $e)
            }
            return $null
            } else {
                throw $jcaughtN71480
            }
        }
        return $null
    }
}


