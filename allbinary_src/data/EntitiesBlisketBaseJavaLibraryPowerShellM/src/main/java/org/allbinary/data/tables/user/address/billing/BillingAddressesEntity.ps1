# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.billing

class BillingAddressesEntity : StreetAddressesEntity {
    [object] $TABLENAME = $null

    [void] initFields_BillingAddressesEntity() {
        $this.TABLENAME = 'billing'
    }
    [object] jinit_BillingAddressesEntity_1($userName_l) {
        $this.jinit_StreetAddressesEntity_1($userName_l)
        $this.initFields_BillingAddressesEntity()
        $this.setTableName_1($this.TABLENAME)
        return $this
    }
}


