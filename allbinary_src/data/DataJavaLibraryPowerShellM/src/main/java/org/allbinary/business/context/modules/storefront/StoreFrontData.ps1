# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront

class StoreFrontData : JObject {
    [object] $CANCEL = $null
    [object] $SELECT = $null
    [object] $INSTALL = $null
    [object] $INSTALL_COMPLETE = $null
    [object] $NAME = $null
    [object] $CURRENTHOSTNAME = $null
    [object] $CURRENTHOSTNAMEPATH = $null
    [object] $CURRENTHOMEHOSTNAME = $null
    [object] $CURRENTHOMEHOSTNAMEPATH = $null
    [object] $HOMEHOSTNAME = $null
    [object] $HOMEHOSTNAMEPATH = $null
    [object] $HOSTNAME = $null
    [object] $HOSTNAMEPATH = $null
    [object] $TESTHOMEHOSTNAME = $null
    [object] $TESTHOMEHOSTNAMEPATH = $null
    [object] $TESTHOSTNAME = $null
    [object] $TESTHOSTNAMEPATH = $null
    [object] $IMAGEPATH = $null
    [object] $STATICPATH = $null
    [object] $CATEGORYPATH = $null
    [object] $INVENTORYCONTROL = $null
    [object] $CONFIGURATION = $null
    [object] $SUBSTORES = $null
    [object] $TAGLOCATION = $null
    [object] $PACKAGELOCATION = $null
    [object] $FTP = $null
    [object] $FTPPATH = $null
    [object] $FTPUSERNAME = $null
    [object] $FTPPASSWORD = $null
    [object] $TESTFTP = $null
    [object] $TESTFTPPATH = $null
    [object] $TESTFTPUSERNAME = $null
    [object] $TESTFTPPASSWORD = $null
    [object] $SELECTSTORENAME = $null
    static [object] $instance = $null

    static StoreFrontData() {
        [StoreFrontData]::instance = [StoreFrontData]::new().jinit_StoreFrontData_0()
    }

    [void] initFields_StoreFrontData() {
        $this.CANCEL = 'Cancel Store Front'
        $this.SELECT = 'Select Store Front'
        $this.INSTALL = 'Install Store Front'
        $this.INSTALL_COMPLETE = 'Install Store Front Complete'
        $this.NAME = 'STOREFRONT_NAME'
        $this.CURRENTHOSTNAME = 'STOREFRONT_CURRENTHOSTNAME'
        $this.CURRENTHOSTNAMEPATH = 'STOREFRONT_CURRENTHOSTNAMEPATH'
        $this.CURRENTHOMEHOSTNAME = 'STOREFRONT_CURRENTHOMEHOSTNAME'
        $this.CURRENTHOMEHOSTNAMEPATH = 'STOREFRONT_CURRENTHOMEHOSTNAMEPATH'
        $this.HOMEHOSTNAME = 'STOREFRONT_HOMEHOSTNAME'
        $this.HOMEHOSTNAMEPATH = 'STOREFRONT_HOMEHOSTNAMEPATH'
        $this.HOSTNAME = 'STOREFRONT_HOSTNAME'
        $this.HOSTNAMEPATH = 'STOREFRONT_HOSTNAMEPATH'
        $this.TESTHOMEHOSTNAME = 'STOREFRONT_TESTHOMEHOSTNAME'
        $this.TESTHOMEHOSTNAMEPATH = 'STOREFRONT_TESTHOMEHOSTNAMEPATH'
        $this.TESTHOSTNAME = 'STOREFRONT_TESTHOSTNAME'
        $this.TESTHOSTNAMEPATH = 'STOREFRONT_TESTHOSTNAMEPATH'
        $this.IMAGEPATH = 'STOREFRONT_IMAGEPATH'
        $this.STATICPATH = 'STOREFRONT_STATICPATH'
        $this.CATEGORYPATH = 'STOREFRONT_CATEGORYPATH'
        $this.INVENTORYCONTROL = 'STOREFRONT_INVENTORYCONTROL'
        $this.CONFIGURATION = 'STOREFRONT_CONFIGURATION'
        $this.SUBSTORES = 'STOREFRONT_SUBSTORES'
        $this.TAGLOCATION = 'STOREFRONT_TAGLOCATION'
        $this.PACKAGELOCATION = 'STOREFRONT_PACKAGELOCATION'
        $this.FTP = 'STOREFRONT_FTP'
        $this.FTPPATH = 'STOREFRONT_FTPPATH'
        $this.FTPUSERNAME = 'STOREFRONT_FTPUSERNAME'
        $this.FTPPASSWORD = 'STOREFRONT_FTPPASSWORD'
        $this.TESTFTP = 'STOREFRONT_TESTFTP'
        $this.TESTFTPPATH = 'STOREFRONT_TESTFTPPATH'
        $this.TESTFTPUSERNAME = 'STOREFRONT_TESTFTPUSERNAME'
        $this.TESTFTPPASSWORD = 'STOREFRONT_TESTFTPPASSWORD'
        $this.SELECTSTORENAME = 'STOREFRONT_SELECTSTORENAME'
    }

    [object] jinit_StoreFrontData_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFrontData()
        return $this
    }
    static [object] getInstance_0() {
        return [StoreFrontData]::instance
        return $null
    }
}


