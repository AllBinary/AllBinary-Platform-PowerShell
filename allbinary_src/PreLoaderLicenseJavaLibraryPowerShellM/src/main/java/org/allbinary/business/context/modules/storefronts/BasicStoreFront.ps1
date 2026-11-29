# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts

class BasicStoreFront : JObject {
    static [string] $jinterfaces = ' BasicStoreFrontInterface '
    [object] $name = $null
    [object] $userName = $null
    [object] $basketName = $null
    [object] $homeHostName = $null
    [object] $homeHostNamePath = $null
    [object] $hostName = $null
    [object] $hostNamePath = $null
    [object] $testHomeHostName = $null
    [object] $testHomeHostNamePath = $null
    [object] $testHostName = $null
    [object] $testHostNamePath = $null
    [object] $imagePath = $null
    [object] $staticPath = $null
    [object] $categoryPath = $null
    [object] $inventoryControl = $null
    [object] $subStores = $null
    [object] $tagLocation = $null
    [object] $packageLocation = $null
    [object] $ftp = $null
    [object] $ftpPath = $null
    [object] $ftpUserName = $null
    [object] $ftpPassword = $null
    [object] $testFtp = $null
    [object] $testFtpPath = $null
    [object] $testFtpUserName = $null
    [object] $testFtpPassword = $null
    [object] $timeCreated = $null
    [object] $lastModified = $null

