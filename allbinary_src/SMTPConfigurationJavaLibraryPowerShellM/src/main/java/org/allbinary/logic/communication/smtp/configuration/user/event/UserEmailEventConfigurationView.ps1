# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.user.event

class UserEmailEventConfigurationView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $userEmailEventConfigurationInterface = $null

    [void] initFields_UserEmailEventConfigurationView() {
    }
    [object] jinit_UserEmailEventConfigurationView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventConfigurationView()
        $childNodeList = $node.getChildNodes_0()
        $hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $name = [DomNodeHelper]::getTextNodeValue_2([UserEmailEventConfigurationData]::NAME, $childNodeList)
        $hashMap.put_2([UserEmailEventConfigurationData]::NAME, $name)
        $eventListenerClassPath = [DomNodeHelper]::getTextNodeValue_2([UserEmailEventConfigurationData]::LISTENER_CLASSPATH, $childNodeList)
        $hashMap.put_2([UserEmailEventConfigurationData]::LISTENER_CLASSPATH, $eventListenerClassPath)
        $this.setUserEmailEventConfigurationInterface_1([UserEmailEventConfiguration]::new().jinit_UserEmailEventConfiguration_1($hashMap))
        return $this
    }
    [object] jinit_UserEmailEventConfigurationView_1([object]$userEmailEventConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventConfigurationView()
        $this.setUserEmailEventConfigurationInterface_1($userEmailEventConfigurationInterface_l)
        return $this
    }
    [object] toXmlNode_1($document) {
        $userEmailEventConfigurationMapping = [UserEmailEventConfigurationMapping]::new().jinit_UserEmailEventConfigurationMapping_1($this.getUserEmailEventConfigurationInterface_0())
        $hashMap = $userEmailEventConfigurationMapping.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [UserEmailEventConfigurationData]::NAME, $hashMap)
        return $node
        return $null
    }
    [object] getUserEmailEventConfigurationInterface_0() {
        return $this.userEmailEventConfigurationInterface
        return $null
    }
    [void] setUserEmailEventConfigurationInterface_1($userEmailEventConfigurationInterface_l) {
        $this.userEmailEventConfigurationInterface = $userEmailEventConfigurationInterface_l
    }
}


