# Generated Code Do Not Modify
# package org.allbinary.logic.system

class SoftwareInformation : JObject {
    [object] $name = $null
    [object] $shortName = $null
    [object] $version = $null

    [void] initFields_SoftwareInformation() {
    }
    [object] jinit_SoftwareInformation_3($name_l, $version_l, $shortName_l) {
        $this.jinit_JObject_0()
        $this.initFields_SoftwareInformation()
        $this.name = $name_l
        $this.version = $version_l
        $this.shortName = [StringMaker]::new().jinit_StringMaker_0().append_1($shortName_l).append_1([KotlinUtil]::getShortName_0()).toString_0()
        return $this
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getVersion_0() {
        return $this.version
        return $null
    }
    [object] toShortString_0() {
        return $this.shortName
        return $null
    }
    [object] toString_0() {
        $NAME_l = 'Name: '
        $VERSION_l = 'Version: '
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($NAME_l)
        $stringBuffer.append_1($this.getName_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1($VERSION_l)
        $stringBuffer.append_1($this.getVersion_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


