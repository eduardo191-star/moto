.class public Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mMaxNumberSpatialStreams:I

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1061
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 1062
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;->mMaxNumberSpatialStreams:I

    const/4 v0, 0x0

    .line 1063
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;->mPresent:Z

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 4

    .line 1077
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xbf

    if-ne v0, v1, :cond_29

    .line 1080
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_e

    return-void

    .line 1086
    :cond_e
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v1, 0x5

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/4 v1, 0x4

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    add-int/2addr v0, p1

    .line 1088
    invoke-static {v0}, Lcom/android/server/wifi/util/InformationElementUtil;->-$$Nest$smparseMaxNumberSpatialStreamsFromMcsMap(I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;->mMaxNumberSpatialStreams:I

    const/4 p1, 0x1

    .line 1089
    iput-boolean p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;->mPresent:Z

    return-void

    .line 1078
    :cond_29
    const-string p0, "Element id is not VHT_CAPABILITIES: "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public getMaxNumberSpatialStreams()I
    .registers 1

    .line 1073
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$VhtCapabilities;->mMaxNumberSpatialStreams:I

    return p0
.end method
