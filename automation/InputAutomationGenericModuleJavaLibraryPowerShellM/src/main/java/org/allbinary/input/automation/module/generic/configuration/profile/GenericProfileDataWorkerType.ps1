# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile

class GenericProfileDataWorkerType : JObject {
    static [string] $jinterfaces = ' GenericProfileDataWorkerTypeInterface '
    [object] $name = $null
    static [object] $hashMap = $null
    static [object] $SAVED_CAPTURE = $null
    static [object] $SCREEN_CAPTURE = $null
    static [object] $COMPARISON = $null
    static [object] $MOTION = $null

    static GenericProfileDataWorkerType() {
        [GenericProfileDataWorkerType]::hashMap = [StdUtil]::getInstance_0().createHashMap_0()
        [GenericProfileDataWorkerType]::SAVED_CAPTURE = [SavedCaptureGenericProfileDataWorkerType]::SAVED_CAPTURE
        [GenericProfileDataWorkerType]::SCREEN_CAPTURE = [GenericProfileDataWorkerType]::new().jinit_GenericProfileDataWorkerType_1(('Screen ' + [InputImageType]::CAPTURE.getName_0()))
        [GenericProfileDataWorkerType]::COMPARISON = [GenericProfileDataWorkerType]::new().jinit_GenericProfileDataWorkerType_1([InputImageType]::COMPARISON.getName_0())
        [GenericProfileDataWorkerType]::MOTION = [GenericProfileDataWorkerType]::new().jinit_GenericProfileDataWorkerType_1([InputImageType]::MOTION.getName_0())
    }

    [void] initFields_GenericProfileDataWorkerType() {
    }
    [object] jinit_GenericProfileDataWorkerType_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_GenericProfileDataWorkerType()
        $this.setName_1($name_l)
        [GenericProfileDataWorkerType]::hashMap.put_2($this.getName_0(), $this)
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] toXmlNode_1($document) {
        $node = [ModDomHelper]::createTextNode_3($document, [GenericProfileDataWorkerData]::NAME, $this.name)
        return $node
        return $null
    }
    [object] toString_0() {
        return ('GenericProfileDataWorkerType: ' + $this.getName_0())
        return $null
    }
    static [object] getInstance_1($node) {
        $name_l = [DomNodeHelper]::getTextNodeValue_1($node)
        return [GenericProfileDataWorkerType]::hashMap.get_1($name_l)
        return $null
    }
}


