# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileActions : JObject {
    static [string] $jinterfaces = ' DomNodeInterface DomDocumentMappingInterface '
    [object] $logUtil = $null
    [object] $commonFileStrings = $null
    [object] $name = $null
    [object] $genericProfileActionsJPanel = $null
    [object] $actionsDefaultListModelHelper = $null
    [object] $hashMap = $null
    static [object] $DEFAULT_PROFILE_ACTIONS_PATH = $null

    static GenericProfileActions() {
        [GenericProfileActions]::DEFAULT_PROFILE_ACTIONS_PATH = ([GenericProfiles]::DEFAULT_PROFILES_PATH + 'actions/')
    }

    [void] initFields_GenericProfileActions() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonFileStrings = [CommonDataFileStrings]::getInstance_0()
    }
    [object] jinit_GenericProfileActions_2($genericProfileActionsJPanel_l, $name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfileActions()
        $this.setName_1($name_l)
        $this.init_1($genericProfileActionsJPanel_l)
        $this.load_0()
        return $this
    }
    [object] jinit_GenericProfileActions_3([object]$genericProfileActionsJPanel_l, [object]$abPath, [string]$name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfileActions()
        $this.setName_1($name_l)
        $this.init_1($genericProfileActionsJPanel_l)
        $this.load_0()
        return $this
    }
    [object] jinit_GenericProfileActions_3([object]$genericProfileActionsJPanel_l, [object]$fileInputStream, [string]$name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfileActions()
        $this.setName_1($name_l)
        $this.init_1($genericProfileActionsJPanel_l)
        $this.fileInit_1($fileInputStream)
        return $this
    }
    [void] init_1($genericProfileActionsJPanel_l) {
        $this.setGenericProfileActionsJPanel_1($genericProfileActionsJPanel_l)
        $this.actionsDefaultListModelHelper = [DefaultListModelHelper]::new().jinit_DefaultListModelHelper_0()
        $this.setHashMap_1([HashMap]::new().jinit_HashMap_0())
    }
    [void] save_0() {
        $idFile = [FileOutputStream]::new().jinit_FileOutputStream_1((([GenericProfileActions]::DEFAULT_PROFILE_ACTIONS_PATH + $this.getName_0()) + $this.commonFileStrings._XML))
        $idOutData = [DataOutputStream]::new().jinit_DataOutputStream_1($idFile)
        $idOutData.writeBytes_1([XmlDocumentHelper]::toString_1($this.toXmlDoc_0()))
    }
    [object] getFile_1($name_l) {
        $fileName = (([GenericProfileActions]::DEFAULT_PROFILE_ACTIONS_PATH + $name_l) + $this.commonFileStrings._XML)
        return [File]::new().jinit_File_1($fileName)
        return $null
    }
    [void] load_0() {
        $file = $this.getFile_1($this.getName_0())
        if ($file.isFile_0()) {
            $idFile = [FileInputStream]::new().jinit_FileInputStream_1($file)
            $this.fileInit_1($idFile)
        } else {
            $this.logUtil.putF_3(('No Profile: ' + [JR]::str($file.getAbsolutePath_0())), $this, 'Contructor')
        }
    }
    [void] fileInit_1($fileInputStream) {
        $bytes = [sbyte[]]::new(100000)
        $length = $fileInputStream.read_1($bytes)
        $data = [JString]::newString_1($bytes)
        $endIndex = $data.lastIndexOf_1(62)
        $document = [DomDocumentHelper]::create_1($data.substring_2(0, [JR]::i32($endIndex + 1)))
        $nameNodeList = $document.getElementsByTagName_1([GenericProfileActionsData]::NAME)
        $this.logUtil.putF_3(('Number Of Profiles Specified: ' + [JR]::str($nameNodeList.getLength_0())), $this, 'Contructor')
        $index = 0
        for (; ($index -lt $nameNodeList.getLength_0()); $index++) {
            $node = $nameNodeList.item_1($index)
            $nodeList = $node.getChildNodes_0()
            if ((-not [JR]::isNull($nodeList))) {
                $this.initActions_1($nodeList)
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(([GenericProfileActionData]::NAME + ' Name Node Node Children')))
            }
        }
        $this.logUtil.putF_3((('Loaded: ' + [JR]::str($this.getHashMap_0().size_0())) + ' Configuration Profile Action(s)'), $this, 'Contructor')
        $this.getDefaultListModelHelper_0().initDefaultModelList_0()
    }
    [void] initActions_1($nodeList) {
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $actionNode = $nodeList.item_1($index)
            if ((-not [JR]::isNull($actionNode))) {
                $genericConfigurationProfileAction = [GenericProfileAction]::new().jinit_GenericProfileAction_2($this.getGenericProfileActionsJPanel_0().getGenericProfileActionJPanel_0(), $actionNode)
                $this.getHashMap_0().put_2($genericConfigurationProfileAction.getName_0(), $genericConfigurationProfileAction)
                $this.getDefaultListModelHelper_0().add_1($genericConfigurationProfileAction.getName_0())
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(([GenericProfileActionData]::NAME + ' Node Null')))
            }
        }
    }
    [object] getDefaultListModelHelper_0() {
        return $this.actionsDefaultListModelHelper
        return $null
    }
    [object] getAction_1($string) {
        return $this.getHashMap_0().get_1($string)
        return $null
    }
    [void] add_1($name_l) {
        $genericProfileAction = [GenericProfileAction]::new().jinit_GenericProfileAction_1($name_l)
        $this.getHashMap_0().put_2($genericProfileAction.getName_0(), $genericProfileAction)
        $this.getDefaultListModelHelper_0().add_1($genericProfileAction.getName_0())
        $this.getDefaultListModelHelper_0().initDefaultModelList_0()
        $this.save_0()
    }
    [void] remove_1($name_l) {
        $this.getHashMap_0().remove_1($name_l)
        $this.getDefaultListModelHelper_0().remove_1($name_l)
        $this.getDefaultListModelHelper_0().initDefaultModelList_0()
        $this.save_0()
    }
    [object] toHashMap_0() {
        $hashMap_l = [StdUtil]::getInstance_0().createHashMap_0()
        $this.logUtil.putF_3(('HashMap: ' + $hashMap_l.toString_0()), $this, 'toHashMap()')
        return $hashMap_l
        return $null
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfileActionsData]::NAME)
        $set = $this.getHashMap_0().keySet_0()
        $actionNameArray = $set.toArray_0()
        $size = $actionNameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $nextActionName = $actionNameArray[$index]
            $nextGenericProfileAction = $this.getAction_1($nextActionName)
            $node.appendChild_1($nextGenericProfileAction.toXmlNode_1($document))
        }
        return $node
        return $null
    }
    [object] toXmlDoc_0() {
        $document = [DomDocumentHelper]::create_0()
        $node = $this.toXmlNode_1($document)
        $document.appendChild_1($node)
        return $document
        return $null
    }
    [object] getGenericProfileActionsJPanel_0() {
        return $this.genericProfileActionsJPanel
        return $null
    }
    [void] setGenericProfileActionsJPanel_1($genericProfileActionsJPanel_l) {
        $this.genericProfileActionsJPanel = $genericProfileActionsJPanel_l
    }
    [object] getHashMap_0() {
        return $this.hashMap
        return $null
    }
    [void] setHashMap_1($hashMap_l) {
        $this.hashMap = $hashMap_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
}


