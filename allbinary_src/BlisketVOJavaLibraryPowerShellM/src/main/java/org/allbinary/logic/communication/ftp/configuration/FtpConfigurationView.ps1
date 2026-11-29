# Generated Code Do Not Modify
# package org.allbinary.logic.communication.ftp.configuration

class FtpConfigurationView : JObject {
    static [string] $jinterfaces = ' DomNodeInterface '
    [object] $ftpConfigurationInterface = $null

    [void] initFields_FtpConfigurationView() {
    }
    [object] jinit_FtpConfigurationView_1([object]$node) {
        $this.jinit_JObject_0()
        $this.initFields_FtpConfigurationView()
        $this.setFtpConfigurationInterface_1([FtpConfiguration]::new().jinit_FtpConfiguration_0())
        $chileNodeList = $node.getChildNodes_0()
        $server = [DomNodeHelper]::getTextNodeValue_2([FtpConfigurationData]::SERVER, $chileNodeList)
        $this.getFtpConfigurationInterface_0().setServer_1($server)
        $userName = [DomNodeHelper]::getTextNodeValue_2([FtpConfigurationData]::USERNAME, $chileNodeList)
        $this.getFtpConfigurationInterface_0().setUserName_1($userName)
        $password = [DomNodeHelper]::getTextNodeValue_2([FtpConfigurationData]::PASSWORD, $chileNodeList)
        $this.getFtpConfigurationInterface_0().setPassword_1($password)
        $path = [DomNodeHelper]::getTextNodeValue_2([FtpConfigurationData]::PATH, $chileNodeList)
        $this.getFtpConfigurationInterface_0().setPath_1($path)
        return $this
    }
    [object] jinit_FtpConfigurationView_1([object]$ftpConfigurationInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_FtpConfigurationView()
        $this.setFtpConfigurationInterface_1($ftpConfigurationInterface_l)
        return $this
    }
    [object] toXmlNode_1($document) {
        $ftpConfigurationMapping = [FtpConfigurationMapping]::new().jinit_FtpConfigurationMapping_1($this.getFtpConfigurationInterface_0())
        $hashMap = $ftpConfigurationMapping.toHashMap_0()
        $node = [ModDomHelper]::createNameValueNodes_3($document, [FtpConfigurationData]::NAME, $hashMap)
        return $node
        return $null
    }
    [object] getFtpConfigurationInterface_0() {
        return $this.ftpConfigurationInterface
        return $null
    }
    [void] setFtpConfigurationInterface_1($ftpConfigurationInterface_l) {
        $this.ftpConfigurationInterface = $ftpConfigurationInterface_l
    }
}


