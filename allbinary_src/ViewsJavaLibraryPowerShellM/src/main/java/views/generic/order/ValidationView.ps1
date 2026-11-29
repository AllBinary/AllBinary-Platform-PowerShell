# Generated Code Do Not Modify
# package views.generic.order

class ValidationView : OrderView {
    static [string] $jinterfaces = ' ValidationComponentInterface '
    [object] $logUtil = $null

    [void] initFields_ValidationView() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ValidationView_1($transformInfoInterface_l) {
        $this.jinit_OrderView_1($transformInfoInterface_l)
        $this.initFields_ValidationView()
        return $this
    }
    [object] isValid_0() {
        try {
            $valid = $true
            if (([JR]::eq($this.order.isIdValid_0(), $false))) {
                return $false
            } else {
                $this.orderHistory = [OrderHistoryFactory]::getInstance_1($this.order.getId_0())
                if ((([JR]::isNull($this.orderHistory)) -or ([JR]::eq($this.orderHistory.isValid_0(), $false)))) {
                    return $false
                }
                $orderItems = [OrderItemsEntity]::new().jinit_OrderItemsEntity_0()
                $this.basketReview = $orderItems.getBasketReview_1($this.order.getId_0())
                if ((([JR]::isNull($this.basketReview)) -or ([JR]::eq($this.basketReview.isValid_0(), $false)))) {
                    return $false
                }
            }
            return $valid
        } catch {
            $jcaughtN74193 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74193, [Exception])) {
                $e = $jcaughtN74193
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to validate form', $this, $this.commonStrings.IS_VALID, $e)
            }
            return $false
            } else {
                throw $jcaughtN74193
            }
        }
        return $null
    }
    [object] validationInfo_0() {
        try {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            if (([JR]::eq($this.order.isIdValid_0(), $false))) {
                $stringBuffer.append_1($this.order.getIdValidationInfo_0())
            } else {
                $this.orderHistory = [OrderHistoryFactory]::getInstance_1($this.order.getId_0())
                if ((([JR]::isNull($this.orderHistory)) -or ([JR]::eq($this.orderHistory.isValid_0(), $false)))) {
                    $stringBuffer.append_1('Order History data error for: ')
                    $stringBuffer.append_1($this.order.getId_0())
                    $stringBuffer.append_1('<br />')
                }
                $orderItems = [OrderItemsEntity]::new().jinit_OrderItemsEntity_0()
                $this.basketReview = $orderItems.getBasketReview_1($this.order.getId_0())
                if (([JR]::isNull($this.basketReview))) {
                    $stringBuffer.append_1('Order Items data error - does not exist for: ')
                    $stringBuffer.append_1($this.order.getId_0())
                    $stringBuffer.append_1('<br />')
                } elseif (([JR]::eq($this.basketReview.isValid_0(), $false))) {
                    $stringBuffer.append_1('Order Items data error - not valid for: ')
                    $stringBuffer.append_1($this.order.getId_0())
                    $stringBuffer.append_1('<br />')
                }
            }
            return $stringBuffer.toString_0()
        } catch {
            $jcaughtN74885 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN74885, [Exception])) {
                $e = $jcaughtN74885
            if ([LogConfigTypes]::LOGGING.contains_1([LogConfigTypeFactory]::getInstance_0().VIEWERROR)) {
                $this.logUtil.put_4('Failed to generate validation error info', $this, 'validationInfo()', $e)
            }
            return 'Error Validating Form'
            } else {
                throw $jcaughtN74885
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
    [object] getTransformInfoInterface_0() {
        return ([OrderView]$this).getTransformInfoInterface_0()
        return $null
    }
}


