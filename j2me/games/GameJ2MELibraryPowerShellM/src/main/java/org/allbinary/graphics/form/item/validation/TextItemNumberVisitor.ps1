# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation

class TextItemNumberVisitor : Visitor {
    [object] $logUtil = $null

    [void] initFields_TextItemNumberVisitor() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_TextItemNumberVisitor_0() {
        $this.jinit_Visitor_0()
        $this.initFields_TextItemNumberVisitor()
        return $this
    }
    [object] visit_1($anyType) {
        $value = $anyType
        if (($value.length_0() -lt 2)) {
            $stringValidationUtil = [StringValidationUtil]::getInstance_0()
            if ($stringValidationUtil.isNumber_1($value)) {
                return [BooleanFactory]::getInstance_0().TRUE
            } else {
                try {
                    [TextNotificationUtil]::getInstance_0().fireError_1('Numbers Only')
                } catch {
                    $jcaughtN67221 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN67221, [Exception])) {
                        $e = $jcaughtN67221
                    $commonStrings = [CommonStrings]::getInstance_0()
                    $this.logUtil.put_4($commonStrings.EXCEPTION, $this, $commonStrings.VISIT, $e)
                    } else {
                        throw $jcaughtN67221
                    }
                }
                return [BooleanFactory]::getInstance_0().FALSE
            }
        } else {
            return [BooleanFactory]::getInstance_0().FALSE
        }
        return $null
    }
}


