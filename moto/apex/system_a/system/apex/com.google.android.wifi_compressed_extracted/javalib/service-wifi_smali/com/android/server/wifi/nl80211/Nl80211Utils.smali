.class public Lcom/android/server/wifi/nl80211/Nl80211Utils;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field private final mCachedWiphyIndexes:Ljava/util/Map;

.field private final mCachedWiphyInfo:Landroid/util/SparseArray;

.field private final mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

.field private mSupportsSplitWiphyDump:Z


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/nl80211/Nl80211Proxy;)V
    .registers 3

    .line 467
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 463
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyIndexes:Ljava/util/Map;

    .line 465
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyInfo:Landroid/util/SparseArray;

    .line 468
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    return-void
.end method

.method private add5gFrequency(ILjava/util/Map;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V
    .registers 6

    const/4 p0, 0x7

    .line 708
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz p0, :cond_12

    .line 709
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p0

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    if-eqz p0, :cond_22

    .line 713
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2d

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_2d

    :cond_22
    const/4 p0, 0x3

    .line 714
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    .line 717
    :cond_2d
    iget-object p0, p3, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->bandDfs:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 719
    :cond_37
    iget-object p0, p3, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band5g:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private convertStdErrNumToScanStatus(I)I
    .registers 2

    .line 1373
    sget p0, Landroid/system/OsConstants;->EINVAL:I

    if-ne p1, p0, :cond_7

    const/16 p0, -0x9

    return p0

    .line 1375
    :cond_7
    sget p0, Landroid/system/OsConstants;->EBUSY:I

    if-ne p1, p0, :cond_d

    const/4 p0, -0x6

    return p0

    .line 1377
    :cond_d
    sget p0, Landroid/system/OsConstants;->ENODEV:I

    if-ne p1, p0, :cond_13

    const/4 p0, -0x8

    return p0

    :cond_13
    if-eqz p1, :cond_17

    const/4 p0, -0x1

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private createNestedFrequenciesAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
    .registers 5

    .line 1592
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 1594
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1595
    new-instance v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-direct {v2, v0, v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    aput-object v2, p0, v0

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    goto :goto_b

    .line 1598
    :cond_26
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v0, 0x2c

    invoke-direct {p1, v0, p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    return-object p1
.end method

.method private createNestedSsidsAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
    .registers 5

    .line 1582
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 1584
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 1585
    new-instance v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-direct {v2, v0, v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    aput-object v2, p0, v0

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    goto :goto_b

    .line 1588
    :cond_22
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v0, 0x2d

    invoke-direct {p1, v0, p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    return-object p1
.end method

.method private createSchedScanIntervalAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
    .registers 7

    .line 1618
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v0, 0x0

    .line 1621
    :goto_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_35

    .line 1622
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;

    .line 1623
    new-instance v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    iget v4, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;->intervalMs:I

    div-int/lit16 v4, v4, 0x3e8

    invoke-direct {v3, v2, v4}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 1625
    new-instance v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v4, 0x2

    iget v1, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;->iterations:I

    invoke-direct {v2, v4, v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 1627
    new-instance v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    filled-new-array {v3, v2}, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    aput-object v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    goto :goto_7

    .line 1630
    :cond_35
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_60

    .line 1632
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;

    .line 1633
    new-instance v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    iget v0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$PnoScanPlan;->intervalMs:I

    div-int/lit16 v0, v0, 0x3e8

    invoke-direct {v1, v2, v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 1636
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v2

    int-to-short p1, p1

    .line 1637
    new-instance v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    filled-new-array {v1}, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    aput-object v0, p0, p1

    .line 1640
    :cond_60
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v0, 0xe1

    invoke-direct {p1, v0, p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    return-object p1
.end method

.method private createSchedScanMatchAttribute(Ljava/util/List;I)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;
    .registers 8

    .line 1603
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 1605
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 1606
    new-instance v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    .line 1608
    new-instance v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v4, 0x2

    invoke-direct {v1, v4, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 1610
    new-instance v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    filled-new-array {v2, v1}, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v1

    invoke-direct {v4, v0, v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    aput-object v4, p0, v0

    add-int/2addr v0, v3

    int-to-short v0, v0

    goto :goto_b

    .line 1613
    :cond_31
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 p2, 0x84

    invoke-direct {p1, p2, p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    return-object p1
.end method

.method private createWiphyFeatures(I[B)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;
    .registers 9

    and-int/lit8 v0, p1, 0x1d

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    move v0, v1

    goto :goto_9

    :cond_8
    move v0, v2

    :goto_9
    and-int/lit8 p1, p1, 0x1e

    if-eqz p1, :cond_e

    goto :goto_f

    :cond_e
    move v1, v2

    :goto_f
    const/16 p1, 0x16

    .line 996
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->isExtFeatureFlagSet([BS)Z

    move-result p1

    const/16 v3, 0x17

    .line 998
    invoke-direct {p0, p2, v3}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->isExtFeatureFlagSet([BS)Z

    move-result v3

    const/16 v4, 0x18

    .line 1000
    invoke-direct {p0, p2, v4}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->isExtFeatureFlagSet([BS)Z

    move-result v4

    const/16 v5, 0xc

    .line 1002
    invoke-direct {p0, p2, v5}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->isExtFeatureFlagSet([BS)Z

    move-result p0

    .line 1006
    new-instance p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    invoke-direct {p2}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;-><init>()V

    .line 1007
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->setSupportsRandomMacOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    move-result-object p2

    .line 1008
    invoke-virtual {p2, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->setSupportsRandomMacSchedScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    move-result-object p2

    .line 1009
    invoke-virtual {p2, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->setSupportsLowSpanOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    move-result-object p1

    .line 1010
    invoke-virtual {p1, v3}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->setSupportsLowPowerOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    move-result-object p1

    .line 1011
    invoke-virtual {p1, v4}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->setSupportsHighAccuracyOneShotScan(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    move-result-object p1

    .line 1012
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->setSupportsExtSchedScanRelativeRssi(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    move-result-object p0

    .line 1013
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->setSupportsTxMgmtFrameMcs(Z)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;

    move-result-object p0

    .line 1014
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures$Builder;->build()Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;

    move-result-object p0

    return-object p0
.end method

.method private getBitrateFromStaAttr(Ljava/util/Map;S)Ljava/lang/Integer;
    .registers 3

    .line 1486
    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 p1, 0x0

    if-nez p0, :cond_e

    return-object p1

    .line 1490
    :cond_e
    invoke-static {p0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_15

    return-object p1

    :cond_15
    const/4 p2, 0x5

    .line 1493
    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez p0, :cond_23

    return-object p1

    .line 1496
    :cond_23
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private getBssTimestampMicroseconds(Ljava/util/Map;)Ljava/lang/Long;
    .registers 4

    const/16 p0, 0xf

    .line 1252
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz p0, :cond_20

    .line 1254
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsLong()Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_20

    .line 1256
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_20
    const/4 p0, 0x3

    .line 1261
    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v0, 0x0

    .line 1262
    const-string v1, "Nl80211Utils"

    if-nez p0, :cond_36

    .line 1263
    const-string p0, "Failed to get TSF from scan result"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1266
    :cond_36
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsLong()Ljava/lang/Long;

    move-result-object p0

    if-nez p0, :cond_42

    .line 1268
    const-string p0, "Failed to parse TSF attr"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_42
    const/16 v0, 0xd

    .line 1273
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz p1, :cond_66

    .line 1275
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsLong()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_66

    .line 1277
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    :cond_66
    return-object p0
.end method

.method private getByteBufferAsByte(Ljava/nio/ByteBuffer;)Ljava/lang/Byte;
    .registers 3

    if-eqz p1, :cond_13

    .line 1709
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_a

    goto :goto_13

    .line 1713
    :cond_a
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    return-object p0

    :cond_13
    :goto_13
    const/4 p0, 0x0

    return-object p0
.end method

.method private getByteBufferAsShort(Ljava/nio/ByteBuffer;)Ljava/lang/Short;
    .registers 3

    if-eqz p1, :cond_13

    .line 1718
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    goto :goto_13

    .line 1722
    :cond_a
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    return-object p0

    :cond_13
    :goto_13
    const/4 p0, 0x0

    return-object p0
.end method

.method private getIfaceIndex(Ljava/lang/String;)I
    .registers 2

    .line 541
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getInterfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    move-result-object p0

    if-nez p0, :cond_16

    .line 545
    const-string p0, "Failed to get interface info for "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "Nl80211Utils"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    .line 549
    :cond_16
    iget p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->ifIndex:I

    return p0
.end method

.method private getProtocolFeatures()Ljava/lang/Integer;
    .registers 4

    .line 978
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v2, 0x5f

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    return-object v1

    .line 981
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p0

    if-eqz p0, :cond_2f

    .line 982
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessage()Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    if-nez v0, :cond_24

    goto :goto_2f

    .line 987
    :cond_24
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessage()Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object p0

    const/16 v0, 0xad

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsInteger(S)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 983
    :cond_2f
    :goto_2f
    const-string p0, "Nl80211Utils"

    const-string v0, "Failed to send GET_PROTOCOL_FEATURES"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private getSsidFromIe([B)[B
    .registers 5

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return-object p0

    .line 1312
    :cond_4
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1313
    :goto_e
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_40

    .line 1314
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 1315
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 1316
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-le v1, v2, :cond_2f

    .line 1317
    const-string p1, "Nl80211Utils"

    const-string v0, "Invalid IE length"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    :cond_2f
    if-nez v0, :cond_37

    .line 1321
    new-array p0, v1, [B

    .line 1322
    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p0

    .line 1325
    :cond_37
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_e

    :cond_40
    return-object p0
.end method

.method private isExtFeatureFlagSet([BS)Z
    .registers 5

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 1021
    :cond_4
    div-int/lit8 v0, p2, 0x8

    .line 1022
    rem-int/lit8 p2, p2, 0x8

    .line 1023
    array-length v1, p1

    if-lt v0, v1, :cond_c

    return p0

    .line 1026
    :cond_c
    aget-byte p1, p1, v0

    const/4 v0, 0x1

    shl-int p2, v0, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_15

    return v0

    :cond_15
    return p0
.end method

.method private parseBandCapabilities(Ljava/util/Map;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V
    .registers 8

    const/16 v0, 0x9

    .line 782
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/4 v1, 0x3

    .line 760
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz v2, :cond_39

    .line 762
    iget-object v2, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-direct {p0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseHtMcsSetAttribute([B)Landroid/util/Pair;

    move-result-object v2

    .line 763
    iget v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    .line 764
    iget v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    :cond_39
    const/4 v2, 0x7

    .line 767
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz v2, :cond_6c

    .line 769
    iget-object v2, v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-direct {p0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseVhtMcsSetAttribute([B)Landroid/util/Pair;

    move-result-object v2

    .line 770
    iget v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    .line 771
    iget v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    :cond_6c
    const/16 v2, 0x8

    .line 774
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v3, 0x1

    if-eqz v2, :cond_9b

    .line 776
    invoke-virtual {v2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseVhtCapAttribute(Ljava/lang/Integer;)Landroid/util/Pair;

    move-result-object v2

    .line 777
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_8f

    iput-boolean v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is160MhzSupported:Z

    .line 778
    :cond_8f
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_9b

    iput-boolean v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80p80MhzSupported:Z

    .line 782
    :cond_9b
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez p1, :cond_a5

    goto/16 :goto_137

    .line 786
    :cond_a5
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_137

    .line 787
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b3

    goto/16 :goto_137

    .line 790
    :cond_b3
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 792
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_c8

    goto :goto_137

    .line 795
    :cond_c8
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz v1, :cond_f0

    .line 797
    iput-boolean v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211axSupported:Z

    .line 798
    iget-object v1, v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-direct {p0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseHeCapPhyAttribute([B)Landroid/util/Pair;

    move-result-object v1

    .line 799
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_e4

    iput-boolean v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is160MhzSupported:Z

    .line 800
    :cond_e4
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_f0

    iput-boolean v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80p80MhzSupported:Z

    :cond_f0
    const/4 v1, 0x4

    .line 803
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz v1, :cond_123

    .line 805
    iget-object v1, v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-direct {p0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseHeMcsSetAttribute([B)Landroid/util/Pair;

    move-result-object v1

    .line 806
    iget v2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    iget-object v4, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    .line 807
    iget v2, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    .line 810
    :cond_123
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz p1, :cond_137

    .line 812
    iput-boolean v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211beSupported:Z

    .line 813
    iget-object p1, p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->nla_value:[B

    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseEhtCapPhyAttribute([B)Z

    move-result p0

    if-eqz p0, :cond_137

    .line 814
    iput-boolean v3, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is320MhzSupported:Z

    :cond_137
    :goto_137
    return-void
.end method

.method private parseBandInfo(Ljava/util/List;)Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;
    .registers 6

    .line 645
    new-instance v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    invoke-direct {v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;-><init>()V

    .line 647
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    const/16 v3, 0x16

    .line 648
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v2

    if-nez v2, :cond_1f

    goto :goto_a

    .line 656
    :cond_1f
    invoke-static {v2}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object v2

    if-nez v2, :cond_26

    goto :goto_a

    .line 662
    :cond_26
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 665
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-direct {p0, v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseNestedBandAttr(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V

    goto :goto_2e

    :cond_44
    const/4 v1, 0x1

    goto :goto_a

    :cond_46
    if-nez v1, :cond_51

    .line 670
    const-string p0, "Nl80211Utils"

    const-string p1, "parseBandInfo: failed to get mandatory NL80211_ATTR_WIPHY_BANDS"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    :cond_51
    return-object v0
.end method

.method private parseEhtCapPhyAttribute([B)Z
    .registers 4

    const/4 p0, 0x0

    if-eqz p1, :cond_10

    .line 908
    array-length v0, p1

    const/16 v1, 0x8

    if-ge v0, v1, :cond_9

    goto :goto_10

    .line 909
    :cond_9
    aget-byte p1, p1, p0

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_10

    const/4 p0, 0x1

    :cond_10
    :goto_10
    return p0
.end method

.method private parseFrequencies(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V
    .registers 6

    .line 726
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_8

    goto/16 :goto_86

    .line 729
    :cond_8
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_10
    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 733
    invoke-static {v0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_23

    goto :goto_10

    :cond_23
    const/4 v1, 0x1

    .line 736
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez v1, :cond_31

    goto :goto_10

    .line 738
    :cond_31
    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_38

    goto :goto_10

    :cond_38
    const/4 v2, 0x2

    .line 741
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    goto :goto_10

    .line 745
    :cond_44
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v2

    if-eqz v2, :cond_54

    .line 746
    iget-object v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band2g:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 747
    :cond_54
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result v2

    if-eqz v2, :cond_66

    .line 748
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1, v0, p2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->add5gFrequency(ILjava/util/Map;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V

    goto :goto_10

    .line 749
    :cond_66
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/ScanResult;->is6GHz(I)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 750
    iget-object v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band6g:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 751
    :cond_76
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/ScanResult;->is60GHz(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 752
    iget-object v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band60g:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_86
    :goto_86
    return-void
.end method

.method private parseHeCapPhyAttribute([B)Landroid/util/Pair;
    .registers 4

    if-eqz p1, :cond_26

    .line 899
    array-length p0, p1

    const/16 v0, 0x9

    if-ge p0, v0, :cond_8

    goto :goto_26

    :cond_8
    const/4 p0, 0x0

    .line 902
    aget-byte p1, p1, p0

    and-int/lit8 v0, p1, 0x8

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    move v0, v1

    goto :goto_13

    :cond_12
    move v0, p0

    :goto_13
    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_18

    move p0, v1

    .line 904
    :cond_18
    new-instance p1, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 900
    :cond_26
    :goto_26
    new-instance p0, Landroid/util/Pair;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0, p1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private parseHeMcsSetAttribute([B)Landroid/util/Pair;
    .registers 6

    const/4 v0, 0x0

    .line 864
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz p1, :cond_3a

    .line 863
    array-length v2, p1

    const/4 v3, 0x4

    if-ge v2, v3, :cond_c

    goto :goto_3a

    .line 866
    :cond_c
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 868
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 869
    invoke-direct {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseMcsMap(I)I

    move-result v0

    const/4 v2, 0x2

    .line 871
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    and-int/2addr p1, v1

    .line 872
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseMcsMap(I)I

    move-result p0

    .line 874
    new-instance p1, Landroid/util/Pair;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 864
    :cond_3a
    :goto_3a
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private parseHtMcsSetAttribute([B)Landroid/util/Pair;
    .registers 6

    const/4 p0, 0x0

    .line 822
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz p1, :cond_46

    .line 821
    array-length v1, p1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_d

    goto :goto_46

    :cond_d
    const/4 v0, 0x4

    :goto_e
    const/4 v1, 0x1

    if-lt v0, v1, :cond_1b

    add-int/lit8 v2, v0, -0x1

    .line 827
    aget-byte v2, p1, v2

    if-eqz v2, :cond_18

    goto :goto_1c

    :cond_18
    add-int/lit8 v0, v0, -0x1

    goto :goto_e

    :cond_1b
    move v0, v1

    :goto_1c
    const/16 v2, 0xc

    .line 834
    aget-byte p1, p1, v2

    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_26

    move v2, v1

    goto :goto_27

    :cond_26
    move v2, p0

    :goto_27
    shr-int/lit8 v3, p1, 0x1

    and-int/2addr v3, v1

    if-eqz v3, :cond_2d

    move p0, v1

    :cond_2d
    if-eqz v2, :cond_37

    if-eqz p0, :cond_37

    shr-int/lit8 p0, p1, 0x2

    and-int/lit8 p0, p0, 0x3

    add-int/2addr p0, v1

    goto :goto_38

    :cond_37
    move p0, v0

    .line 842
    :goto_38
    new-instance p1, Landroid/util/Pair;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 822
    :cond_46
    :goto_46
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v0, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private parseMcsMap(I)I
    .registers 4

    .line 0
    const/16 p0, 0x8

    :goto_2
    const/4 v0, 0x1

    if-lt p0, v0, :cond_13

    add-int/lit8 v0, p0, -0x1

    mul-int/lit8 v0, v0, 0x2

    shr-int v0, p1, v0

    const/4 v1, 0x3

    and-int/2addr v0, v1

    if-eq v0, v1, :cond_10

    return p0

    :cond_10
    add-int/lit8 p0, p0, -0x1

    goto :goto_2

    :cond_13
    return v0
.end method

.method private parseNestedBandAttr(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V
    .registers 5

    .line 682
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    .line 688
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz v1, :cond_17

    .line 690
    invoke-direct {p0, v1, p2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseFrequencies(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V

    :cond_17
    const/4 v1, 0x4

    .line 694
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 695
    iput-boolean v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211nSupported:Z

    :cond_24
    const/16 v1, 0x8

    .line 697
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 698
    iput-boolean v0, p2, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211acSupported:Z

    .line 702
    :cond_32
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseBandCapabilities(Ljava/util/Map;Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;)V

    return-void
.end method

.method private parseRadioChainInfos(Ljava/util/Map;)Ljava/util/List;
    .registers 6

    const/16 v0, 0x13

    .line 1286
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez p1, :cond_14

    .line 1288
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1292
    :cond_14
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_27

    .line 1294
    const-string p0, "Nl80211Utils"

    const-string p1, "Failed to get nested radio chain info attributes"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1295
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1298
    :cond_27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1299
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_34
    :goto_34
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1300
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Short;

    .line 1301
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getByteBufferAsByte(Ljava/nio/ByteBuffer;)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_34

    .line 1303
    new-instance v3, Lcom/android/server/wifi/nl80211/RadioChainInfo;

    invoke-virtual {v2}, Ljava/lang/Short;->shortValue()S

    move-result v2

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    invoke-direct {v3, v2, v1}, Lcom/android/server/wifi/nl80211/RadioChainInfo;-><init>(II)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_34

    :cond_67
    return-object v0
.end method

.method private parseScanCapabilities(Ljava/util/List;)Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;
    .registers 15

    .line 921
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    move-object v0, p1

    move-object v1, v0

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    move-object v5, v4

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    if-nez v0, :cond_1f

    const/16 v0, 0x2b

    .line 923
    invoke-virtual {v6, v0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsByte(S)Ljava/lang/Byte;

    move-result-object v0

    :cond_1f
    if-nez v1, :cond_27

    const/16 v1, 0x7b

    .line 927
    invoke-virtual {v6, v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsByte(S)Ljava/lang/Byte;

    move-result-object v1

    :cond_27
    if-nez v2, :cond_2f

    const/16 v2, 0x85

    .line 931
    invoke-virtual {v6, v2}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsByte(S)Ljava/lang/Byte;

    move-result-object v2

    :cond_2f
    if-nez v3, :cond_37

    const/16 v3, 0xde

    .line 934
    invoke-virtual {v6, v3}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsInteger(S)Ljava/lang/Integer;

    move-result-object v3

    :cond_37
    if-nez v4, :cond_3f

    const/16 v4, 0xdf

    .line 938
    invoke-virtual {v6, v4}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsInteger(S)Ljava/lang/Integer;

    move-result-object v4

    :cond_3f
    if-nez v5, :cond_b

    const/16 v5, 0xe0

    .line 942
    invoke-virtual {v6, v5}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsInteger(S)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_b

    :cond_48
    if-eqz v0, :cond_87

    if-eqz v1, :cond_87

    if-nez v2, :cond_4f

    goto :goto_87

    .line 953
    :cond_4f
    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v7

    .line 954
    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v8

    .line 955
    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v9

    const/4 p0, 0x0

    if-eqz v3, :cond_70

    .line 959
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    move v10, p1

    goto :goto_71

    :cond_70
    move v10, p0

    :goto_71
    if-eqz v4, :cond_79

    .line 964
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result p1

    move v11, p1

    goto :goto_7a

    :cond_79
    move v11, p0

    :goto_7a
    if-eqz v5, :cond_80

    .line 969
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :cond_80
    move v12, p0

    .line 972
    new-instance v6, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    invoke-direct/range {v6 .. v12}, Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;-><init>(IIIIII)V

    return-object v6

    .line 950
    :cond_87
    :goto_87
    const-string p0, "Nl80211Utils"

    const-string v0, "parseScanCapabilities: Failed to get mandatory scan capabilities"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method

.method private parseScanResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/NativeScanResult;
    .registers 15

    const/16 v0, 0x2f

    .line 1135
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    const/4 v0, 0x0

    .line 1136
    const-string v1, "Nl80211Utils"

    if-nez p1, :cond_11

    .line 1137
    const-string p0, "No BSS attribute in scan result"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1141
    :cond_11
    invoke-static {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_1d

    .line 1143
    const-string p0, "Empty BSS attribute in scan result"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_1d
    const/4 v2, 0x1

    .line 1148
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez v3, :cond_30

    .line 1150
    const-string p0, "No BSSID attribute in scan result"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1153
    :cond_30
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    if-nez v3, :cond_3c

    .line 1155
    const-string p0, "Failed to parse BSSID attribute"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1158
    :cond_3c
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    const/4 v4, 0x2

    .line 1161
    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v5

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez v5, :cond_53

    .line 1163
    const-string p0, "No FREQUENCY attribute in scan result"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1166
    :cond_53
    invoke-virtual {v5}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v5

    if-nez v5, :cond_5f

    .line 1168
    const-string p0, "Failed to parse FREQUENCY attribute"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_5f
    const/4 v6, 0x6

    .line 1173
    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez v6, :cond_72

    .line 1175
    const-string p0, "No INFORMATION_ELEMENTS attribute in scan result"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1178
    :cond_72
    invoke-virtual {v6}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    if-nez v6, :cond_7e

    .line 1180
    const-string p0, "Failed to parse INFORMATION_ELEMENTS attribute"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1183
    :cond_7e
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    .line 1186
    invoke-direct {p0, v6}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getSsidFromIe([B)[B

    move-result-object v7

    if-nez v7, :cond_8e

    .line 1188
    const-string p0, "SSID not found in IE"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1193
    :cond_8e
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getBssTimestampMicroseconds(Ljava/util/Map;)Ljava/lang/Long;

    move-result-object v8

    if-nez v8, :cond_9a

    .line 1195
    const-string p0, "Failed to parse timestamp"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_9a
    const/4 v9, 0x7

    .line 1200
    invoke-static {v9}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v9

    invoke-interface {p1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    .line 1201
    const-string v10, "No SIGNAL_MBM attribute in scan result"

    if-nez v9, :cond_ad

    .line 1202
    invoke-static {v1, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1205
    :cond_ad
    invoke-virtual {v9}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v9

    .line 1206
    const-string v11, "Failed to parse SIGNAL_MBM attribute"

    if-nez v9, :cond_b9

    .line 1207
    invoke-static {v1, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_b9
    const/4 v12, 0x5

    .line 1212
    invoke-static {v12}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v12

    invoke-interface {p1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-nez v12, :cond_ca

    .line 1214
    invoke-static {v1, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1217
    :cond_ca
    invoke-virtual {v12}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-direct {p0, v10}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getByteBufferAsShort(Ljava/nio/ByteBuffer;)Ljava/lang/Short;

    move-result-object v10

    if-nez v10, :cond_d8

    .line 1219
    invoke-static {v1, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_d8
    const/16 v0, 0x9

    .line 1225
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x0

    if-eqz v0, :cond_fc

    .line 1227
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_f3

    .line 1229
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v11

    if-eq v11, v4, :cond_fb

    .line 1230
    :cond_f3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_fa

    goto :goto_fb

    :cond_fa
    move v2, v1

    :cond_fb
    :goto_fb
    move v1, v2

    .line 1234
    :cond_fc
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseRadioChainInfos(Ljava/util/Map;)Ljava/util/List;

    move-result-object p0

    .line 1236
    new-instance p1, Lcom/android/server/wifi/nl80211/NativeScanResult;

    invoke-direct {p1}, Lcom/android/server/wifi/nl80211/NativeScanResult;-><init>()V

    .line 1237
    iput-object v7, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->ssid:[B

    .line 1238
    iput-object v3, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->bssid:[B

    .line 1239
    iput-object v6, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->infoElement:[B

    .line 1240
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->frequency:I

    .line 1241
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->signalMbm:I

    .line 1242
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->tsf:J

    .line 1243
    invoke-virtual {v10}, Ljava/lang/Short;->shortValue()S

    move-result v0

    int-to-char v0, v0

    iput v0, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->capability:I

    .line 1244
    iput-boolean v1, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->associated:Z

    .line 1245
    iput-object p0, p1, Lcom/android/server/wifi/nl80211/NativeScanResult;->radioChainInfos:Ljava/util/List;

    return-object p1
.end method

.method private parseVhtCapAttribute(Ljava/lang/Integer;)Landroid/util/Pair;
    .registers 4

    if-nez p1, :cond_a

    .line 891
    new-instance p0, Landroid/util/Pair;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0, p1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    .line 892
    :cond_a
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    and-int/lit8 p0, p0, 0x4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_16

    move p0, v1

    goto :goto_17

    :cond_16
    move p0, v0

    .line 893
    :goto_17
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_20

    move v0, v1

    .line 894
    :cond_20
    new-instance p1, Landroid/util/Pair;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method private parseVhtMcsSetAttribute([B)Landroid/util/Pair;
    .registers 6

    const/4 v0, 0x0

    .line 848
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz p1, :cond_3b

    .line 847
    array-length v2, p1

    const/16 v3, 0x8

    if-ge v2, v3, :cond_d

    goto :goto_3b

    .line 850
    :cond_d
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 852
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 853
    invoke-direct {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseMcsMap(I)I

    move-result v0

    const/4 v2, 0x4

    .line 855
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result p1

    and-int/2addr p1, v1

    .line 856
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseMcsMap(I)I

    move-result p0

    .line 858
    new-instance p1, Landroid/util/Pair;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 848
    :cond_3b
    :goto_3b
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method


# virtual methods
.method public abortScan(I)V
    .registers 6

    .line 1390
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v2, 0x72

    const/4 v3, 0x4

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    .line 1392
    new-instance v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1398
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p0

    .line 1399
    const-string p1, "Nl80211Utils"

    if-nez p0, :cond_25

    .line 1400
    const-string p0, "Failed to send ABORT_SCAN"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1404
    :cond_25
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 1405
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ABORT_SCAN failed with error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getErrorCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_40
    return-void
.end method

.method public clearWiphyInfoCaches()V
    .registers 2

    .line 1703
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyInfo:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 1704
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyIndexes:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public getCountryCode(I)Ljava/lang/String;
    .registers 5

    .line 1680
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v2, 0x1f

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    .line 1681
    new-instance v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1683
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p0

    .line 1684
    const-string p1, "Nl80211Utils"

    if-eqz p0, :cond_3d

    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result v0

    if-nez v0, :cond_3d

    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessage()Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    if-nez v0, :cond_2b

    goto :goto_3d

    .line 1690
    :cond_2b
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessage()Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object p0

    const/16 v0, 0x21

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsString(S)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3c

    .line 1692
    const-string v0, "Failed to get NL80211_ATTR_REG_ALPHA2"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3c
    return-object p0

    .line 1685
    :cond_3d
    :goto_3d
    const-string p0, "Failed to send NL80211_CMD_GET_REG"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getInterfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;
    .registers 5

    .line 1077
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getInterfaces()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_f

    .line 1079
    const-string p0, "Nl80211Utils"

    const-string p1, "Failed to get interfaces"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1083
    :cond_f
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    .line 1084
    iget-object v2, v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->name:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    return-object v1

    :cond_28
    return-object v0
.end method

.method public getInterfaces()Ljava/util/List;
    .registers 8

    .line 1035
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x5

    const/16 v3, 0x300

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    const/4 v1, 0x0

    .line 1038
    const-string v2, "Nl80211Utils"

    if-nez v0, :cond_17

    .line 1039
    const-string p0, "Failed to create GET_INTERFACE request"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 1043
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p0

    if-eqz p0, :cond_8f

    .line 1044
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_8f

    .line 1049
    :cond_26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1050
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessages()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_33
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    .line 1051
    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getCommand()S

    move-result v3

    const/4 v4, 0x7

    if-eq v3, v4, :cond_5c

    .line 1052
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Wrong command in response to GET_INTERFACE: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getCommand()S

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    :cond_5c
    const/4 v3, 0x1

    .line 1056
    invoke-virtual {v1, v3}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsInteger(S)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    .line 1057
    invoke-virtual {v1, v4}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsInteger(S)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x4

    .line 1058
    invoke-virtual {v1, v5}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsString(S)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    .line 1059
    invoke-virtual {v1, v6}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsByteArray(S)[B

    move-result-object v1

    if-eqz v4, :cond_88

    if-eqz v5, :cond_88

    if-nez v1, :cond_77

    goto :goto_88

    .line 1066
    :cond_77
    new-instance v6, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v6, v4, v3, v5, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;-><init>(IILjava/lang/String;[B)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 1062
    :cond_88
    :goto_88
    const-string v1, "Malformed NEW_INTERFACE response: missing attributes"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    :cond_8e
    return-object v0

    .line 1045
    :cond_8f
    :goto_8f
    const-string p0, "Failed to get response for NL80211_CMD_GET_INTERFACE"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public getScanResults(Ljava/lang/String;)Ljava/util/List;
    .registers 6

    .line 1096
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1098
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getIfaceIndex(Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_10

    .line 1100
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1103
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    new-instance v1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    filled-new-array {v1}, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    const/16 v1, 0x20

    const/16 v2, 0x300

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object p1

    .line 1107
    const-string v0, "Nl80211Utils"

    if-nez p1, :cond_33

    .line 1108
    const-string p0, "Failed to create GET_SCAN request"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1109
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1112
    :cond_33
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p1

    if-eqz p1, :cond_6f

    .line 1113
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result v1

    if-eqz v1, :cond_42

    goto :goto_6f

    .line 1119
    :cond_42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1120
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessages()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4f
    :goto_4f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    .line 1121
    invoke-virtual {v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getCommand()S

    move-result v2

    const/16 v3, 0x22

    if-eq v2, v3, :cond_64

    goto :goto_4f

    .line 1125
    :cond_64
    invoke-direct {p0, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseScanResult(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/NativeScanResult;

    move-result-object v1

    if-eqz v1, :cond_4f

    .line 1127
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4f

    :cond_6e
    return-object v0

    .line 1114
    :cond_6f
    :goto_6f
    const-string p0, "Failed to send GET_SCAN"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1115
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public getStationInfo(I[B)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;
    .registers 8

    .line 1416
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1418
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v2, 0x11

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    .line 1420
    const-string v1, "Nl80211Utils"

    const/4 v2, 0x0

    if-nez v0, :cond_19

    .line 1421
    const-string p0, "Failed to create GET_STATION request"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1426
    :cond_19
    new-instance v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v4, 0x3

    invoke-direct {v3, v4, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1427
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v3, 0x6

    invoke-direct {p1, v3, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1429
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p1

    if-eqz p1, :cond_115

    .line 1430
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result p2

    if-nez p2, :cond_115

    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessage()Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object p2

    if-nez p2, :cond_41

    goto/16 :goto_115

    .line 1435
    :cond_41
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessage()Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object p1

    .line 1436
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getCommand()S

    move-result p2

    const/16 v0, 0x13

    if-eq p2, v0, :cond_63

    .line 1437
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Wrong command in response to a get station request: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getCommand()S

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_63
    const/16 p2, 0x15

    .line 1441
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p2

    if-nez p2, :cond_71

    .line 1443
    const-string p0, "Failed to get NL80211_ATTR_STA_INFO"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1447
    :cond_71
    invoke-static {p2}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getInnerNestedAttributes(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Ljava/util/Map;

    move-result-object p2

    if-nez p2, :cond_7d

    .line 1449
    const-string p0, "Empty STA_INFO attribute"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_7d
    const/16 v0, 0xa

    .line 1453
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v3, 0xc

    .line 1454
    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v4, 0x7

    .line 1455
    invoke-static {v4}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    if-eqz v0, :cond_a7

    .line 1457
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v0

    goto :goto_a8

    :cond_a7
    move-object v0, v2

    :goto_a8
    if-eqz v3, :cond_af

    .line 1458
    invoke-virtual {v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v3

    goto :goto_b0

    :cond_af
    move-object v3, v2

    :goto_b0
    if-eqz v4, :cond_bb

    .line 1460
    invoke-virtual {v4}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getByteBufferAsByte(Ljava/nio/ByteBuffer;)Ljava/lang/Byte;

    move-result-object v4

    goto :goto_bc

    :cond_bb
    move-object v4, v2

    :goto_bc
    if-eqz v0, :cond_103

    if-eqz v3, :cond_103

    if-nez v4, :cond_c3

    goto :goto_103

    .line 1467
    :cond_c3
    new-instance p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;

    invoke-direct {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;-><init>()V

    .line 1468
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->setTxPackets(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;

    move-result-object p1

    .line 1469
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->setTxFailed(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;

    move-result-object p1

    .line 1470
    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->setSignalDbm(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;

    move-result-object p1

    const/16 v0, 0x8

    .line 1472
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getBitrateFromStaAttr(Ljava/util/Map;S)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_ef

    .line 1474
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->setTxBitrate100Kbps(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;

    :cond_ef
    const/16 v0, 0xe

    .line 1477
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getBitrateFromStaAttr(Ljava/util/Map;S)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_fe

    .line 1479
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->setRxBitrate100Kbps(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;

    .line 1482
    :cond_fe
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo$Builder;->build()Lcom/android/server/wifi/nl80211/Nl80211Utils$StationInfo;

    move-result-object p0

    return-object p0

    .line 1463
    :cond_103
    :goto_103
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to get mandatory station info attributes from "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1431
    :cond_115
    :goto_115
    const-string p0, "Failed to send NL80211_CMD_GET_STATION or received error response"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method public getWiphyIndex(Ljava/lang/String;)I
    .registers 4

    .line 558
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 560
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyIndexes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 561
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyIndexes:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 564
    :cond_18
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getInterfaceInfo(Ljava/lang/String;)Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;

    move-result-object v0

    if-nez v0, :cond_20

    const/4 p0, -0x1

    return p0

    .line 569
    :cond_20
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyIndexes:Ljava/util/Map;

    iget v1, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    iget p0, v0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    return p0
.end method

.method public getWiphyInfo(I)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;
    .registers 9

    .line 492
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyInfo:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 493
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyInfo:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    return-object p0

    .line 498
    :cond_11
    new-instance v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 499
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->isSplitWiphyDumpSupported()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 500
    new-instance v2, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v3, 0x0

    new-array v3, v3, [B

    const/16 v4, 0xae

    invoke-direct {v2, v4, v3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    .line 502
    iget-object v3, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/16 v4, 0x300

    filled-new-array {v0, v2}, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    invoke-virtual {v3, v1, v4, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    goto :goto_3e

    .line 505
    :cond_34
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    filled-new-array {v0}, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(S[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    .line 509
    :goto_3e
    iget-object v2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object v0

    .line 510
    const-string v2, "Nl80211Utils"

    const/4 v3, 0x0

    if-eqz v0, :cond_a7

    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result v4

    if-eqz v4, :cond_50

    goto :goto_a7

    .line 516
    :cond_50
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessages()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_58
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_96

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    .line 517
    invoke-virtual {v5, v1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttribute(S)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object v5

    if-nez v5, :cond_70

    .line 519
    const-string p0, "getWiphyInfo: wiphy dump did not contain wiphy attr"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 523
    :cond_70
    invoke-virtual {v5}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;->getValueAsInteger()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_7c

    .line 524
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eq v6, p1, :cond_58

    .line 525
    :cond_7c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "getWiphyInfo: wiphy index for wiphy dump was "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " but expected "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 531
    :cond_96
    invoke-virtual {v0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getMessages()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseWiphyInfo(Ljava/util/List;)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    move-result-object v0

    if-eqz v0, :cond_a6

    .line 533
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mCachedWiphyInfo:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v0

    :cond_a6
    return-object v3

    .line 511
    :cond_a7
    :goto_a7
    const-string p0, "getWiphyInfo: Failed to send NL80211_CMD_GET_WIPHY"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method public initialize()V
    .registers 3

    .line 475
    invoke-direct {p0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->getProtocolFeatures()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 477
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    iput-boolean v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mSupportsSplitWiphyDump:Z

    return-void
.end method

.method public isSplitWiphyDumpSupported()Z
    .registers 1

    .line 484
    iget-boolean p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mSupportsSplitWiphyDump:Z

    return p0
.end method

.method public parseWiphyInfo(Ljava/util/List;)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;
    .registers 10

    .line 580
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 581
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    return-object v1

    .line 585
    :cond_b
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "Nl80211Utils"

    if-eqz v2, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    .line 586
    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getCommand()S

    move-result v4

    const/4 v5, 0x3

    if-eq v4, v5, :cond_f

    .line 587
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "parseWiphyInfo: Received unexpected command: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getCommand()S

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 592
    :cond_3a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseBandInfo(Ljava/util/List;)Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;

    move-result-object v0

    if-nez v0, :cond_46

    .line 594
    const-string p0, "Failed to parse band info"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 598
    :cond_46
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->parseScanCapabilities(Ljava/util/List;)Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;

    move-result-object v2

    if-nez v2, :cond_52

    .line 600
    const-string p0, "Failed to parse scan capabilities"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 608
    :cond_52
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v4, v1

    move-object v5, v4

    move-object v6, v5

    :cond_59
    :goto_59
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    if-nez v4, :cond_6d

    const/16 v4, 0x8f

    .line 610
    invoke-virtual {v7, v4}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsInteger(S)Ljava/lang/Integer;

    move-result-object v4

    :cond_6d
    if-nez v5, :cond_75

    const/16 v5, 0xd9

    .line 613
    invoke-virtual {v7, v5}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsByteArray(S)[B

    move-result-object v5

    :cond_75
    if-nez v6, :cond_59

    const/16 v6, 0x13c

    .line 617
    invoke-virtual {v7, v6}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->getAttributeValueAsShort(S)Ljava/lang/Short;

    move-result-object v6

    goto :goto_59

    :cond_7e
    if-nez v4, :cond_86

    .line 622
    const-string p0, "Failed to get NL80211_ATTR_FEATURE_FLAGS"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_86
    if-nez v5, :cond_8b

    const/4 p1, 0x0

    .line 627
    new-array v5, p1, [B

    .line 629
    :cond_8b
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->createWiphyFeatures(I[B)Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;

    move-result-object p0

    if-nez v6, :cond_9a

    const/4 p1, 0x1

    .line 632
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    .line 634
    :cond_9a
    new-instance p1, Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;

    invoke-virtual {v6}, Ljava/lang/Short;->shortValue()S

    move-result v1

    invoke-direct {p1, v1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;-><init>(I)V

    .line 636
    new-instance v1, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;

    invoke-direct {v1, v0, v2, p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyInfo;-><init>(Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;Lcom/android/server/wifi/nl80211/Nl80211Utils$ScanCapabilities;Lcom/android/server/wifi/nl80211/Nl80211Utils$WiphyFeatures;Lcom/android/server/wifi/nl80211/Nl80211Utils$DriverCapabilities;)V

    return-object v1
.end method

.method public startPnoScan(ILjava/util/List;JIIZZZLjava/util/List;Ljava/util/List;Ljava/util/List;)I
    .registers 20

    move-object/from16 v0, p10

    .line 1515
    iget-object v1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v2, 0x0

    new-array v3, v2, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v4, 0x4b

    const/4 v5, 0x4

    invoke-virtual {v1, v4, v5, v3}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v1

    const/4 v3, -0x1

    .line 1517
    const-string v4, "Nl80211Utils"

    if-nez v1, :cond_19

    .line 1518
    const-string p0, "Failed to create START_SCHED_SCAN request"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 1523
    :cond_19
    new-instance v5, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v6, 0x3

    invoke-direct {v5, v6, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {v1, v5}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1526
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_30

    .line 1527
    invoke-direct {p0, p2}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->createSchedScanIntervalAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    goto :goto_3b

    .line 1529
    :cond_30
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 p2, 0x77

    long-to-int p3, p3

    invoke-direct {p1, p2, p3}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1534
    :goto_3b
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_46

    .line 1536
    new-array p1, v2, [B

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1538
    :cond_46
    invoke-direct {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->createNestedSsidsAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1541
    invoke-interface/range {p11 .. p11}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5c

    move-object/from16 p1, p11

    .line 1542
    invoke-direct {p0, p1, p6}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->createSchedScanMatchAttribute(Ljava/util/List;I)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1546
    :cond_5c
    invoke-interface/range {p12 .. p12}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6b

    move-object/from16 p1, p12

    .line 1547
    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->createNestedFrequenciesAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    :cond_6b
    const/16 p1, 0x8

    if-eqz p9, :cond_8f

    .line 1553
    new-array p2, p1, [B

    .line 1554
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p3

    .line 1555
    invoke-virtual {p3, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    sub-int/2addr p5, p6

    int-to-byte p4, p5

    .line 1556
    invoke-virtual {p3, p4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1557
    new-instance p3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 p4, 0xf7

    invoke-direct {p3, p4, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(S[B)V

    invoke-virtual {v1, p3}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    :cond_8f
    if-eqz p7, :cond_92

    move v2, p1

    :cond_92
    if-eqz p8, :cond_96

    or-int/lit16 v2, v2, 0x200

    :cond_96
    if-eqz v2, :cond_a2

    .line 1570
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 p2, 0x9e

    invoke-direct {p1, p2, v2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1573
    :cond_a2
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p1

    if-nez p1, :cond_b0

    .line 1575
    const-string p0, "Failed to send NL80211_CMD_START_SCHED_SCAN"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 1578
    :cond_b0
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getErrorCode()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->convertStdErrNumToScanStatus(I)I

    move-result p0

    return p0
.end method

.method public stopPnoScan(I)Z
    .registers 7

    .line 1648
    iget-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v1, 0x0

    new-array v2, v1, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v3, 0x4c

    const/4 v4, 0x4

    invoke-virtual {v0, v3, v4, v2}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object v0

    .line 1650
    const-string v2, "Nl80211Utils"

    if-nez v0, :cond_16

    .line 1651
    const-string p0, "Failed to create STOP_SCHED_SCAN request"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1656
    :cond_16
    new-instance v3, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v4, 0x3

    invoke-direct {v3, v4, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1658
    iget-object p0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p0

    if-nez p0, :cond_2d

    .line 1660
    const-string p0, "Failed to send NL80211_CMD_STOP_SCHED_SCAN"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1664
    :cond_2d
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->isError()Z

    move-result p1

    if-eqz p1, :cond_57

    .line 1665
    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getErrorCode()I

    move-result p1

    sget v0, Landroid/system/OsConstants;->ENOENT:I

    if-ne p1, v0, :cond_41

    .line 1666
    const-string p0, "Scheduled scan is not running!"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_56

    .line 1668
    :cond_41
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "STOP_SCHED_SCAN failed with error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getErrorCode()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_56
    return v1

    :cond_57
    const/4 p0, 0x1

    return p0
.end method

.method public triggerScan(IILjava/util/Set;Ljava/util/List;[B)I
    .registers 9

    .line 1339
    iget-object p5, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 v1, 0x21

    const/4 v2, 0x4

    .line 1340
    invoke-virtual {p5, v1, v2, v0}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->createNl80211Request(SS[Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;

    move-result-object p5

    .line 1343
    new-instance v0, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p1}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    .line 1344
    invoke-virtual {p5, v0}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    if-eqz p4, :cond_1e

    .line 1348
    invoke-direct {p0, p4}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->createNestedSsidsAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    .line 1349
    invoke-virtual {p5, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    :cond_1e
    if-eqz p3, :cond_32

    .line 1354
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_32

    .line 1355
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->createNestedFrequenciesAttribute(Ljava/util/List;)Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    move-result-object p1

    .line 1356
    invoke-virtual {p5, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1359
    :cond_32
    new-instance p1, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;

    const/16 p3, 0x9e

    invoke-direct {p1, p3, p2}, Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;-><init>(SI)V

    invoke-virtual {p5, p1}, Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;->addAttribute(Lcom/android/wifi/x/com/android/net/module/util/netlink/StructNlAttr;)V

    .line 1361
    iget-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils;->mNl80211Proxy:Lcom/android/server/wifi/nl80211/Nl80211Proxy;

    invoke-virtual {p1, p5}, Lcom/android/server/wifi/nl80211/Nl80211Proxy;->sendMessageAndReceiveResponse(Lcom/android/server/wifi/nl80211/GenericNetlinkMsg;)Lcom/android/server/wifi/nl80211/Nl80211Response;

    move-result-object p1

    if-nez p1, :cond_4d

    .line 1363
    const-string p0, "Nl80211Utils"

    const-string p1, "Failed to send NL80211_CMD_TRIGGER_SCAN"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    .line 1367
    :cond_4d
    invoke-virtual {p1}, Lcom/android/server/wifi/nl80211/Nl80211Response;->getErrorCode()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/nl80211/Nl80211Utils;->convertStdErrNumToScanStatus(I)I

    move-result p0

    return p0
.end method
