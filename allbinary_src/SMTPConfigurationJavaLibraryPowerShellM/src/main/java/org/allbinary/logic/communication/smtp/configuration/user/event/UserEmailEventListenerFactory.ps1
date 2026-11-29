# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventListenerFactory : JObject {

    [void] initFields_UserEmailEventListenerFactory() {
    }
    [object] jinit_UserEmailEventListenerFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventListenerFactory()
        return $this
    }
    static [object] getInstance_3($abeClientInformation, $userEmailEventConfigurationInterface, $userInterface) {
        $params = [object[]]::new(1)
        $classes = [object[]]::new(1)
        $classes[0] = [UserInterface]
        $params[0] = $userInterface
        return [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, $userEmailEventConfigurationInterface.getEventListenerClassPath_0(), $classes, $params)
        return $null
    }
}


