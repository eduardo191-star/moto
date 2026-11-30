.class public Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mCenterFreqIndex1:I

.field private mCenterFreqIndex2:I

.field private mChannelMode:I

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 554
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 556
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mPresent:Z

    .line 557
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mChannelMode:I

    .line 558
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex1:I

    .line 559
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex2:I

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 5

    .line 623
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xc0

    if-ne v0, v1, :cond_33

    .line 626
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_2a

    const/4 v0, 0x1

    .line 629
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mPresent:Z

    .line 630
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v2, 0x0

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mChannelMode:I

    .line 631
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex1:I

    .line 632
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v0, 0x2

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex2:I

    return-void

    .line 627
    :cond_2a
    iget-object p0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    const-string p1, "Invalid VHT_OPERATION len: "

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void

    .line 624
    :cond_33
    const-string p0, "Element id is not VHT_OPERATION, : "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public getCenterFreq0()I
    .registers 2

    .line 596
    iget v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex1:I

    if-eqz v0, :cond_f

    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mChannelMode:I

    if-nez p0, :cond_9

    goto :goto_f

    :cond_9
    const/4 p0, 0x2

    .line 599
    invoke-static {v0, p0}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x0

    return p0
.end method

.method public getCenterFreq1()I
    .registers 2

    .line 611
    iget v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex2:I

    if-eqz v0, :cond_f

    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mChannelMode:I

    if-nez p0, :cond_9

    goto :goto_f

    :cond_9
    const/4 p0, 0x2

    .line 614
    invoke-static {v0, p0}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x0

    return p0
.end method

.method public getChannelWidth()I
    .registers 2

    .line 575
    iget v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mChannelMode:I

    if-nez v0, :cond_6

    const/4 p0, -0x1

    return p0

    .line 578
    :cond_6
    iget v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex2:I

    if-nez v0, :cond_c

    const/4 p0, 0x2

    return p0

    .line 581
    :cond_c
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mCenterFreqIndex1:I

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 v0, 0x8

    if-ne p0, v0, :cond_19

    const/4 p0, 0x3

    return p0

    :cond_19
    const/4 p0, 0x4

    return p0
.end method

.method public isPresent()Z
    .registers 1

    .line 565
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtOperation;->mPresent:Z

    return p0
.end method
