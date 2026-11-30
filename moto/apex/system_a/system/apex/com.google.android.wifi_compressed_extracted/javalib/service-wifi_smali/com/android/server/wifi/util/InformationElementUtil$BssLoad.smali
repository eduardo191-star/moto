.class public Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public capacity:I

.field public channelUtilization:I

.field public stationCount:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 318
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->stationCount:I

    .line 319
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->channelUtilization:I

    .line 320
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->capacity:I

    return-void
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 4

    .line 323
    iget v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_3b

    .line 326
    iget-object v0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v0, v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_32

    .line 330
    iget-object p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 331
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->stationCount:I

    .line 332
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->channelUtilization:I

    .line 333
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    and-int/2addr p1, v1

    iput p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$BssLoad;->capacity:I

    return-void

    .line 327
    :cond_32
    iget-object p0, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length p0, p0

    const-string p1, "BSS Load element length is not 5: "

    invoke-static {p1, p0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void

    .line 324
    :cond_3b
    const-string p0, "Element id is not BSS_LOAD, : "

    iget p1, p1, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    return-void
.end method
