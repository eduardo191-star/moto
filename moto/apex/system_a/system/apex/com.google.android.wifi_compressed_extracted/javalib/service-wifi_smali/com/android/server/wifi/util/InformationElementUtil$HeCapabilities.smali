.class public Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field private mHeMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;

.field private mMaxNumberSpatialStreams:I

.field private mPresent:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 1096
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1122
    new-instance v0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;-><init>(Lcom/android/server/wifi/util/InformationElementUtil-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mHeMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;

    const/4 v0, 0x1

    .line 1124
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mMaxNumberSpatialStreams:I

    const/4 v0, 0x0

    .line 1125
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mPresent:Z

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 6

    .line 1156
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_3e

    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->idExt:I

    const/16 v2, 0x23

    if-ne v0, v2, :cond_3e

    .line 1160
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/16 v2, 0x15

    if-ge v0, v2, :cond_14

    return-void

    .line 1166
    :cond_14
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/16 v2, 0x12

    aget-byte v0, v0, v2

    and-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    iget-object v2, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    const/16 v3, 0x11

    aget-byte v2, v2, v3

    and-int/2addr v1, v2

    add-int/2addr v0, v1

    .line 1168
    invoke-static {v0}, Lcom/android/server/wifi/util/InformationElementUtil;->-$$Nest$smparseMaxNumberSpatialStreamsFromMcsMap(I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mMaxNumberSpatialStreams:I

    const/4 v0, 0x1

    .line 1169
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mPresent:Z

    .line 1170
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mHeMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;

    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    sget v0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->startOffset:I

    sget v1, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->endOffset:I

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->from([B)V

    return-void

    .line 1158
    :cond_3e
    const-string p0, "Element id is not HE_CAPABILITIES: "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method

.method public getMaxNumberSpatialStreams()I
    .registers 1

    .line 1152
    iget p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mMaxNumberSpatialStreams:I

    return p0
.end method

.method public isBroadcastTwtSupported()Z
    .registers 1

    .line 1140
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mHeMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;

    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isBroadcastTwtSupported:Z

    return p0
.end method

.method public isTwtResponderSupported()Z
    .registers 1

    .line 1135
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities;->mHeMacCapabilitiesInformation:Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;

    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$HeCapabilities$HeMacCapabilitiesInformation;->isTwtResponderSupported:Z

    return p0
.end method
