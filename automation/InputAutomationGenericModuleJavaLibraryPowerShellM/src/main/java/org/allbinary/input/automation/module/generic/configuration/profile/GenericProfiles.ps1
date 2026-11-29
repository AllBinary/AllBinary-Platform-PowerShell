# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile

class GenericProfiles : JObject {
    static [string] $jinterfaces = ' DomNodeInterface DomDocumentMappingInterface '
    [object] $logUtil = $null
    [object] $hashMap = $null
    [object] $profilesDefaultListModelHelper = $null
    [object] $fileName = $null
    static [object] $DEFAULT_PROFILES_PATH = './modules/configs/profiles/'
    static [object] $DEFAULT_PROFILE_ACTIONS_PATH = $null
    static [object] $DEFAULT_FILE = $null

    static GenericProfiles() {
        [GenericProfiles]::DEFAULT_PROFILE_ACTIONS_PATH = ([GenericProfiles]::DEFAULT_PROFILES_PATH + 'actions/')
        [GenericProfiles]::DEFAULT_FILE = ([GenericProfiles]::DEFAULT_PROFILES_PATH + 'profiles.xml')
    }

    [void] initFields_GenericProfiles() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_GenericProfiles_1($fileName_l) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfiles()
        $this.fileName = $fileName_l
        $this.profilesDefaultListModelHelper = [DefaultListModelHelper]::new().jinit_DefaultListModelHelper_0()
        $this.hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        if ([File]::new().jinit_File_1($fileName_l).isFile_0()) {
            $bytes = [sbyte[]]::new(100000)
            $idFile = [FileInputStream]::new().jinit_FileInputStream_1($fileName_l)
            $length = $idFile.read_1($bytes)
            $data = [JString]::newString_1($bytes)
            $endIndex = $data.lastIndexOf_1(62)
            $document = [DomDocumentHelper]::create_1($data.substring_2(0, [JR]::i32($endIndex + 1)))
            $nodeList = $document.getElementsByTagName_1([GenericProfilesData]::NAME)
            $this.logUtil.putF_3(('Number Of Profiles Specified: ' + [JR]::str($nodeList.getLength_0())), $this, 'Contructor')
            if ((-not [JR]::isNull($nodeList))) {
                $this.initProfiles_1($nodeList.item_1(0))
            } else {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1(([GenericProfileActionData]::NAME + ' Name Node Node Children')))
            }
            $this.logUtil.putF_3((('Loaded: ' + [JR]::str($this.hashMap.size_0())) + ' Configuration Profile Actions'), $this, 'Contructor')
        } else {
            $this.logUtil.putF_3(('No Generic Profile: ' + $fileName_l), $this, 'Contructor')
        }
        $this.getDefaultListModelHelper_0().initDefaultModelList_0()
        return $this
    }
    [void] initProfiles_1($node) {
        $nodeList = $node.getChildNodes_0()
        $index = 0
        for (; ($index -lt $nodeList.getLength_0()); $index++) {
            $profileNameNode = $nodeList.item_1($index)
            if (($profileNameNode.getNodeName_0().compareTo_1([GenericProfileData]::NAME) -eq 0)) {
                $genericProfile = [GenericProfile]::new().jinit_GenericProfile_1($profileNameNode)
                $this.hashMap.put_2($genericProfile.getName_0(), $genericProfile)
                $this.getDefaultListModelHelper_0().add_1($genericProfile.getName_0())
            }
        }
    }
    [object] getDefaultListModelHelper_0() {
        return $this.profilesDefaultListModelHelper
        return $null
    }
    [object] get_1($name) {
        $genericProfile = $this.hashMap.get_1($name)
        if (([JR]::isNull($genericProfile))) {
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.putF_3(((('No Generic Profile Named: ' + $name) + ' availability was: ') + [JR]::str($this.hashMap)), $this, $commonStrings.GET)
        }
        return $genericProfile
        return $null
    }
    [void] add_1($name) {
        $this.hashMap.put_2($name, [GenericProfile]::new().jinit_GenericProfile_1($name))
        $this.getDefaultListModelHelper_0().add_1($name)
        $this.getDefaultListModelHelper_0().initDefaultModelList_0()
        $this.save_0()
    }
    [void] remove_1($name) {
        $this.hashMap.remove_1($name)
        $this.getDefaultListModelHelper_0().remove_1($name)
        $this.getDefaultListModelHelper_0().initDefaultModelList_0()
        $this.save_0()
    }
    [object] toXmlNode_1($document) {
        $node = $document.createElement_1([GenericProfilesData]::NAME)
        $set = $this.hashMap.keySet_0()
        $nameArray = $set.toArray_0()
        $size = $nameArray.Length
        $index = 0
        for (; ($index -lt $size); $index++) {
            $genericProfile = $this.hashMap.get_1($nameArray[$index])
            $node.appendChild_1($genericProfile.toXmlNode_1($document))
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
    [void] save_0() {
        $idFile = [FileOutputStream]::new().jinit_FileOutputStream_1($this.fileName)
        $idOutData = [DataOutputStream]::new().jinit_DataOutputStream_1($idFile)
        $documentString = [XmlDocumentHelper]::toString_1($this.toXmlDoc_0())
        $idOutData.writeBytes_1($documentString)
    }
}


