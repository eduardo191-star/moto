.class public Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public mRates:Ljava/util/ArrayList;

.field public mValid:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 2781
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2778
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mValid:Z

    .line 2782
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mRates:Ljava/util/ArrayList;

    return-void
.end method

.method public static getRateFromByte(I)I
    .registers 1

    .line 0
    and-int/lit8 p0, p0, 0x7f

    sparse-switch p0, :sswitch_data_40

    const/4 p0, -0x1

    return p0

    :sswitch_7
    const p0, 0x337f980

    return p0

    :sswitch_b
    const p0, 0x2dc6c00

    return p0

    :sswitch_f
    const p0, 0x2255100

    return p0

    :sswitch_13
    const p0, 0x1f78a40

    return p0

    :sswitch_17
    const p0, 0x16e3600

    return p0

    :sswitch_1b
    const p0, 0x14fb180

    return p0

    :sswitch_1f
    const p0, 0x112a880

    return p0

    :sswitch_23
    const p0, 0xb71b00

    return p0

    :sswitch_27
    const p0, 0xa7d8c0

    return p0

    :sswitch_2b
    const p0, 0x895440

    return p0

    :sswitch_2f
    const p0, 0x5b8d80

    return p0

    :sswitch_33
    const p0, 0x53ec60

    return p0

    :sswitch_37
    const p0, 0x1e8480

    return p0

    :sswitch_3b
    const p0, 0xf4240

    return p0

    nop

    :sswitch_data_40
    .sparse-switch
        0x2 -> :sswitch_3b
        0x4 -> :sswitch_37
        0xb -> :sswitch_33
        0xc -> :sswitch_2f
        0x12 -> :sswitch_2b
        0x16 -> :sswitch_27
        0x18 -> :sswitch_23
        0x24 -> :sswitch_1f
        0x2c -> :sswitch_1b
        0x30 -> :sswitch_17
        0x42 -> :sswitch_13
        0x48 -> :sswitch_f
        0x60 -> :sswitch_b
        0x6c -> :sswitch_7
    .end sparse-switch
.end method


# virtual methods
.method public from(Landroid/net/wifi/ScanResult$InformationElement;)V
    .registers 7

    const/4 v0, 0x0

    .line 2841
    iput-boolean v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mValid:Z

    if-eqz p1, :cond_40

    .line 2842
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    if-eqz v1, :cond_40

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    const/16 v2, 0x8

    if-gt v1, v2, :cond_40

    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v1, v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_17

    goto :goto_40

    .line 2845
    :cond_17
    iget-object v1, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 2847
    :goto_23
    :try_start_23
    iget-object v3, p1, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v3, v3

    if-ge v0, v3, :cond_3e

    .line 2848
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-static {v3}, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->getRateFromByte(I)I

    move-result v3

    if-lez v3, :cond_40

    .line 2850
    iget-object v4, p0, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mRates:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3b
    .catch Ljava/nio/BufferUnderflowException; {:try_start_23 .. :try_end_3b} :catch_40

    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    .line 2858
    :cond_3e
    iput-boolean v2, p0, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mValid:Z

    :catch_40
    :cond_40
    :goto_40
    return-void
.end method

.method public isValid()Z
    .registers 1

    .line 2789
    iget-boolean p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mValid:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    .line 2866
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2867
    iget-object p0, p0, Lcom/android/server/wifi/util/InformationElementUtil$SupportedRates;->mRates:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_39

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/lang/Integer;

    .line 2868
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x412e848000000000L    # 1000000.0

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.1f"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_c

    .line 2870
    :cond_39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
