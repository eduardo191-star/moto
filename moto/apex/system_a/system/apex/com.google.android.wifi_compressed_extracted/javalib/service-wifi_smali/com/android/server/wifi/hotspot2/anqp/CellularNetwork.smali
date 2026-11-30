.class public Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;
.super Ljava/lang/Object;
.source "CellularNetwork.java"


# static fields
.field public static final IEI_CONTENT_LENGTH_MASK:I = 0x7f

.field public static final IEI_TYPE_PLMN_LIST:I = 0x0

.field public static final PLMN_DATA_BYTES:I = 0x3


# instance fields
.field private final mPlmnList:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->mPlmnList:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;
    .registers 5

    .line 80
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 81
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit8 v1, v1, 0x7f

    if-eqz v0, :cond_2b

    .line 85
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ignore unsupported IEI Type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CellularNetwork"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p0, 0x0

    return-object p0

    .line 92
    :cond_2b
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v2, v0, 0x3

    add-int/lit8 v2, v2, 0x1

    if-ne v1, v2, :cond_4e

    .line 102
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_3c
    if-lez v0, :cond_48

    .line 104
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->parsePlmn(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_3c

    .line 107
    :cond_48
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;-><init>(Ljava/util/List;)V

    return-object p0

    .line 97
    :cond_4e
    new-instance p0, Ljava/net/ProtocolException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IEI size and PLMN count mismatched: IEI Size="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " PLMN Count="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parsePlmn(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x3

    .line 151
    new-array v0, v0, [B

    .line 152
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p0, 0x0

    .line 155
    aget-byte p0, v0, p0

    shl-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xf00

    and-int/lit16 p0, p0, 0xf0

    or-int/2addr p0, v1

    const/4 v1, 0x1

    aget-byte v1, v0, v1

    and-int/lit8 v2, v1, 0xf

    or-int/2addr p0, v2

    const/4 v2, 0x2

    .line 158
    aget-byte v0, v0, v2

    shl-int/lit8 v2, v0, 0x4

    and-int/lit16 v2, v2, 0xf0

    shr-int/lit8 v0, v0, 0x4

    const/16 v3, 0xf

    and-int/2addr v0, v3

    or-int/2addr v0, v2

    shr-int/lit8 v1, v1, 0x4

    and-int/2addr v1, v3

    if-eq v1, v3, :cond_3e

    .line 164
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    shl-int/lit8 v0, v0, 0x4

    or-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%03x%03x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 165
    :cond_3e
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%03x%02x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 119
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 122
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->mPlmnList:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->mPlmnList:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getPlmns()Ljava/util/List;
    .registers 1

    .line 111
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->mPlmnList:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->mPlmnList:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CellularNetwork{mPlmnList="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->mPlmnList:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
