.class public Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mMaxNumberSpatialStreams:I

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1015
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 1016
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;->mMaxNumberSpatialStreams:I

    const/4 v0, 0x0

    .line 1017
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;->mPresent:Z

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 7

    .line 1032
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0x2d

    if-ne v0, v1, :cond_3a

    .line 1035
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_e

    return-void

    .line 1041
    :cond_e
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v1, 0x3

    aget-byte v0, v0, v1

    .line 1042
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v2, 0x4

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    .line 1043
    iget-object v3, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v4, 0x5

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    .line 1044
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v4, 0x6

    aget-byte p1, p1, v4

    and-int/lit16 p1, p1, 0xff

    const/4 v4, 0x1

    if-lez p1, :cond_2d

    move v1, v2

    goto :goto_35

    :cond_2d
    if-lez v3, :cond_30

    goto :goto_35

    :cond_30
    if-lez v0, :cond_34

    const/4 v1, 0x2

    goto :goto_35

    :cond_34
    move v1, v4

    .line 1053
    :goto_35
    iput v1, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;->mMaxNumberSpatialStreams:I

    .line 1054
    iput-boolean v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;->mPresent:Z

    return-void

    .line 1033
    :cond_3a
    const-string p0, "Element id is not HT_CAPABILITIES: "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public getMaxNumberSpatialStreams()I
    .registers 1

    .line 1027
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HtCapabilities;->mMaxNumberSpatialStreams:I

    return p0
.end method
