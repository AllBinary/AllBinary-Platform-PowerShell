# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation

class TextItemUserIdentifierVisitor : Visitor {
    [object] $logUtil = $null

    [void] initFields_TextItemUserIdentifierVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TextItemUserIdentifierVisitor_0() {
        $this.jinit_Visitor_0()
        $this.initFields_TextItemUserIdentifierVisitor()
        return $this
    }
    [object] visit_1($anyType) {
        $value = $anyType
        if (($value.length_0() -lt 2)) {
            $charValue = $value.charAt_1(0)
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if ($stringValidationUtil.isNumber_1($value)) {
                return [BooleanFactory]::getInstance_0().TRUE
            } elseif ($this.isLetter_1($charValue)) {
                return [BooleanFactory]::getInstance_0().TRUE
            } else {
                try {
                    [TextNotificationUtil]::getInstance_0().fireError_1('Only Letters & Numbers Allowed')
                } catch {
                    $jcaughtN67302 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN67302, [Exception])) {
                        $e = $jcaughtN67302
                    $commonStrings = [CommonStrings]::getInstance_0()
                    $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.VISIT, $e)
                    } else {
                        throw $jcaughtN67302
                    }
                }
                return [BooleanFactory]::getInstance_0().FALSE
            }
        } else {
            return [BooleanFactory]::getInstance_0().FALSE
        }
        return $null
    }
    [object] isLetter_1($charValue) {
        $value = $charValue
        return (((($value -gt 64) -and ($value -lt 91))) -or ((($value -gt 96) -and ($value -lt 123))))
        return $null
    }
}


