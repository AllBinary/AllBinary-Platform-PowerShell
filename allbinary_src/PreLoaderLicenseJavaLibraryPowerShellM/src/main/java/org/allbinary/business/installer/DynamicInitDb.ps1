# Generated Code Do Not Modify
# package org.allbinary.business.installer

class DynamicInitDb : InitDb {

    [void] initFields_DynamicInitDb() {
    }
    [object] jinit_DynamicInitDb_1($abeClientInformation) {
        $this.jinit_InitDb_0()
        $this.initFields_DynamicInitDb()
        $this.setHelper_1([InitDbHelperFactory]::getInstance_1($abeClientInformation))
        return $this
    }
    [object] jinit_DynamicInitDb_2($abeClientInformation, $databaseConnectionInfoInterface) {
        $this.jinit_InitDb_0()
        $this.initFields_DynamicInitDb()
        $this.setHelper_1([InitDbHelperFactory]::getInstance_2($abeClientInformation, $databaseConnectionInfoInterface))
        return $this
    }
}


