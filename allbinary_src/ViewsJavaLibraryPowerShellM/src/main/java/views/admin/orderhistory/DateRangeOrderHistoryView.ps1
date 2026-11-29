# Generated Code Do Not Modify
# package views.admin.orderhistory

class DateRangeOrderHistoryView : HttpStoreComponentView {
    static [string] $jinterfaces = ' ValidationComponentInterface DomNodeInterface '
    [object] $logUtil = $null
    [object] $VIEWALLORDERS = $null
    [object] $VIEWORDERSINLASTHOUR = $null
    [object] $VIEWORDERSINLASTDAY = $null
    [object] $VIEWORDERSINLASTWEEK = $null
    [object] $VIEWORDERSINLAST30DAYS = $null
    [object] $request = $null
    [object] $shipped = $null
    [object] $partiallyShipped = $null
    [object] $processing = $null
    [object] $preprocessing = $null
    [object] $cancelled = $null
    [object] $dateType = $null
    [object] $toDate = $null
    [object] $fromDate = $null
    [object] $fromYear = $null
    [object] $fromMonth = $null
    [object] $fromDay = $null
    [object] $fromHour = $null
    [object] $toYear = $null
    [object] $toMonth = $null
    [object] $toDay = $null
    [object] $toHour = $null
    [object] $command = $null
    [object] $ON = $null
    [object] $MAXLEN = 0

