# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.event

class UserEmailEventNameData : JObject {
    [object] $eventNameId = 0
    [object] $eventHandlerName = $null
    static [object] $userNameEvenNameHashMap = $null
    static [object] $nextId = 0
    static [object] $INSTALLER = $null
    static [object] $EXCEPTION = $null
    static [object] $LOGGEDEXCEPTION = $null
    static [object] $ERROR = $null
    static [object] $OUTOFMEMORY = $null
    static [object] $ADMINGENERATINGSTATICPAGES = $null
    static [object] $STOREERROROCCURRED = $null
    static [object] $STOREOUTOFMEMORY = $null
    static [object] $STORECREATED = $null
    static [object] $STOREOPENED = $null
    static [object] $STORECLOSED = $null
    static [object] $STOREGENERATINGSTATICPAGES = $null
    static [object] $PRODUCTISOUT = $null
    static [object] $PRODUCTISAVAILABLE = $null
    static [object] $PRODUCTISOLD = $null
    static [object] $PRODUCTISONSALE = $null
    static [object] $PRODUCTSALEISOVER = $null
    static [object] $ORDERPREPROCESSING = $null
    static [object] $ORDERPROCESSING = $null
    static [object] $ORDERCANCELLED = $null
    static [object] $ORDERPARTIALLYSHIPPED = $null
    static [object] $ORDERSHIPPED = $null
    static [object] $QUOTEREQUEST = $null
    static [object] $NEWPASSWORD = $null

    static UserEmailEventNameData() {
        [UserEmailEventNameData]::userNameEvenNameHashMap = [StdUtil]::getInstance_0().createHashMap_0()
        [UserEmailEventNameData]::INSTALLER = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Installer')
        [UserEmailEventNameData]::EXCEPTION = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Exception')
        [UserEmailEventNameData]::LOGGEDEXCEPTION = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Logged Exception')
        [UserEmailEventNameData]::ERROR = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Error')
        [UserEmailEventNameData]::OUTOFMEMORY = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Out Of Memory Error')
        [UserEmailEventNameData]::ADMINGENERATINGSTATICPAGES = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Admin Generating Static Pages')
        [UserEmailEventNameData]::STOREERROROCCURRED = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Store Error Occurred')
        [UserEmailEventNameData]::STOREOUTOFMEMORY = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Store Out Of Memory Error')
        [UserEmailEventNameData]::STORECREATED = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Store Created')
        [UserEmailEventNameData]::STOREOPENED = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Store Opened')
        [UserEmailEventNameData]::STORECLOSED = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Store Closed')
        [UserEmailEventNameData]::STOREGENERATINGSTATICPAGES = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Store Generating Static Pages')
        [UserEmailEventNameData]::PRODUCTISOUT = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Product Is Out')
        [UserEmailEventNameData]::PRODUCTISAVAILABLE = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Product Is Available')
        [UserEmailEventNameData]::PRODUCTISOLD = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Product Is Old')
        [UserEmailEventNameData]::PRODUCTISONSALE = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Product Is On Sale')
        [UserEmailEventNameData]::PRODUCTSALEISOVER = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Product Sale Is Over')
        [UserEmailEventNameData]::ORDERPREPROCESSING = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1([OrderHistoryData]::PREPROCESSING)
        [UserEmailEventNameData]::ORDERPROCESSING = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1([OrderHistoryData]::PROCESSING)
        [UserEmailEventNameData]::ORDERCANCELLED = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1([OrderHistoryData]::CANCELLED)
        [UserEmailEventNameData]::ORDERPARTIALLYSHIPPED = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1([OrderHistoryData]::PARTIALLYSHIPPED)
        [UserEmailEventNameData]::ORDERSHIPPED = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1([OrderHistoryData]::SHIPPED)
        [UserEmailEventNameData]::QUOTEREQUEST = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('Quote Request')
        [UserEmailEventNameData]::NEWPASSWORD = [UserEmailEventNameData]::new().jinit_UserEmailEventNameData_1('New Password')
    }

    [void] initFields_UserEmailEventNameData() {
    }
    [object] jinit_UserEmailEventNameData_1($eventHandlerName_l) {
        $this.jinit_JObject_0()
        $this.initFields_UserEmailEventNameData()
        $this.eventHandlerName = $eventHandlerName_l
        $this.initNextId_0()
        [UserEmailEventNameData]::userNameEvenNameHashMap.put_2($this.eventHandlerName, $this)
        return $this
    }
    [void] initNextId_0() {
        $this.eventNameId = [UserEmailEventNameData]::nextId
        [UserEmailEventNameData]::nextId++
    }
    [object] isEvent_1($userEmailEventNameString) {
        return [UserEmailEventNameData]::userNameEvenNameHashMap.containsKey_1($userEmailEventNameString)
        return $null
    }
    static [object] getInstance_1($userEmailEventNameString) {
        $userEmailEventNameData = [UserEmailEventNameData]::userNameEvenNameHashMap.get_1($userEmailEventNameString)
        if (([JR]::isNull($userEmailEventNameData))) {
            throw [JR]::throwable([Exception]::new().jinit_Exception_0())
        } else {
            return $userEmailEventNameData
        }
        return $null
    }
    [object] toString_0() {
        return $this.eventHandlerName
        return $null
    }
}


