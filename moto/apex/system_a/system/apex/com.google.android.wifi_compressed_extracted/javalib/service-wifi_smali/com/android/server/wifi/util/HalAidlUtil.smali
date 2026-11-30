.class public abstract Lcom/android/server/wifi/util/HalAidlUtil;
.super Ljava/lang/Object;
.source "HalAidlUtil.java"


# direct methods
.method public static frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;
    .registers 5

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 114
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/OuiKeyedData;

    if-eqz v1, :cond_33

    .line 115
    invoke-virtual {v1}, Landroid/net/wifi/OuiKeyedData;->validate()Z

    move-result v2

    if-nez v2, :cond_1e

    goto :goto_33

    .line 119
    :cond_1e
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;-><init>()V

    .line 120
    invoke-virtual {v1}, Landroid/net/wifi/OuiKeyedData;->getOui()I

    move-result v3

    iput v3, v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->oui:I

    .line 121
    invoke-virtual {v1}, Landroid/net/wifi/OuiKeyedData;->getData()Landroid/os/PersistableBundle;

    move-result-object v1

    iput-object v1, v2, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->vendorData:Landroid/os/PersistableBundle;

    .line 122
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 116
    :cond_33
    :goto_33
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid framework OuiKeyedData: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HalAidlUtil"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 124
    :cond_47
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    return-object p0
.end method

.method public static getChannelBandwidthFromHal(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    const/4 v0, 0x2

    if-eq p0, v0, :cond_13

    const/4 v0, 0x3

    if-eq p0, v0, :cond_13

    const/4 v0, 0x4

    if-eq p0, v0, :cond_13

    const/4 v0, 0x7

    if-eq p0, v0, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x5

    return p0

    :cond_13
    return v0
.end method

.method public static halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;
    .registers 7

    if-nez p0, :cond_8

    .line 133
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 135
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 136
    array-length v1, p0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_3b

    aget-object v3, p0, v2

    .line 138
    :try_start_13
    new-instance v4, Landroid/net/wifi/OuiKeyedData$Builder;

    iget v5, v3, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->oui:I

    iget-object v3, v3, Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;->vendorData:Landroid/os/PersistableBundle;

    invoke-direct {v4, v5, v3}, Landroid/net/wifi/OuiKeyedData$Builder;-><init>(ILandroid/os/PersistableBundle;)V

    .line 140
    invoke-virtual {v4}, Landroid/net/wifi/OuiKeyedData$Builder;->build()Landroid/net/wifi/OuiKeyedData;

    move-result-object v3

    .line 141
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_23} :catch_24

    goto :goto_38

    :catch_24
    move-exception v3

    .line 143
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid HAL OuiKeyedData: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "HalAidlUtil"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_3b
    return-object v0
.end method

.method private static supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I
    .registers 5

    and-int v0, p0, p1

    if-ne v0, p1, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 41
    :goto_7
    invoke-virtual {p2, p3, v0}, Ljava/util/BitSet;->set(IZ)V

    not-int p1, p1

    and-int/2addr p0, p1

    return p0
.end method

.method public static supplicantToWifiConfigurationKeyMgmtMask(I)Ljava/util/BitSet;
    .registers 5

    .line 48
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    const/4 v1, 0x4

    const/4 v2, 0x0

    .line 49
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 52
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    .line 55
    invoke-static {p0, v2, v0, v1}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/4 v1, 0x3

    const/16 v2, 0x8

    .line 58
    invoke-static {p0, v2, v0, v1}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const v1, 0x8000

    const/4 v3, 0x5

    .line 61
    invoke-static {p0, v1, v0, v3}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x40

    const/4 v3, 0x6

    .line 64
    invoke-static {p0, v1, v0, v3}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x20

    const/4 v3, 0x7

    .line 67
    invoke-static {p0, v1, v0, v3}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x400

    .line 70
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x400000

    const/16 v2, 0x9

    .line 73
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x20000

    const/16 v2, 0xa

    .line 76
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x100

    const/16 v2, 0xb

    .line 79
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x80

    const/16 v2, 0xc

    .line 82
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x1000

    const/16 v2, 0xd

    .line 85
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/16 v1, 0x2000

    const/16 v2, 0xe

    .line 88
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x40000

    const/16 v2, 0xf

    .line 91
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x80000

    const/16 v2, 0x10

    .line 94
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    const/high16 v1, 0x800000

    const/16 v2, 0x11

    .line 97
    invoke-static {p0, v1, v0, v2}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantMaskValueToWifiConfigurationBitSet(IILjava/util/BitSet;I)I

    move-result p0

    if-nez p0, :cond_83

    return-object v0

    .line 101
    :cond_83
    const-string v0, "invalid key mgmt mask from supplicant: "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method
