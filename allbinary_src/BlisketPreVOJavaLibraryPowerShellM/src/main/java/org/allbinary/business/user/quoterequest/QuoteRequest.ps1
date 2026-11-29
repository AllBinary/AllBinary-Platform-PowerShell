# Generated Code Do Not Modify
# package org.allbinary.business.user.quoterequest

class QuoteRequest : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $id = $null
    [object] $userName = $null
    [object] $projectInfo = $null
    [object] $userComments = $null
    [object] $budget = $null
    [object] $timeFrame = $null
    [object] $comments = $null

    [void] initFields_QuoteRequest() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_QuoteRequest_2($userName_l, $request) {
        $this.jinit_JObject_0()
        $this.initFields_QuoteRequest()
        $quoteRequestData = [QuoteRequestData]::getInstance_0()
        $this.id = [QuoteRequestIdGenerator]::new().jinit_QuoteRequestIdGenerator_0().getNext_0()
        $this.setUserName_1($userName_l)
        $this.setProjectInfo_1($request.getParameter_1($quoteRequestData.PROJECT_INFO))
        $this.setUserComments_1($request.getParameter_1($quoteRequestData.CUSTOMER_COMMENTS))
        $this.setBudget_1($request.getParameter_1($quoteRequestData.BUDGET))
        $this.setTimeFrame_1($request.getParameter_1($quoteRequestData.TIMEFRAME))
        $this.setComments_1($request.getParameter_1($quoteRequestData.COMMENTS))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
            $this.logUtil.putF_3(('Created with: ' + [JR]::str($this.toHashMap_0())), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] jinit_QuoteRequest_1($hashMap) {
        $this.jinit_JObject_0()
        $this.initFields_QuoteRequest()
        $quoteRequestData = [QuoteRequestData]::getInstance_0()
        $this.id = $hashMap.get_1($quoteRequestData.ID)
        $this.setUserName_1($hashMap.get_1([UserData]::USERNAME))
        $this.setProjectInfo_1($hashMap.get_1($quoteRequestData.PROJECT_INFO))
        $this.setUserComments_1($hashMap.get_1($quoteRequestData.CUSTOMER_COMMENTS))
        $this.setBudget_1($hashMap.get_1($quoteRequestData.BUDGET))
        $this.setTimeFrame_1($hashMap.get_1($quoteRequestData.TIMEFRAME))
        $this.setComments_1($hashMap.get_1($quoteRequestData.COMMENTS))
        if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPER)) {
            $this.logUtil.putF_3(('Created with: ' + [JR]::str($this.toHashMap_0())), $this, $this.commonStrings.CONSTRUCTOR)
        }
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if (((([JR]::isNull($this.userName)) -or ($this.userName.length_0() -lt 4)) -or ($this.userName.length_0() -gt 250))) {
                $valid = $false
            }
            if (((([JR]::isNull($this.projectInfo)) -or ($this.projectInfo.length_0() -lt 0)) -or ($this.projectInfo.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $valid = $false
            }
            if (((([JR]::isNull($this.userComments)) -or ($this.userComments.length_0() -lt 0)) -or ($this.userComments.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $valid = $false
            }
            if (((([JR]::isNull($this.budget)) -or ($this.budget.length_0() -lt 0)) -or ($this.budget.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $valid = $false
            }
            if (((([JR]::isNull($this.timeFrame)) -or ($this.timeFrame.length_0() -lt 0)) -or ($this.timeFrame.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $valid = $false
            }
            if (((([JR]::isNull($this.comments)) -or ($this.comments.length_0() -lt 0)) -or ($this.comments.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $valid = $false
            }
            return $valid
        } catch {
            $jcaughtN73665 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN73665, [Exception])) {
                $e = $jcaughtN73665
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN73665
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (((([JR]::isNull($this.userName)) -or ($this.userName.length_0() -lt 4)) -or ($this.userName.length_0() -gt 250))) {
                $stringBuffer.append_1('Please enter a User Name with more than 4 characters.<br>')
            }
            if (((([JR]::isNull($this.projectInfo)) -or ($this.projectInfo.length_0() -lt 0)) -or ($this.projectInfo.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $stringBuffer.append_1((('Please enter Project Info with less than ' + [JR]::str([AbSqlData]::MAXBLOB)) + ' characters.<br>'))
            }
            if (((([JR]::isNull($this.userComments)) -or ($this.userComments.length_0() -lt 0)) -or ($this.userComments.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $stringBuffer.append_1((('Please enter User Comments with less than ' + [JR]::str([AbSqlData]::MAXBLOB)) + ' characters.<br>'))
            }
            if (((([JR]::isNull($this.budget)) -or ($this.budget.length_0() -lt 0)) -or ($this.budget.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $stringBuffer.append_1((('Please enter Budget with less than ' + [JR]::str([AbSqlData]::MAXBLOB)) + ' characters.<br>'))
            }
            if (((([JR]::isNull($this.timeFrame)) -or ($this.timeFrame.length_0() -lt 0)) -or ($this.timeFrame.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $stringBuffer.append_1((('Please enter time frame with less than ' + [JR]::str([AbSqlData]::MAXBLOB)) + ' characters.<br>'))
            }
            if (((([JR]::isNull($this.comments)) -or ($this.comments.length_0() -lt 0)) -or ($this.comments.length_0() -gt [AbSqlData]::MAXBLOB))) {
                $stringBuffer.append_1((('Please enter comments with less than ' + [JR]::str([AbSqlData]::MAXBLOB)) + ' characters.<br>'))
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN74768 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74768, [Exception])) {
                $e = $jcaughtN74768
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().SQLTAGSERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN74768
            }
        }
        return $null
    }
    [object] toVector_0() {
        $values = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $values.add_1($this.id)
        $values.add_1($this.userName)
        $values.add_1($this.projectInfo)
        $values.add_1($this.userComments)
        $values.add_1($this.budget)
        $values.add_1($this.timeFrame)
        $values.add_1($this.comments)
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $values.add_1($time)
        $values.add_1($time)
        return $values
        return $null
    }
    [object] toHashMap_0() {
        $quoteRequestData = [QuoteRequestData]::getInstance_0()
        $values = [StdUtil]::getInstance_0().createHashMap_0()
        $values.put_2([UserData]::USERNAME, $this.userName)
        $values.put_2($quoteRequestData.PROJECT_INFO, $this.projectInfo)
        $values.put_2($quoteRequestData.CUSTOMER_COMMENTS, $this.userComments)
        $values.put_2($quoteRequestData.BUDGET, $this.budget)
        $values.put_2($quoteRequestData.TIMEFRAME, $this.timeFrame)
        $values.put_2($quoteRequestData.COMMENTS, $this.comments)
        $calendar = [Calendar]::getInstance_0()
        $time = [JString]::newString_1($calendar.getTimeInMillis_0().toString_0())
        $values.put_2([EntryData]::getInstance_0().LASTMODIFIED, $time)
        return $values
        return $null
    }
    [void] setUserName_1($value) {
        $this.userName = $value
    }
    [void] setProjectInfo_1($value) {
        $this.projectInfo = $value
    }
    [void] setUserComments_1($value) {
        $this.userComments = $value
    }
    [void] setBudget_1($value) {
        $this.budget = $value
    }
    [void] setTimeFrame_1($value) {
        $this.timeFrame = $value
    }
    [void] setComments_1($value) {
        $this.comments = $value
        $stringUtil = [StringUtil]::getInstance_0()
        if (([JR]::isNull($this.comments))) {
            $this.comments = $stringUtil.EMPTY_STRING
        }
    }
    [object] getUserName_0() {
        return $this.userName
        return $null
    }
    [object] getProjectInfo_0() {
        return $this.projectInfo
        return $null
    }
    [object] getUserComments_0() {
        return $this.userComments
        return $null
    }
    [object] getBudget_0() {
        return $this.budget
        return $null
    }
    [object] getTimeFrame_0() {
        return $this.timeFrame
        return $null
    }
    [object] getComments_0() {
        return $this.comments
        return $null
    }
}


