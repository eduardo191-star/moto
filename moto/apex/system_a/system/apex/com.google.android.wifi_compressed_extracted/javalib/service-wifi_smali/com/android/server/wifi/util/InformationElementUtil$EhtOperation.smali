.class public Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mCenterFreqSeg0:I

.field private mCenterFreqSeg1:I

.field private mChannelWidth:I

.field private mDisabledSubchannelBitmap:[B

.field private mDisabledSubchannelBitmapPresent:Z

.field private mEhtOperationInfoPresent:Z

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 847
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 862
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mPresent:Z

    .line 863
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mEhtOperationInfoPresent:Z

    .line 864
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mDisabledSubchannelBitmapPresent:Z

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 9

    .line 966
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_70

    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    const/16 v2, 0x6a

    if-ne v0, v2, :cond_70

    .line 971
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/4 v2, 0x5

    if-ge v0, v2, :cond_13

    goto :goto_6f

    .line 979
    :cond_13
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v3, 0x0

    aget-byte v0, v0, v3

    const/4 v4, 0x1

    and-int/2addr v0, v4

    if-eqz v0, :cond_1e

    move v0, v4

    goto :goto_1f

    :cond_1e
    move v0, v3

    :goto_1f
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mEhtOperationInfoPresent:Z

    .line 980
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v3

    const/4 v5, 0x2

    and-int/2addr v0, v5

    if-eqz v0, :cond_2b

    move v0, v4

    goto :goto_2c

    :cond_2b
    move v0, v3

    :goto_2c
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mDisabledSubchannelBitmapPresent:Z

    .line 982
    iget-boolean v6, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mEhtOperationInfoPresent:Z

    if-eqz v6, :cond_38

    if-eqz v0, :cond_36

    move v0, v2

    goto :goto_39

    :cond_36
    const/4 v0, 0x3

    goto :goto_39

    :cond_38
    move v0, v3

    :goto_39
    add-int/2addr v0, v2

    .line 985
    iget-object v6, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v6, v6

    if-ge v6, v0, :cond_40

    goto :goto_6f

    .line 992
    :cond_40
    iput-boolean v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mPresent:Z

    .line 994
    iget-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mEhtOperationInfoPresent:Z

    if-eqz v0, :cond_5e

    .line 995
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v2

    and-int/lit8 v0, v0, 0xf

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mChannelWidth:I

    .line 996
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v2, 0x6

    aget-byte v0, v0, v2

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mCenterFreqSeg0:I

    .line 998
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v2, 0x7

    aget-byte v0, v0, v2

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mCenterFreqSeg1:I

    .line 1002
    :cond_5e
    iget-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mDisabledSubchannelBitmapPresent:Z

    if-eqz v0, :cond_6f

    .line 1003
    new-array v0, v5, [B

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mDisabledSubchannelBitmap:[B

    .line 1004
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/16 v0, 0x8

    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mDisabledSubchannelBitmap:[B

    invoke-static {p1, v0, p0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_6f
    :goto_6f
    return-void

    .line 968
    :cond_70
    const-string p0, "Element id is not EHT_OPERATION"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public getCenterFreq0(I)I
    .registers 2

    .line 937
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mCenterFreqSeg0:I

    if-eqz p0, :cond_c

    if-nez p1, :cond_7

    goto :goto_c

    .line 940
    :cond_7
    invoke-static {p0, p1}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p0

    return p0

    :cond_c
    :goto_c
    const/4 p0, -0x1

    return p0
.end method

.method public getCenterFreq1(I)I
    .registers 2

    .line 956
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mCenterFreqSeg1:I

    if-eqz p0, :cond_c

    if-nez p1, :cond_7

    goto :goto_c

    .line 959
    :cond_7
    invoke-static {p0, p1}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p0

    return p0

    :cond_c
    :goto_c
    const/4 p0, -0x1

    return p0
.end method

.method public getChannelWidth()I
    .registers 2

    .line 912
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mChannelWidth:I

    if-eqz p0, :cond_15

    const/4 v0, 0x1

    if-eq p0, v0, :cond_14

    const/4 v0, 0x2

    if-eq p0, v0, :cond_14

    const/4 v0, 0x3

    if-eq p0, v0, :cond_14

    const/4 v0, 0x4

    if-eq p0, v0, :cond_12

    const/4 p0, -0x1

    return p0

    :cond_12
    const/4 p0, 0x5

    return p0

    :cond_14
    return v0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public getDisabledSubchannelBitmap()[B
    .registers 1

    .line 896
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mDisabledSubchannelBitmap:[B

    return-object p0
.end method

.method public isEhtOperationInfoPresent()Z
    .registers 1

    .line 882
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mEhtOperationInfoPresent:Z

    return p0
.end method

.method public isPresent()Z
    .registers 1

    .line 874
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$EhtOperation;->mPresent:Z

    return p0
.end method
