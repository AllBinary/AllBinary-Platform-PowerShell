# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types

class TransactionType : JObject {
    [object] $name = $null

    [void] initFields_TransactionType() {
    }
    [object] jinit_TransactionType_1($name_l) {
        $this.jinit_JObject_0()
        $this.initFields_TransactionType()
        $this.name = $name_l
        return $this
    }
    [object] isEqual_1($transactionType) {
        if (($this.toString_0().compareTo_1($transactionType.toString_0()) -eq 0)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] toString_0() {
        return $this.name
        return $null
    }
}


