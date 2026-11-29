# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront

class StoreFront : JObject {
    static [string] $jinterfaces = ' StoreFrontInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $directory = $null
    [object] $stringUtil = $null
    [object] $abPathUtil = $null
    [object] $name = $null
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
    [object] $contextConfigurationInterface = $null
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
    [object] $MINCHAR = 0
    [object] $MINSTORENAMELENGTH = 0
    [object] $MAXCHAR = 0
    [object] $EMPTY_STRING = $null
    [object] $ONE_EMPTY_STRING_ARRAY = $null
    static [object] $RESOURCES = $null

    static StoreFront() {
        [StoreFront]::RESOURCES = (' Resources' + [AbPathData]::getInstance_0().SEPARATOR)
    }

    [void] initFields_StoreFront() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.directory = [Directory]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.abPathUtil = [AbPathUtil]::getInstance_0()
        $this.name = $this.stringUtil.EMPTY_STRING
        $this.basketName = $this.stringUtil.EMPTY_STRING
        $this.homeHostName = $this.stringUtil.EMPTY_STRING
        $this.homeHostNamePath = $this.abPathUtil.NO_ABPATH
        $this.hostName = $this.stringUtil.EMPTY_STRING
        $this.hostNamePath = $this.abPathUtil.NO_ABPATH
        $this.testHomeHostName = $this.stringUtil.EMPTY_STRING
        $this.testHomeHostNamePath = $this.abPathUtil.NO_ABPATH
        $this.testHostName = $this.stringUtil.EMPTY_STRING
        $this.testHostNamePath = $this.abPathUtil.NO_ABPATH
        $this.imagePath = $this.abPathUtil.NO_ABPATH
        $this.staticPath = $this.abPathUtil.NO_ABPATH
        $this.categoryPath = $this.abPathUtil.NO_ABPATH
        $this.inventoryControl = $this.stringUtil.EMPTY_STRING
        $this.subStores = $this.stringUtil.EMPTY_STRING
        $this.tagLocation = $this.stringUtil.EMPTY_STRING
        $this.packageLocation = $this.stringUtil.EMPTY_STRING
        $this.ftp = $this.stringUtil.EMPTY_STRING
        $this.ftpPath = $this.abPathUtil.NO_ABPATH
        $this.ftpUserName = $this.stringUtil.EMPTY_STRING
        $this.ftpPassword = $this.stringUtil.EMPTY_STRING
        $this.testFtp = $this.stringUtil.EMPTY_STRING
        $this.testFtpPath = $this.abPathUtil.NO_ABPATH
        $this.testFtpUserName = $this.stringUtil.EMPTY_STRING
        $this.testFtpPassword = $this.stringUtil.EMPTY_STRING
        $this.timeCreated = $this.stringUtil.EMPTY_STRING
        $this.lastModified = $this.stringUtil.EMPTY_STRING
        $this.MINCHAR = 0
        $this.MINSTORENAMELENGTH = 1
        $this.MAXCHAR = 255
        $this.EMPTY_STRING = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.ONE_EMPTY_STRING_ARRAY = [StringUtil]::getInstance_0().ONE_EMPTY_STRING_ARRAY
    }
    [object] jinit_StoreFront_0() {
        $this.jinit_JObject_0()
        $this.initFields_StoreFront()
        $this.contextConfigurationInterface = [ContextConfiguration]::new().jinit_ContextConfiguration_0()
        return $this
    }
    [object] jinit_StoreFront_1([object]$request) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFront()
        $this.getFormData_1([RequestParams]::new().jinit_RequestParams_1($request).toHashMap_0())
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().EMAILLOGGING)) {
            $this.logUtil.putF_3('TWB- needs update for adding and updating context configuration - currently defaults to admin context config', $this, 'StoreFront')
        }
        $this.setContextConfigurationInterface_1([ContextConfigurationInterfaceFactory]::getInstance_0().getInstance_1('Admin'))
        return $this
    }
    [object] jinit_StoreFront_1([object]$hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_StoreFront()
        $this.getFormData_1($hashMap)
        $domDocumentString = $hashMap.get_1([StoreFrontData]::getInstance_0().CONFIGURATION)
        if (([JR]::isNull($domDocumentString))) {
            $document = [DomDocumentHelper]::create_1($domDocumentString)
            $this.setContextConfigurationInterface_1([ContextConfigurationInterfaceFactory]::getInstance_0().getInstance_1($document))
        }
        return $this
    }
    [object] isColumn_1($columnName) {
        if ((($columnName.compareTo_1([StoreFrontData]::getInstance_0().NAME) -eq 0) -or ($columnName.compareTo_1([UserData]::MAINEMAIL) -eq 0))) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] createPath_2($key, $hashMap) {
        return [AbPath]::new().jinit_AbPath_2($this.create_3($this.EMPTY_STRING, $key, $hashMap), [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
    [object] createPath_3($append, $key, $hashMap) {
        return [AbPath]::new().jinit_AbPath_2($this.create_3($append, $key, $hashMap), [StringUtil]::getInstance_0().EMPTY_STRING)
        return $null
    }
    [object] get_2($key, $hashMap) {
        return $this.create_3($this.EMPTY_STRING, $key, $hashMap)
        return $null
    }
    [object] create_3($append, $key, $hashMap) {
        $path = $hashMap.get_1($key)
        if ([StringValidationUtil]::getInstance_0().isEmpty_1($path)) {
            return $this.EMPTY_STRING
        } else {
            if ($this.isColumn_1($path)) {
                return ([JR]::str($hashMap.get_1($path)) + $append)
            } else {
                return $path
            }
        }
        return $null
    }
    [void] getFormData_1($storeHashMap) {
        $storeFrontData = [StoreFrontData]::getInstance_0()
        $this.name = $storeHashMap.get_1($storeFrontData.NAME)
        $this.basketName = $storeHashMap.get_1($storeFrontData.NAME)
        $this.homeHostName = $storeHashMap.get_1($storeFrontData.HOMEHOSTNAME)
        $this.homeHostNamePath = $this.createPath_2($storeFrontData.HOMEHOSTNAMEPATH, $storeHashMap)
        $this.hostName = $storeHashMap.get_1($storeFrontData.HOSTNAME)
        $this.hostNamePath = $this.createPath_2($storeFrontData.HOSTNAMEPATH, $storeHashMap)
        $this.testHomeHostName = $storeHashMap.get_1($storeFrontData.TESTHOMEHOSTNAME)
        $this.testHomeHostNamePath = $this.createPath_2($storeFrontData.TESTHOMEHOSTNAMEPATH, $storeHashMap)
        $this.testHostName = $storeHashMap.get_1($storeFrontData.TESTHOSTNAME)
        $this.testHostNamePath = $this.createPath_2($storeFrontData.TESTHOSTNAMEPATH, $storeHashMap)
        $this.imagePath = $this.createPath_3([StoreFront]::RESOURCES, $storeFrontData.IMAGEPATH, $storeHashMap)
        $this.staticPath = $this.createPath_3((' Products' + [AbPathData]::getInstance_0().SEPARATOR), $storeFrontData.STATICPATH, $storeHashMap)
        $this.categoryPath = $this.createPath_3([StoreFront]::RESOURCES, $storeFrontData.CATEGORYPATH, $storeHashMap)
        $this.inventoryControl = $storeHashMap.get_1($storeFrontData.INVENTORYCONTROL)
        $this.subStores = $storeHashMap.get_1($storeFrontData.SUBSTORES)
        $this.tagLocation = $storeHashMap.get_1($storeFrontData.TAGLOCATION)
        $this.packageLocation = $storeHashMap.get_1($storeFrontData.PACKAGELOCATION)
        $this.ftp = $storeHashMap.get_1($storeFrontData.FTP)
        $this.ftpPath = $this.createPath_2($storeFrontData.FTPPATH, $storeHashMap)
        $this.ftpUserName = $storeHashMap.get_1($storeFrontData.FTPUSERNAME)
        $this.ftpPassword = $storeHashMap.get_1($storeFrontData.FTPPASSWORD)
        $this.testFtp = $storeHashMap.get_1($storeFrontData.TESTFTP)
        $this.testFtpPath = $this.createPath_2($storeFrontData.TESTFTPPATH, $storeHashMap)
        $this.testFtpUserName = $storeHashMap.get_1($storeFrontData.TESTFTPUSERNAME)
        $this.testFtpPassword = $storeHashMap.get_1($storeFrontData.TESTFTPPASSWORD)
        $this.timeCreated = $storeHashMap.get_1([EntryData]::getInstance_0().TIMECREATED)
        $this.lastModified = $storeHashMap.get_1([EntryData]::getInstance_0().LASTMODIFIED)
    }
    [object] isNameValid_0() {
        if ((-not [StringValidationUtil]::getInstance_0().isValidRequired_3($this.name, $this.MINSTORENAMELENGTH, $this.MAXCHAR))) {
            return $false
        } else {
            $isEscapedCharactersContained = $false
            $storeNameEscaped = [StringEscapeUtils]::escapeHtml3_1($this.name)
            if (($this.name.compareTo_1($storeNameEscaped) -ne 0)) {
                $isEscapedCharactersContained = $true
            }
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            $isSpacesContained = $false
            if ($stringValidationUtil.containsSpaces_1($this.name)) {
                $isSpacesContained = $true
            }
            if (($isSpacesContained -or $isEscapedCharactersContained)) {
                $hashMap = [SpecialCharacterUtil]::getHashMap_0()
                $hashMap.put_2([object[]]@(,([CommonSeps]::getInstance_0().SPACE)), $this.ONE_EMPTY_STRING_ARRAY)
                $this.name = [Replace]::new().jinit_Replace_1($hashMap).all_1($this.name)
            }
        }
        return $true
        return $null
    }
    [object] isValid_0() {
        $valid = $true
        $valid = $this.isNameValid_0()
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isValidRequired_3($this.basketName, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.homeHostName, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.homeHostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.hostName, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.hostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHomeHostName, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHomeHostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHostName, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.imagePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.staticPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.categoryPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.inventoryControl, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.subStores, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.tagLocation, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidRequired_3($this.packageLocation, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftp, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftpPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftpUserName, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftpPassword, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtp, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtpPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtpUserName, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtpPassword, $this.MINCHAR, $this.MAXCHAR))) {
            $valid = $false
        }
        if (($valid.booleanValue_0() -eq $true)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] nameValidationInfo_0() {
        $stringValidationUtil = [StringValidationUtil]::getInstance_0()
        if ((-not $stringValidationUtil.isValidRequired_3($this.name, $this.MINCHAR, $this.MAXCHAR))) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1('Name is invalid. Must be < ')
            $stringBuffer.appendint_1($this.MAXCHAR)
            $stringBuffer.append_1(' and > 0 characters.<br>')
            return $stringBuffer.toString_0()
        }
        return $this.EMPTY_STRING
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1($this.nameValidationInfo_0())
            if ((-not $stringValidationUtil.isValidRequired_3($this.basketName, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1('Basket name is invalid. Must be < ')
                $stringBuffer.appendint_1($this.MAXCHAR)
                $stringBuffer.append_1(' and > 0 characters.<br>')
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.homeHostName, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1('Home host name is invalid. Must be < ')
                $stringBuffer.appendint_1($this.MAXCHAR)
                $stringBuffer.append_1(' and > 0 characters.<br>')
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.homeHostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1('Home host name path is invalid. Must be < ')
                $stringBuffer.appendint_1($this.MAXCHAR)
                $stringBuffer.append_1(' and > 0 characters.<br>')
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.hostName, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1('Host name is invalid. Must be < ')
                $stringBuffer.appendint_1($this.MAXCHAR)
                $stringBuffer.append_1(' and > 0 characters.<br>')
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.hostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1('Host name path is invalid. Must be < ')
                $stringBuffer.appendint_1($this.MAXCHAR)
                $stringBuffer.append_1(' and > 0 characters.<br>')
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHomeHostName, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test home host name is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHomeHostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test home host name path is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHostName, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test host name is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testHostNamePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test host name path is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.imagePath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Image path is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.staticPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Static path is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.categoryPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Category path is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.inventoryControl, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Inventory control is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.subStores, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Sub stores is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.tagLocation, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Tag location is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidRequired_3($this.packageLocation, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Package location is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftp, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Ftp is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftpPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Ftp path is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftpUserName, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Ftp username is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.ftpPassword, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Ftp password is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtp, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test ftp is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtpPath.toString_0(), $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test ftp Path is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtpUserName, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test ftp username is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            if ((-not $stringValidationUtil.isValidNotRequired_3($this.testFtpPassword, $this.MINCHAR, $this.MAXCHAR))) {
                $stringBuffer.append_1((('Test ftp password is invalid. Must be < ' + [JR]::str($this.MAXCHAR)) + ' and > 0 characters.<br>'))
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN84149 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84149, [Exception])) {
                $e = $jcaughtN84149
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN84149
            }
        }
        return $null
    }
    [object] getTestHtmlPath_0() {
        return ([URLGLOBALS]::getTestHtmlPath_0() + $this.getCurrentHostNamePath_0())
        return $null
    }
    [object] getCurrentHostName_0() {
        $location = $this.EMPTY_STRING
        if ([URLGLOBALS]::isTestingMode_0()) {
            $location = $this.getTestHostName_0()
        } else {
            $location = $this.getHostName_0()
        }
        return $location
        return $null
    }
    [object] getCurrentHostNamePath_0() {
        $location = $this.EMPTY_STRING
        if ([URLGLOBALS]::isTestingMode_0()) {
            $location = $this.getTestHostNamePath_0()
        } else {
            $location = $this.getHostNamePath_0()
        }
        return $location
        return $null
    }
    [object] getCurrentHomeHostName_0() {
        $location = $this.EMPTY_STRING
        if ([URLGLOBALS]::isTestingMode_0()) {
            $location = $this.getTestHomeHostName_0()
        } else {
            $location = $this.getHomeHostName_0()
        }
        return $location
        return $null
    }
    [object] getCurrentHomeHostNamePath_0() {
        $location = $this.EMPTY_STRING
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
    [object] getBasketName_0() {
        return $this.basketName
        return $null
    }
    [object] getHomeHostName_0() {
        return $this.homeHostName
        return $null
    }
    [object] getHomeHostNamePath_0() {
        return $this.homeHostNamePath.toString_0()
        return $null
    }
    [object] getHostName_0() {
        return $this.hostName
        return $null
    }
    [object] getHostNamePath_0() {
        return $this.hostNamePath.toString_0()
        return $null
    }
    [object] getTestHomeHostName_0() {
        return $this.testHomeHostName
        return $null
    }
    [object] getTestHomeHostNamePath_0() {
        return $this.testHomeHostNamePath.toString_0()
        return $null
    }
    [object] getTestHostName_0() {
        return $this.testHostName
        return $null
    }
    [object] getTestHostNamePath_0() {
        return $this.testHostNamePath.toString_0()
        return $null
    }
    [object] getStaticPath_0() {
        return $this.staticPath.toString_0()
        return $null
    }
    [object] getCategoryPath_0() {
        return $this.categoryPath.toString_0()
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
            $jcaughtN89037 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN89037, [Exception])) {
                $e = $jcaughtN89037
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN89037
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
        return $this.ftpPath.toString_0()
        return $null
    }
    [object] getTestFtpPath_0() {
        return $this.testFtpPath.toString_0()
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
    [void] setName_1($value) {
        $this.name = $value
    }
    [void] setBasketName_1($value) {
        $this.basketName = $value
    }
    [void] setHomeHostName_1($value) {
        $this.homeHostName = $value
    }
    [void] setHomeHostNamePath_1($value) {
        $this.homeHostNamePath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setHostName_1($value) {
        $this.hostName = $value
    }
    [void] setHostNamePath_1($value) {
        $this.hostNamePath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setTestHomeHostName_1($value) {
        $this.testHomeHostName = $value
    }
    [void] setTestHomeHostNamePath_1($value) {
        $this.testHomeHostNamePath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setTestHostName_1($value) {
        $this.testHostName = $value
    }
    [void] setTestHostNamePath_1($value) {
        $this.testHostNamePath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setImagePath_1($value) {
        $this.imagePath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setStaticPath_1($value) {
        $this.staticPath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setCategoryPath_1($value) {
        $this.categoryPath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setSubStores_1($value) {
        $this.subStores = $value
    }
    [void] setTagLocation_1($value) {
        $this.tagLocation = $value
    }
    [void] setPackageLocation_1($value) {
        $this.packageLocation = $value
    }
    [void] setInventoryControl_1($value) {
        $this.inventoryControl = $value
    }
    [void] getPackageLocation_1($value) {
        $this.packageLocation = $value
    }
    [void] setFtp_1($value) {
        $this.ftp = $value
    }
    [void] setFtpUserName_1($value) {
        $this.ftpUserName = $value
    }
    [void] setFtpPassword_1($value) {
        $this.ftpPassword = $value
    }
    [void] setTestFtp_1($value) {
        $this.testFtp = $value
    }
    [void] setTestFtpUserName_1($value) {
        $this.testFtpUserName = $value
    }
    [void] setTestFtpPassword_1($value) {
        $this.testFtpPassword = $value
    }
    [void] setTimeCreated_1($value) {
        $this.timeCreated = $value
    }
    [void] setLastModified_1($value) {
        $this.lastModified = $value
    }
    [void] setFtpPath_1($value) {
        $this.ftpPath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [void] setTestFtpPath_1($value) {
        $this.testFtpPath = [AbPath]::new().jinit_AbPath_2($value, [StringUtil]::getInstance_0().EMPTY_STRING)
    }
    [object] createDirectories_0() {
        $storeAbPath = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getWebappPath_0() + [JR]::str($this.getCurrentHomeHostNamePath_0())), [StringUtil]::getInstance_0().EMPTY_STRING)
        if ((-not $this.directory.create_1($storeAbPath))) {
            return $false
        }
        if ((-not $this.directory.create_1([AbPath]::new().jinit_AbPath_2(($storeAbPath + $this.getCategoryPath_0()), [StringUtil]::getInstance_0().EMPTY_STRING)))) {
            return $false
        }
        if ((-not $this.directory.create_1([AbPath]::new().jinit_AbPath_2(($storeAbPath + $this.getStaticPath_0()), [StringUtil]::getInstance_0().EMPTY_STRING)))) {
            return $false
        }
        return $true
        return $null
    }
    [void] install_2($current, $total) {
        try {
            if ((-not $this.createDirectories_0())) {
                throw [JR]::throwable([Exception]::new().jinit_Exception_1('Unable to create store directories'))
            }
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
            $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().XSLPATH)
            $viewPath = $stringBuffer.toString_0()
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($viewPath)
            $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().INSTALLPATH)
            $fromDirectoryAbPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($viewPath)
            $stringBuffer.append_1('special')
            $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
            $fromSpecialDirectoryAbPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
            $stringBuffer.delete_2(0, $stringBuffer.length_0())
            $stringBuffer.append_1($viewPath)
            $stringBuffer.append_1($this.getName_0())
            $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
            $toDirectoryAbPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
            if (($current -eq 0)) {
                if ((-not $this.directory.create_1($toDirectoryAbPath))) {
                    throw [JR]::throwable([Exception]::new().jinit_Exception_1(('Unable to create store view directory: ' + $toDirectoryAbPath.toString_0())))
                }
            }
            $viewTotal = [JR]::idiv(([JR]::imul($total, 85)), 100)
            $installTotal = [JR]::idiv(([JR]::imul($total, 93)), 100)
            if (($current -lt $viewTotal)) {
                $file = [AbFile]::createAbFileFromAbPath_1($fromSpecialDirectoryAbPath)
                if ($file.isDirectory_0()) {
                    $halfViewTotal = [JR]::idiv($viewTotal, 2)
                    if (($current -lt $halfViewTotal)) {
                        $this.installViews_4($fromSpecialDirectoryAbPath, $toDirectoryAbPath, $current, $halfViewTotal)
                    } elseif (($current -lt $viewTotal)) {
                        $this.installViews_4($fromDirectoryAbPath, $toDirectoryAbPath, [JR]::i32($current - $halfViewTotal), [JR]::i32($viewTotal - $halfViewTotal))
                    }
                } else {
                    $this.installViews_4($fromDirectoryAbPath, $toDirectoryAbPath, $current, $viewTotal)
                }
            } elseif (($current -lt $installTotal)) {
                $this.installResources_3($fromDirectoryAbPath, [JR]::i32($current - $viewTotal), [JR]::i32($installTotal - $viewTotal))
            } else {
                $this.installMedia_3($fromDirectoryAbPath, [JR]::i32($current - $installTotal), [JR]::i32($total - $installTotal))
            }
        } catch {
            $jcaughtN92780 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN92780, [Exception])) {
                $e = $jcaughtN92780
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'install()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN92780
            }
        }
    }
    [void] installViews_4($fromDirectoryAbPath, $toDirectoryAbPath, $current, $total) {
        [FileUtil]::getInstance_0().copyDirectoryPortion_6($fromDirectoryAbPath, $toDirectoryAbPath, $true, $false, $current, $total)
    }
    [void] installResources_3($fromDirectoryAbPath, $current, $total) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($fromDirectoryAbPath.toString_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $stringBuffer.append_1('Resources')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $installCategoryAbPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $stringBuffer.append_1([URLGLOBALS]::getMainPath_0())
        $stringBuffer.append_1($this.getCurrentHomeHostNamePath_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $stringBuffer.append_1($this.getCategoryPath_0())
        $categoryAbPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        [FileUtil]::getInstance_0().copyDirectoryPortion_6($installCategoryAbPath, $categoryAbPath, $true, $false, $current, $total)
    }
    [void] installMedia_3($fromDirectoryAbPath, $current, $total) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($fromDirectoryAbPath.toString_0())
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $stringBuffer.append_1([FREEBLISKET_PATH_GLOBALS]::getInstance_0().TEMPLATEPATH)
        $stringBuffer.append_1('images')
        $stringBuffer.append_1([AbPathData]::getInstance_0().SEPARATOR)
        $viewStoreImagesDirectoryAbPath = [AbPath]::new().jinit_AbPath_2($stringBuffer.toString_0(), [StringUtil]::getInstance_0().EMPTY_STRING)
        $storeAbPath = [AbPath]::new().jinit_AbPath_2(([URLGLOBALS]::getWebappPath_0() + [JR]::str($this.getCurrentHomeHostNamePath_0())), [StringUtil]::getInstance_0().EMPTY_STRING)
        [FileUtil]::getInstance_0().copyDirectoryPortion_6($viewStoreImagesDirectoryAbPath, $storeAbPath, $true, $false, $current, $total)
    }
    [object] toVector_0() {
        $dataVector = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $dataVector.add_1($this.name)
        $dataVector.add_1($this.homeHostName)
        $dataVector.add_1($this.homeHostNamePath.toString_0())
        $dataVector.add_1($this.hostName)
        $dataVector.add_1($this.hostNamePath.toString_0())
        $dataVector.add_1($this.testHomeHostName)
        $dataVector.add_1($this.testHomeHostNamePath.toString_0())
        $dataVector.add_1($this.testHostName)
        $dataVector.add_1($this.testHostNamePath.toString_0())
        $dataVector.add_1($this.imagePath.toString_0())
        $dataVector.add_1($this.staticPath.toString_0())
        $dataVector.add_1($this.categoryPath.toString_0())
        $dataVector.add_1($this.inventoryControl)
        $contextConfigurationDomDocumentMapping = [ContextConfigurationDomDocumentMapping]::new().jinit_ContextConfigurationDomDocumentMapping_1($this.getContextConfigurationInterface_0())
        $dataVector.add_1($contextConfigurationDomDocumentMapping.toDomDocumentString_0())
        $dataVector.add_1($this.subStores)
        $dataVector.add_1($this.tagLocation)
        $dataVector.add_1($this.packageLocation)
        $dataVector.add_1($this.ftp)
        $dataVector.add_1($this.ftpPath.toString_0())
        $dataVector.add_1($this.ftpUserName)
        $dataVector.add_1($this.ftpPassword)
        $dataVector.add_1($this.testFtp)
        $dataVector.add_1($this.testFtpPath.toString_0())
        $dataVector.add_1($this.testFtpUserName)
        $dataVector.add_1($this.testFtpPassword)
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $dataVector.add_1($time)
        $dataVector.add_1($time)
        return $dataVector
        return $null
    }
    [object] toHashMap_0() {
        $storeFrontData = [StoreFrontData]::getInstance_0()
        $dataHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        $dataHashMap.put_2($storeFrontData.NAME, $this.name)
        $dataHashMap.put_2($storeFrontData.HOMEHOSTNAME, $this.homeHostName)
        $dataHashMap.put_2($storeFrontData.HOMEHOSTNAMEPATH, $this.homeHostNamePath.toString_0())
        $dataHashMap.put_2($storeFrontData.HOSTNAME, $this.hostName)
        $dataHashMap.put_2($storeFrontData.HOSTNAMEPATH, $this.hostNamePath.toString_0())
        $dataHashMap.put_2($storeFrontData.TESTHOMEHOSTNAME, $this.testHomeHostName)
        $dataHashMap.put_2($storeFrontData.TESTHOMEHOSTNAMEPATH, $this.testHomeHostNamePath.toString_0())
        $dataHashMap.put_2($storeFrontData.TESTHOSTNAME, $this.testHostName)
        $dataHashMap.put_2($storeFrontData.TESTHOSTNAMEPATH, $this.testHostNamePath.toString_0())
        $dataHashMap.put_2($storeFrontData.IMAGEPATH, $this.imagePath.toString_0())
        $dataHashMap.put_2($storeFrontData.STATICPATH, $this.staticPath.toString_0())
        $dataHashMap.put_2($storeFrontData.CATEGORYPATH, $this.categoryPath.toString_0())
        $dataHashMap.put_2($storeFrontData.INVENTORYCONTROL, $this.inventoryControl)
        $contextConfigurationDomDocumentMapping = [ContextConfigurationDomDocumentMapping]::new().jinit_ContextConfigurationDomDocumentMapping_1($this.getContextConfigurationInterface_0())
        $dataHashMap.put_2($storeFrontData.CONFIGURATION, $contextConfigurationDomDocumentMapping.toDomDocumentString_0())
        $dataHashMap.put_2($storeFrontData.SUBSTORES, $this.subStores)
        $dataHashMap.put_2($storeFrontData.TAGLOCATION, $this.tagLocation)
        $dataHashMap.put_2($storeFrontData.PACKAGELOCATION, $this.packageLocation)
        $dataHashMap.put_2($storeFrontData.FTP, $this.ftp)
        $dataHashMap.put_2($storeFrontData.FTPPATH, $this.ftpPath.toString_0())
        $dataHashMap.put_2($storeFrontData.FTPUSERNAME, $this.ftpUserName)
        $dataHashMap.put_2($storeFrontData.FTPPASSWORD, $this.ftpPassword)
        $dataHashMap.put_2($storeFrontData.TESTFTP, $this.testFtp)
        $dataHashMap.put_2($storeFrontData.TESTFTPPATH, $this.testFtpPath.toString_0())
        $dataHashMap.put_2($storeFrontData.TESTFTPUSERNAME, $this.testFtpUserName)
        $dataHashMap.put_2($storeFrontData.TESTFTPPASSWORD, $this.testFtpPassword)
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $dataHashMap.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        return $dataHashMap
        return $null
    }
    [object] getKey_0() {
        return $this.getName_0()
        return $null
    }
    [object] getContextConfigurationInterface_0() {
        return $this.contextConfigurationInterface
        return $null
    }
    [void] setContextConfigurationInterface_1($contextConfigurationInterface_l) {
        $this.contextConfigurationInterface = $contextConfigurationInterface_l
    }
}