    [void] initFields_BasicStoreFront() {
    }
    [object] jinit_BasicStoreFront_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicStoreFront()
        return $this
    }
    [object] jinit_BasicStoreFront_1($storeHashMap) {
        $this.jinit_JObject_0()
        $this.initFields_BasicStoreFront()
        $storeFrontData = [StoreFrontData]::getInstance_0()
        $this.name = $storeHashMap.get_1($storeFrontData.NAME)
        $this.userName = $storeHashMap.get_1([UserData]::USERNAME)
        $this.basketName = $storeHashMap.get_1($storeFrontData.NAME)
        $this.homeHostName = $storeHashMap.get_1($storeFrontData.HOMEHOSTNAME)
        $this.homeHostNamePath = $storeHashMap.get_1($storeFrontData.HOMEHOSTNAMEPATH)
        $this.hostName = $storeHashMap.get_1($storeFrontData.HOSTNAME)
        $this.hostNamePath = $storeHashMap.get_1($storeFrontData.HOSTNAMEPATH)
        $this.testHomeHostName = $storeHashMap.get_1($storeFrontData.TESTHOMEHOSTNAME)
        $this.testHomeHostNamePath = $storeHashMap.get_1($storeFrontData.TESTHOMEHOSTNAMEPATH)
        $this.testHostName = $storeHashMap.get_1($storeFrontData.TESTHOSTNAME)
        $this.testHostNamePath = $storeHashMap.get_1($storeFrontData.TESTHOSTNAMEPATH)
        $this.imagePath = $storeHashMap.get_1($storeFrontData.IMAGEPATH)
        $this.staticPath = $storeHashMap.get_1($storeFrontData.STATICPATH)
        $this.categoryPath = $storeHashMap.get_1($storeFrontData.CATEGORYPATH)
        $this.inventoryControl = $storeHashMap.get_1($storeFrontData.INVENTORYCONTROL)
        $this.subStores = $storeHashMap.get_1($storeFrontData.SUBSTORES)
        $this.tagLocation = $storeHashMap.get_1($storeFrontData.TAGLOCATION)
        $this.packageLocation = $storeHashMap.get_1($storeFrontData.PACKAGELOCATION)
        $this.ftp = $storeHashMap.get_1($storeFrontData.FTP)
        $this.ftpPath = $storeHashMap.get_1($storeFrontData.FTPPATH)
        $this.ftpUserName = $storeHashMap.get_1($storeFrontData.FTPUSERNAME)
        $this.ftpPassword = $storeHashMap.get_1($storeFrontData.FTPPASSWORD)
        $this.testFtp = $storeHashMap.get_1($storeFrontData.TESTFTP)
        $this.testFtpPath = $storeHashMap.get_1($storeFrontData.TESTFTPPATH)
        $this.testFtpUserName = $storeHashMap.get_1($storeFrontData.TESTFTPUSERNAME)
        $this.testFtpPassword = $storeHashMap.get_1($storeFrontData.TESTFTPPASSWORD)
        $this.timeCreated = $storeHashMap.get_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $storeHashMap.get_1([EntryData]::getInstance_0().LASTMODIFIED)
        return $this
    }
    [object] getTestHtmlPath_0() {
        return ([URLGLOBALS]::getTestHtmlPath_0() + $this.getCurrentHostNamePath_0())
        return $null
    }
    [object] getCurrentHostName_0() {
        $location = $null
        if ([URLGLOBALS]::isTestingMode_0()) {
            $location = $this.getTestHostName_0()
        } else {
            $location = $this.getHostName_0()
        }
        return $location
        return $null
    }
    [object] getCurrentHostNamePath_0() {
        $location = $null
        if ([URLGLOBALS]::isTestingMode_0()) {
            $location = $this.getTestHostNamePath_0()
        } else {
            $location = $this.getHostNamePath_0()
        }
        return $location
        return $null
    }
    [object] getCurrentHomeHostName_0() {
        $location = $null
        if ([URLGLOBALS]::isTestingMode_0()) {
            $location = $this.getTestHomeHostName_0()
        } else {
            $location = $this.getHomeHostName_0()
        }
        return $location
        return $null
    }
    [object] getCurrentHomeHostNamePath_0() {
        $location = $null
        if ([URLGLOBALS]::isTestingMode_0()) {
            $location = $this.getTestHomeHostNamePath_0()
        } else {
            $location = $this.getHomeHostNamePath_0()
        }
        return $location
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] getUserName_0() {
        return $this.userName
        return $null
    }
    [object] getBasketName_0() {
        return $this.basketName
        return $null
    }
    [object] getHomeHostName_0() {
        return $this.homeHostName
        return $null
    }
    [object] getHomeHostNamePath_0() {
        return $this.homeHostNamePath
        return $null
    }
    [object] getHostName_0() {
        return $this.hostName
        return $null
    }
    [object] getHostNamePath_0() {
        return $this.hostNamePath
        return $null
    }
    [object] getTestHomeHostName_0() {
        return $this.testHomeHostName
        return $null
    }
    [object] getTestHomeHostNamePath_0() {
        return $this.testHomeHostNamePath
        return $null
    }
    [object] getTestHostName_0() {
        return $this.testHostName
        return $null
    }
    [object] getTestHostNamePath_0() {
        return $this.testHostNamePath
        return $null
    }
    [object] getStaticPath_0() {
        return $this.staticPath
        return $null
    }
    [object] getCategoryPath_0() {
        return $this.categoryPath
        return $null
    }
    [object] getInventoryControl_0() {
        return $this.inventoryControl
        return $null
    }
    [object] getSubStores_0() {
        try {
            $tokenizer = [Tokenizer]::new().jinit_Tokenizer_1([CommonSeps]::getInstance_0().SEMICOLON)
            $subStoreVector = $tokenizer.getTokensFromString_2($this.subStores, [BasicArrayListD]::new().jinit_BasicArrayListD_0())
            return $subStoreVector
        } catch {
            $jcaughtN72315 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN72315, [Exception])) {
                $e = $jcaughtN72315
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN72315
            }
        }
        return $null
    }
    [object] getTagLocation_0() {
        return $this.tagLocation
        return $null
    }
    [object] getPackageLocation_0() {
        return $this.packageLocation
        return $null
    }
    [object] getFtp_0() {
        return $this.ftp
        return $null
    }
    [object] getFtpUserName_0() {
        return $this.ftpUserName
        return $null
    }
    [object] getFtpPassword_0() {
        return $this.ftpPassword
        return $null
    }
    [object] getTestFtp_0() {
        return $this.testFtp
        return $null
    }
    [object] getTestFtpUserName_0() {
        return $this.testFtpUserName
        return $null
    }
    [object] getTestFtpPassword_0() {
        return $this.testFtpPassword
        return $null
    }
    [object] getFtpPath_0() {
        return $this.ftpPath
        return $null
    }
    [object] getTestFtpPath_0() {
        return $this.testFtpPath
        return $null
    }
    [object] getTimeCreated_0() {
        return $this.timeCreated
        return $null
    }
    [object] getLastModified_0() {
        return $this.lastModified
        return $null
    }
}