    [void] initFields_DateRangeOrderHistoryView() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.VIEWALLORDERS = 'View All'
        $this.VIEWORDERSINLASTHOUR = 'Last Hour'
        $this.VIEWORDERSINLASTDAY = 'Last Day'
        $this.VIEWORDERSINLASTWEEK = 'Last Week'
        $this.VIEWORDERSINLAST30DAYS = '30 Days'
        $this.ON = 'on'
        $this.MAXLEN = 15
    }
    [object] jinit_DateRangeOrderHistoryView_1($transformInfoInterface_l) {
        $this.jinit_HttpStoreComponentView_1($transformInfoInterface_l)
        $this.initFields_DateRangeOrderHistoryView()
        $this.request = $this.getPageContext_0().getRequest_0()
        $this.getFormData_0()
        return $this
    }
    [void] getFormData_0() {
        $this.dateType = $this.request.getParameter_1([OrderHistoryData]::DATETYPE)
        $this.preprocessing = $this.request.getParameter_1([OrderHistoryData]::PREPROCESSINGNAME)
        $this.shipped = $this.request.getParameter_1([OrderHistoryData]::SHIPPEDNAME)
        $this.partiallyShipped = $this.request.getParameter_1([OrderHistoryData]::PARTIALLYSHIPPEDNAME)
        $this.processing = $this.request.getParameter_1([OrderHistoryData]::PROCESSINGNAME)
        $this.cancelled = $this.request.getParameter_1([OrderHistoryData]::CANCELLEDNAME)
        $this.fromYear = $this.request.getParameter_1([OrderHistoryData]::FROMYEAR)
        $this.fromMonth = $this.request.getParameter_1([OrderHistoryData]::FROMMONTH)
        $this.fromDay = $this.request.getParameter_1([OrderHistoryData]::FROMDAY)
        $this.fromHour = $this.request.getParameter_1([OrderHistoryData]::FROMHOUR)
        $this.toYear = $this.request.getParameter_1([OrderHistoryData]::TOYEAR)
        $this.toMonth = $this.request.getParameter_1([OrderHistoryData]::TOMONTH)
        $this.toDay = $this.request.getParameter_1([OrderHistoryData]::TODAY)
        $this.toHour = $this.request.getParameter_1([OrderHistoryData]::TOHOUR)
        $this.command = $this.request.getParameter_1([GLOBALS2]::ADMINCOMMAND)
    }
    [void] addDomNodeInterfaces_0() {
        $this.addDomNodeInterface_1($this)
    }
    [object] view_0() {
        try {
            $this.addDomNodeInterfaces_0()
            return ([HttpStoreComponentView]$this).view_0()
        } catch {
            $jcaughtN76478 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76478, [Exception])) {
                $e = $jcaughtN76478
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().TAGHELPERERROR)) {
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'view()', $e)
            }
            throw [JR]::throwable($e)
            } else {
                throw $jcaughtN76478
            }
        }
        return $null
    }
    [object] toXmlNode_1($document) {
        try {
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Attempt to View orders in (fromDate=')
                $stringBuffer.append_1($this.fromDate)
                $stringBuffer.append_1(',toDate=')
                $stringBuffer.append_1($this.toDate)
                $stringBuffer.append_1(') and status')
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, 'view')
            }
            $node = $document.createElement_1([OrderData]::ORDERS)
            if (((-not [JR]::isNull($this.preprocessing)) -and ($this.preprocessing.compareTo_1($this.ON) -eq 0))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Adding Preprocessing Orders', $this, 'toXmlNode')
                }
                $orderHistoryVector = [OrderHistoryEntityFactory]::getInstance_0().getOrders_3([OrderHistoryData]::PREPROCESSING, $this.fromDate, $this.toDate)
                $size = $orderHistoryVector.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $orderHistory = $orderHistoryVector.get_1($index)
                    $node.appendChild_1($orderHistory.toXmlNode_1($document))
                }
            }
            if (((-not [JR]::isNull($this.shipped)) -and ($this.shipped.compareTo_1($this.ON) -eq 0))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Adding Shipped Orders', $this, 'toXmlNode')
                }
                $orderHistoryVector = [OrderHistoryEntityFactory]::getInstance_0().getOrders_3([OrderHistoryData]::SHIPPED, $this.fromDate, $this.toDate)
                $size = $orderHistoryVector.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $orderHistory = $orderHistoryVector.get_1($index)
                    $node.appendChild_1($orderHistory.toXmlNode_1($document))
                }
            }
            if (((-not [JR]::isNull($this.partiallyShipped)) -and ($this.partiallyShipped.compareTo_1($this.ON) -eq 0))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Adding Partially Shipped Orders', $this, 'toDomNode')
                }
                $orderHistoryVector = [OrderHistoryEntityFactory]::getInstance_0().getOrders_3([OrderHistoryData]::PARTIALLYSHIPPED, $this.fromDate, $this.toDate)
                $size = $orderHistoryVector.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $orderHistory = $orderHistoryVector.get_1($index)
                    $node.appendChild_1($orderHistory.toXmlNode_1($document))
                }
            }
            if (((-not [JR]::isNull($this.processing)) -and ($this.processing.compareTo_1($this.ON) -eq 0))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Adding Processing Orders', $this, 'toXmlNode')
                }
                $orderHistoryVector = [OrderHistoryEntityFactory]::getInstance_0().getOrders_3([OrderHistoryData]::PROCESSING, $this.fromDate, $this.toDate)
                $size = $orderHistoryVector.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $orderHistory = $orderHistoryVector.get_1($index)
                    $node.appendChild_1($orderHistory.toXmlNode_1($document))
                }
            }
            if (((-not [JR]::isNull($this.cancelled)) -and ($this.cancelled.compareTo_1($this.ON) -eq 0))) {
                if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                    $this.logUtil.putF_3('Adding Cancelled Orders', $this, 'view')
                }
                $orderHistoryVector = [OrderHistoryEntityFactory]::getInstance_0().getOrders_3([OrderHistoryData]::CANCELLED, $this.fromDate, $this.toDate)
                $size = $orderHistoryVector.size_0()
                $index = 0
                for (; ($index -lt $size); $index++) {
                    $orderHistory = $orderHistoryVector.get_1($index)
                    $node.appendChild_1($orderHistory.toXmlNode_1($document))
                }
            }
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::PREPROCESSINGNAME, [OrderHistoryData]::PREPROCESSING))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::PROCESSINGNAME, [OrderHistoryData]::PROCESSING))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::CANCELLEDNAME, [OrderHistoryData]::CANCELLED))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::PARTIALLYSHIPPEDNAME, [OrderHistoryData]::PARTIALLYSHIPPED))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [OrderHistoryData]::SHIPPEDNAME, [OrderHistoryData]::SHIPPED))
            $node.appendChild_1([ModDomHelper]::createNameValueNodes_3($document, [GLOBALS2]::VIEWNAME, [GLOBALS2]::VIEW))
            return $node
        } catch {
            $jcaughtN76725 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76725, [Exception])) {
                $e = $jcaughtN76725
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().XSLLOGGINGERROR)) {
                $this.logUtil.put_4($this.commonStrings.FAILURE, $this, 'toXmlNode', $e)
            }
            return $null
            } else {
                throw $jcaughtN76725
            }
        }
        return $null
    }
    [object] isValid_0() {
        try {
            $isValid = $true
            if ((([JR]::isNull($this.dateType)) -or ((($this.dateType.compareTo_1([OrderHistoryData]::TYPELONG) -ne 0) -and ($this.dateType.compareTo_1([OrderHistoryData]::TYPECAESAR) -ne 0))))) {
                $isValid = $false
            }
            if ((-not [JR]::isNull($this.dateType))) {
                if (($this.dateType.compareTo_1([OrderHistoryData]::TYPELONG) -eq 0)) {
                    $calendar = [Calendar]::getInstance_0()
                    $currentTime = $calendar.getTimeInMillis_0()
                    $rangeDate = [StringUtil]::getInstance_0().EMPTY_STRING
                    if (($this.command.compareTo_1($this.VIEWORDERSINLASTHOUR) -eq 0)) {
                        $oneHour = [JR]::lmul([JR]::lmul(60L, 60L), 1000L)
                        $rangeDate = $oneHour.toString_0()
                    } elseif (($this.command.compareTo_1($this.VIEWORDERSINLASTDAY) -eq 0)) {
                        $oneDay = [JR]::lmul([JR]::lmul([JR]::lmul(24L, 60L), 60L), 1000L)
                        $rangeDate = $oneDay.toString_0()
                    } elseif (($this.command.compareTo_1($this.VIEWORDERSINLASTWEEK) -eq 0)) {
                        $oneWeek = [JR]::lmul([JR]::lmul([JR]::lmul([JR]::lmul(7L, 24L), 60L), 60L), 1000L)
                        $rangeDate = $oneWeek.toString_0()
                    } elseif (($this.command.compareTo_1($this.VIEWORDERSINLAST30DAYS) -eq 0)) {
                        $thirtyDays = [JR]::lmul([JR]::lmul([JR]::lmul([JR]::lmul(30L, 24L), 60L), 60L), 1000L)
                        $rangeDate = $thirtyDays.toString_0()
                    } elseif (($this.command.compareTo_1($this.VIEWALLORDERS) -eq 0)) {
                        $rangeDate = $currentTime.toString_0()
                    }
                    $rangeDateLong = $rangeDate.longValue_0()
                    $this.fromDate = [JR]::i64($currentTime - $rangeDateLong).toString_0()
                    $time = [JString]::newString_1($currentTime.toString_0())
                    $this.toDate = $time
                } elseif (($this.dateType.compareTo_1([OrderHistoryData]::TYPECAESAR) -eq 0)) {
                    $calendar = [Calendar]::getInstance_0()
                    [TimeUtil]::getInstance_0().setCalendar_5($calendar, $this.fromYear, $this.fromMonth, $this.fromDay, $this.fromHour)
                    $this.fromDate = $calendar.getTimeInMillis_0().toString_0()
                    [TimeUtil]::getInstance_0().setCalendar_5($calendar, $this.toYear, $this.toMonth, $this.toDay, $this.toHour)
                    $this.toDate = $calendar.getTimeInMillis_0().toString_0()
                }
                if (([StringValidationUtil]::getInstance_0().isEmpty_1($this.toDate) -or ($this.toDate.length_0() -gt $this.MAXLEN))) {
                    $isValid = $false
                }
                if (([StringValidationUtil]::getInstance_0().isEmpty_1($this.fromDate) -or ($this.fromDate.length_0() -gt $this.MAXLEN))) {
                    $isValid = $false
                }
            }
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
                $stringBuffer.append_1('Attempt to View orders in (fromDate=')
                $stringBuffer.append_1($this.fromDate)
                $stringBuffer.append_1(',toDate=')
                $stringBuffer.append_1($this.toDate)
                $stringBuffer.append_1(')')
                $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $this.commonStrings.IS_VALID)
            }
            return $isValid
        } catch {
            $jcaughtN80305 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80305, [Exception])) {
                $e = $jcaughtN80305
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEW)) {
                $this.logUtil.put_4('Exception in validation', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN80305
            }
        }
        return $null
    }
    [object] toValidationInfoDoc_0() {
        return $null
        return $null
    }
    [object] toValidationInfoNode_1($document) {
        return $null
        return $null
    }
    [object] validationInfo_0() {
        try {
            $result = [StringMaker]::new().jinit_StringMaker_0()
            if ((([JR]::isNull($this.dateType)) -or ((($this.dateType.compareTo_1([OrderHistoryData]::TYPELONG) -ne 0) -and ($this.dateType.compareTo_1([OrderHistoryData]::TYPECAESAR) -ne 0))))) {
                $result.append_1('DATETYPE not recognized')
            }
            if (([StringValidationUtil]::getInstance_0().isEmpty_1($this.toDate) -or ($this.toDate.length_0() -gt $this.MAXLEN))) {
                $result.append_1('Invalid To Date')
            }
            if (([StringValidationUtil]::getInstance_0().isEmpty_1($this.fromDate) -or ($this.fromDate.length_0() -gt $this.MAXLEN))) {
                $result.append_1('Invalid From Date')
            }
            return $result.toString_0()
        } catch {
            $jcaughtN82988 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82988, [Exception])) {
                $e = $jcaughtN82988
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Getting Validation Info'
            } else {
                throw $jcaughtN82988
            }
        }
        return $null
    }
    [object] getTransformInfoInterface_0() {
        return ([HttpStoreComponentView]$this).getTransformInfoInterface_0()
        return $null
    }
}


