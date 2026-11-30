.class public Landroid/net/ssl/EchConfigList;
.super Ljava/lang/Object;
.source "EchConfigList.java"


# instance fields
.field private blacklist rawData:[B


# direct methods
.method private constructor blacklist <init>([B)V
    .registers 3
    .param p1, "rawData"    # [B

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/ssl/EchConfigList;->rawData:[B

    .line 50
    return-void
.end method

.method public static blacklist fromBytes([B)Landroid/net/ssl/EchConfigList;
    .registers 4
    .param p0, "byteArr"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/ssl/InvalidEchDataException;
        }
    .end annotation

    .line 63
    if-eqz p0, :cond_37

    .line 67
    array-length v0, p0

    if-eqz v0, :cond_2f

    .line 71
    array-length v0, p0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_27

    .line 75
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-static {v0}, Ljava/lang/Short;->toUnsignedInt(S)I

    move-result v0

    .line 77
    .local v0, "echConfigListLength":I
    array-length v2, p0

    sub-int/2addr v2, v1

    if-ne v0, v2, :cond_1f

    .line 81
    new-instance v1, Landroid/net/ssl/EchConfigList;

    invoke-direct {v1, p0}, Landroid/net/ssl/EchConfigList;-><init>([B)V

    return-object v1

    .line 78
    :cond_1f
    new-instance v1, Landroid/net/ssl/InvalidEchDataException;

    const-string v2, "ECH config list length does not match"

    invoke-direct {v1, v2}, Landroid/net/ssl/InvalidEchDataException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 72
    .end local v0    # "echConfigListLength":I
    :cond_27
    new-instance v0, Landroid/net/ssl/InvalidEchDataException;

    const-string v1, "ECH config list does not contain a length"

    invoke-direct {v0, v1}, Landroid/net/ssl/InvalidEchDataException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_2f
    new-instance v0, Landroid/net/ssl/InvalidEchDataException;

    const-string v1, "Empty ECH config list"

    invoke-direct {v0, v1}, Landroid/net/ssl/InvalidEchDataException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 64
    :cond_37
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "ECH config list should not be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist toBytes()[B
    .registers 2

    .line 87
    iget-object v0, p0, Landroid/net/ssl/EchConfigList;->rawData:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method
