.class public Lcom/android/server/uwb/params/TlvDecoderBuffer;
.super Ljava/lang/Object;
.source "TlvDecoderBuffer.java"


# instance fields
.field private final mBuffer:Ljava/nio/ByteBuffer;

.field private final mNumParams:I

.field private final mTlvs:Ljava/util/Map;


# direct methods
.method public constructor <init>([BI)V
    .registers 4

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mTlvs:Ljava/util/Map;

    .line 82
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    .line 83
    iput p2, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mNumParams:I

    return-void
.end method

.method private getTlv(I)Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;
    .registers 5

    .line 126
    invoke-static {p1}, Lcom/android/server/uwb/config/ConfigParam;->getTagBytes(I)[B

    move-result-object v0

    .line 127
    array-length v1, v0

    const/4 v2, 0x1

    if-gt v1, v2, :cond_33

    .line 130
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mTlvs:Ljava/util/Map;

    const/4 v1, 0x0

    aget-byte v0, v0, v1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    if-eqz p0, :cond_1a

    return-object p0

    .line 132
    :cond_1a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tag type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not present"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 128
    :cond_33
    const-string p0, "Invalid tagType: "

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getByte(I)Ljava/lang/Byte;
    .registers 3

    .line 138
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getTlv(I)Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    move-result-object p0

    .line 139
    iget-byte p1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1f

    .line 144
    :try_start_9
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0
    :try_end_17
    .catch Ljava/nio/BufferUnderflowException; {:try_start_9 .. :try_end_17} :catch_18

    return-object p0

    :catch_18
    move-exception p0

    .line 146
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 140
    :cond_1f
    const-string p1, "Mismatch in value type, expected byte found len: "

    iget-byte p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    invoke-static {p1, p0}, Lcom/android/server/uwb/params/CccDecoder$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getByteArray()[B
    .registers 1

    .line 88
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public getByteArray(I)[B
    .registers 2

    .line 190
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getTlv(I)Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    move-result-object p0

    .line 191
    iget-byte p1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    new-array p1, p1, [B

    .line 193
    :try_start_8
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    :try_end_11
    .catch Ljava/nio/BufferUnderflowException; {:try_start_8 .. :try_end_11} :catch_12

    return-object p1

    :catch_12
    move-exception p0

    .line 196
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public getInt(I)Ljava/lang/Integer;
    .registers 3

    .line 164
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getTlv(I)Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    move-result-object p0

    .line 165
    iget-byte p1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    const/4 v0, 0x4

    if-ne p1, v0, :cond_25

    .line 170
    :try_start_9
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_1d
    .catch Ljava/nio/BufferUnderflowException; {:try_start_9 .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    move-exception p0

    .line 172
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 166
    :cond_25
    const-string p1, "Mismatch in value type, expected int found len: "

    iget-byte p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    invoke-static {p1, p0}, Lcom/android/server/uwb/params/CccDecoder$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getLong(I)Ljava/lang/Long;
    .registers 3

    .line 177
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getTlv(I)Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    move-result-object p0

    .line 178
    iget-byte p1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    const/16 v0, 0x8

    if-ne p1, v0, :cond_26

    .line 183
    :try_start_a
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_1e
    .catch Ljava/nio/BufferUnderflowException; {:try_start_a .. :try_end_1e} :catch_1f

    return-object p0

    :catch_1f
    move-exception p0

    .line 185
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 179
    :cond_26
    const-string p1, "Mismatch in value long, expected int found len: "

    iget-byte p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    invoke-static {p1, p0}, Lcom/android/server/uwb/params/CccDecoder$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getNumParams()I
    .registers 1

    .line 93
    iget p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mNumParams:I

    return p0
.end method

.method public getShort(I)Ljava/lang/Short;
    .registers 3

    .line 151
    invoke-direct {p0, p1}, Lcom/android/server/uwb/params/TlvDecoderBuffer;->getTlv(I)Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    move-result-object p0

    .line 152
    iget-byte p1, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    const/4 v0, 0x2

    if-ne p1, v0, :cond_25

    .line 157
    :try_start_9
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->value:[B

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0
    :try_end_1d
    .catch Ljava/nio/BufferUnderflowException; {:try_start_9 .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    move-exception p0

    .line 159
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 153
    :cond_25
    const-string p1, "Mismatch in value type, expected short found len: "

    iget-byte p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;->length:B

    invoke-static {p1, p0}, Lcom/android/server/uwb/params/CccDecoder$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTlvs()Ljava/util/Collection;
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mTlvs:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public parse()Z
    .registers 9

    .line 102
    iget-object v0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 103
    :cond_a
    :goto_a
    iget-object v0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    const-string v2, "TlvDecoderBuffer"

    if-eqz v0, :cond_68

    .line 105
    :try_start_14
    iget-object v0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 106
    iget-object v3, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    .line 107
    new-array v4, v3, [B

    .line 108
    iget-object v5, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 109
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Parsed TLV: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v6, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    invoke-direct {v6, v0, v3, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;-><init>(BB[B)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v5, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mTlvs:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    new-instance v7, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;

    invoke-direct {v7, v0, v3, v4}, Lcom/android/server/uwb/params/TlvDecoderBuffer$Tlv;-><init>(BB[B)V

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4e
    .catch Ljava/nio/BufferUnderflowException; {:try_start_14 .. :try_end_4e} :catch_4f

    goto :goto_a

    :catch_4f
    move-exception v0

    .line 112
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to parse buffer at position: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    .line 116
    :cond_68
    iget v0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mNumParams:I

    iget-object v3, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mTlvs:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    if-eq v0, v3, :cond_94

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Num TLVs parsed does not equal the num params, tlvs: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mTlvs:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", num params: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/uwb/params/TlvDecoderBuffer;->mNumParams:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_94
    const/4 p0, 0x1

    return p0
.end method
