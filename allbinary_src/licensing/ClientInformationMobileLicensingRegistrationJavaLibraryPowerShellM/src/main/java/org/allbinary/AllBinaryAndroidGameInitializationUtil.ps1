# Generated Code Do Not Modify
# package org.allbinary

class AllBinaryAndroidGameInitializationUtil : JObject {

    [void] initFields_AllBinaryAndroidGameInitializationUtil() {
    }

    [object] jinit_AllBinaryAndroidGameInitializationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_AllBinaryAndroidGameInitializationUtil()
        return $this
    }
    static [void] init_0() {
        $resourceUtil = [ResourceUtil]::getInstance_0()
        $androidResources = [AndroidResources]::getInstance_0()
        $licenseInitInfoUtil = [LicenseInitInfoUtil]::getInstance_0()
        $resourceUtil.addResource_2($licenseInitInfoUtil.INITFILENAME, [JInteger]::valueOf_1($androidResources.raw.licenseinitdata))
        $resourceUtil.addResource_2([PartnerIdentifierFileUtil]::getInstance_0().FILE_NAME, [JInteger]::valueOf_1($androidResources.raw.partner))
        $resourceUtil.addResource_2($licenseInitInfoUtil.ABOUT, [JInteger]::valueOf_1($androidResources.raw.about))
    }
}


