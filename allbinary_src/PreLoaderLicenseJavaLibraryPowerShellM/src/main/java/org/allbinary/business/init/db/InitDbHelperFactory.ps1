# Generated Code Do Not Modify
# package org.allbinary.business.init.db

class InitDbHelperFactory : JObject {
    static [object] $CLASSNAME = 'org.allbinary.business.installer.InitDbCrypted'

    [void] initFields_InitDbHelperFactory() {
    }
    [object] jinit_InitDbHelperFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InitDbHelperFactory()
        return $this
    }
    static [object] getInstance_2($abeClientInformation, $databaseConnectionInfoInterface) {
        $params = [object[]]::new(1)
        $classes = [object[]]::new(1)
        $classes[0] = [DatabaseConnectionInfoInterface]
        $params[0] = $databaseConnectionInfoInterface
        $anyType = [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, [InitDbHelperFactory]::CLASSNAME, $classes, $params)
        return $anyType
        return $null
    }
    static [object] getInstance_1($abeClientInformation) {
        $anyType = [AbeFactory]::getInstance_0().getInstance_4($abeClientInformation, [InitDbHelperFactory]::CLASSNAME, $null, $null)
        return $anyType
        return $null
    }
}


