.class public Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private m6GhzInfoPresent:Z

.field private mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

.field private mBssColorDisabled:Z

.field private mCenterFreqSeg0:I

.field private mCenterFreqSeg1:I

.field private mChannelWidth:I

.field private mPresent:Z

.field private mPrimaryChannel:I

.field private mTwtRequired:Z

.field private mVhtInfo:Landroid/net/wifi/ScanResult$InformationElement;

.field private mVhtInfoPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 639
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 653
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mPresent:Z

    .line 654
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mTwtRequired:Z

    .line 655
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfoPresent:Z

    .line 656
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    const/4 v0, 0x1

    .line 657
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mBssColorDisabled:Z

    .line 659
    sget-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_UNKNOWN:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    const/4 v0, 0x0

    .line 663
    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfo:Landroid/net/wifi/ScanResult$InformationElement;

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 11

    .line 784
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_cf

    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    const/16 v2, 0x24

    if-ne v0, v2, :cond_cf

    .line 790
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/4 v2, 0x6

    if-ge v0, v2, :cond_14

    goto/16 :goto_ce

    .line 798
    :cond_14
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v3, 0x0

    aget-byte v0, v0, v3

    and-int/lit8 v0, v0, 0x8

    const/4 v4, 0x1

    if-eqz v0, :cond_20

    move v0, v4

    goto :goto_21

    :cond_20
    move v0, v3

    :goto_21
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mTwtRequired:Z

    .line 799
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v4

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_2d

    move v0, v4

    goto :goto_2e

    :cond_2d
    move v0, v3

    :goto_2e
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfoPresent:Z

    .line 800
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v5, 0x2

    aget-byte v0, v0, v5

    and-int/2addr v0, v5

    if-eqz v0, :cond_3a

    move v0, v4

    goto :goto_3b

    :cond_3a
    move v0, v3

    :goto_3b
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    .line 801
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v4

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_47

    move v0, v4

    goto :goto_48

    :cond_47
    move v0, v3

    .line 802
    :goto_48
    iget-boolean v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfoPresent:Z

    const/4 v6, 0x3

    if-eqz v5, :cond_4f

    move v5, v6

    goto :goto_50

    :cond_4f
    move v5, v3

    :goto_50
    add-int/2addr v5, v2

    add-int/2addr v5, v0

    .line 803
    iget-boolean v7, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    const/4 v8, 0x5

    if-eqz v7, :cond_59

    move v7, v8

    goto :goto_5a

    :cond_59
    move v7, v3

    :goto_5a
    add-int/2addr v5, v7

    .line 804
    iget-object v7, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v7, v7, v6

    and-int/lit16 v7, v7, 0x80

    if-eqz v7, :cond_65

    move v7, v4

    goto :goto_66

    :cond_65
    move v7, v3

    :goto_66
    iput-boolean v7, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mBssColorDisabled:Z

    .line 807
    iget-object v7, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v7, v7

    if-ge v7, v5, :cond_6e

    goto :goto_ce

    .line 816
    :cond_6e
    iput-boolean v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mPresent:Z

    .line 818
    iget-boolean v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfoPresent:Z

    if-eqz v5, :cond_8e

    .line 819
    new-instance v5, Landroid/net/wifi/ScanResult$InformationElement;

    invoke-direct {v5}, Landroid/net/wifi/ScanResult$InformationElement;-><init>()V

    iput-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfo:Landroid/net/wifi/ScanResult$InformationElement;

    const/16 v7, 0xc0

    .line 820
    iput v7, v5, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    .line 821
    iget-object v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfo:Landroid/net/wifi/ScanResult$InformationElement;

    new-array v7, v8, [B

    iput-object v7, v5, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    .line 822
    iget-object v5, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    iget-object v7, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfo:Landroid/net/wifi/ScanResult$InformationElement;

    iget-object v7, v7, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {v5, v2, v7, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 825
    :cond_8e
    iget-boolean v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    if-eqz v5, :cond_ce

    .line 826
    iget-boolean v5, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfoPresent:Z

    if-eqz v5, :cond_97

    move v3, v6

    :cond_97
    add-int/2addr v3, v2

    add-int/2addr v3, v0

    .line 829
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/lit8 v2, v3, 0x1

    aget-byte v0, v0, v2

    and-int/2addr v0, v6

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mChannelWidth:I

    .line 830
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v2

    and-int/lit8 v0, v0, 0x38

    shr-int/2addr v0, v6

    if-nez v0, :cond_b0

    .line 833
    sget-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_INDOOR:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    goto :goto_b6

    :cond_b0
    if-ne v0, v4, :cond_b6

    .line 835
    sget-object v0, Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;->AP_TYPE_6GHZ_STANDARD_POWER:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    .line 837
    :cond_b6
    :goto_b6
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v0, v0, v3

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mPrimaryChannel:I

    .line 838
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/lit8 v2, v3, 0x2

    aget-byte v0, v0, v2

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mCenterFreqSeg0:I

    .line 839
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    add-int/2addr v3, v6

    aget-byte p1, p1, v3

    and-int/2addr p1, v1

    iput p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mCenterFreqSeg1:I

    :cond_ce
    :goto_ce
    return-void

    .line 786
    :cond_cf
    const-string p0, "Element id is not HE_OPERATION"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public getApType6GHz()Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;
    .registers 1

    .line 685
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mApType6GHz:Lcom/android/server/wifi/util/InformationElementUtil$ApType6GHz;

    return-object p0
.end method

.method public getCenterFreq0()I
    .registers 3

    .line 743
    iget-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 744
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mCenterFreqSeg0:I

    if-nez p0, :cond_a

    return v1

    :cond_a
    const/16 v0, 0x8

    .line 747
    invoke-static {p0, v0}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p0

    return p0

    :cond_11
    return v1
.end method

.method public getCenterFreq1()I
    .registers 3

    .line 760
    iget-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 761
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mCenterFreqSeg1:I

    if-nez p0, :cond_a

    return v1

    :cond_a
    const/16 v0, 0x8

    .line 764
    invoke-static {p0, v0}, Landroid/net/wifi/ScanResult;->convertChannelToFrequencyMhzIfSupported(II)I

    move-result p0

    return p0

    :cond_11
    return v1
.end method

.method public getChannelWidth()I
    .registers 3

    .line 714
    iget-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    if-nez v0, :cond_6

    const/4 p0, -0x1

    return p0

    .line 716
    :cond_6
    iget v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mChannelWidth:I

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return p0

    :cond_c
    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    return v1

    :cond_10
    const/4 v1, 0x2

    if-ne v0, v1, :cond_14

    return v1

    .line 722
    :cond_14
    iget v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mCenterFreqSeg1:I

    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mCenterFreqSeg0:I

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 v0, 0x8

    if-ne p0, v0, :cond_23

    const/4 p0, 0x3

    return p0

    :cond_23
    const/4 p0, 0x4

    return p0
.end method

.method public getVhtInfoElement()Landroid/net/wifi/ScanResult$InformationElement;
    .registers 1

    .line 699
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfo:Landroid/net/wifi/ScanResult$InformationElement;

    return-object p0
.end method

.method public is6GhzInfoPresent()Z
    .registers 1

    .line 706
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->m6GhzInfoPresent:Z

    return p0
.end method

.method public isBssColorEnabled()Z
    .registers 1

    .line 779
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mBssColorDisabled:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isPresent()Z
    .registers 1

    .line 669
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mPresent:Z

    return p0
.end method

.method public isTwtRequired()Z
    .registers 1

    .line 678
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mTwtRequired:Z

    return p0
.end method

.method public isVhtInfoPresent()Z
    .registers 1

    .line 691
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeOperation;->mVhtInfoPresent:Z

    return p0
.end method
