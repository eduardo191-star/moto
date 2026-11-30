.class public abstract Landroid/net/connectivity/com/android/server/net/HeaderCompressionUtils;
.super Ljava/lang/Object;
.source "HeaderCompressionUtils.java"


# direct methods
.method public static compress6lowpan([BI)I
    .registers 6

    const/16 v0, 0x28

    const/4 v1, 0x0

    if-ge p1, v0, :cond_d

    .line 237
    const-string p0, "L2capHeaderCompressionUtils"

    const-string p1, "Encountered short (<40 byte) packet"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 242
    :cond_d
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 243
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 246
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    shr-int/lit8 v2, v0, 0x1c

    const/4 v3, 0x6

    if-eq v2, v3, :cond_1e

    return v1

    .line 252
    :cond_1e
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    add-int/lit8 v3, p1, -0x28

    if-ne v2, v3, :cond_4a

    .line 259
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v2, 0x60

    .line 260
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 261
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v1, v0, 0x14

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 263
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v1, v0, 0x10

    and-int/lit8 v1, v1, 0xf

    int-to-byte v1, v1

    const v2, 0xffff

    and-int/2addr v0, v2

    int-to-short v0, v0

    .line 266
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 269
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    return p1

    .line 254
    :cond_4a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Encountered packet with payload length mismatch"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static decodeIpv6Address(Ljava/nio/ByteBuffer;IZ)[B
    .registers 10

    const/16 v0, 0x10

    .line 33
    new-array v0, v0, [B

    const/4 v1, 0x0

    if-eqz p2, :cond_9

    const/4 p2, 0x4

    goto :goto_a

    :cond_9
    move p2, v1

    :goto_a
    or-int/2addr p1, p2

    const/16 p2, -0x80

    const/16 v2, 0xb

    const/4 v3, 0x2

    const/4 v4, -0x2

    const/4 v5, -0x1

    const/4 v6, 0x1

    packed-switch p1, :pswitch_data_66

    return-object v0

    .line 68
    :pswitch_17
    aput-byte v5, v0, v1

    .line 69
    aput-byte v3, v0, v6

    const/16 p1, 0xf

    .line 70
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    aput-byte p0, v0, p1

    return-object v0

    .line 63
    :pswitch_24
    aput-byte v5, v0, v1

    .line 64
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    aput-byte p1, v0, v6

    const/16 p1, 0xd

    const/4 p2, 0x3

    .line 65
    invoke-virtual {p0, v0, p1, p2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object v0

    .line 58
    :pswitch_33
    aput-byte v5, v0, v1

    .line 59
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    aput-byte p1, v0, v6

    const/4 p1, 0x5

    .line 60
    invoke-virtual {p0, v0, v2, p1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object v0

    .line 56
    :pswitch_40
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Address cannot be fully elided"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 47
    :pswitch_48
    aput-byte v4, v0, v1

    .line 48
    aput-byte p2, v0, v6

    .line 49
    aput-byte v5, v0, v2

    const/16 p1, 0xc

    .line 50
    aput-byte v4, v0, p1

    const/16 p1, 0xe

    .line 51
    invoke-virtual {p0, v0, p1, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object v0

    .line 42
    :pswitch_58
    aput-byte v4, v0, v1

    .line 43
    aput-byte p2, v0, v6

    const/16 p1, 0x8

    .line 44
    invoke-virtual {p0, v0, p1, p1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-object v0

    .line 39
    :pswitch_62
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object v0

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_62
        :pswitch_58
        :pswitch_48
        :pswitch_40
        :pswitch_62
        :pswitch_33
        :pswitch_24
        :pswitch_17
    .end packed-switch
.end method

.method public static decompress6lowpan([BI)I
    .registers 19

    move-object/from16 v0, p0

    .line 90
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    move/from16 v2, p1

    .line 91
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 98
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v3, v2, 0xff

    .line 99
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v5, v4, 0xff

    and-int/lit16 v6, v2, 0xe0

    const/16 v7, 0x60

    if-ne v6, v7, :cond_145

    const/4 v6, 0x3

    shr-int/2addr v3, v6

    and-int/2addr v3, v6

    and-int/lit8 v7, v2, 0x4

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v7, :cond_28

    move v7, v8

    goto :goto_29

    :cond_28
    move v7, v9

    :goto_29
    and-int/2addr v2, v6

    and-int/lit16 v10, v4, 0x80

    if-eqz v10, :cond_30

    move v10, v8

    goto :goto_31

    :cond_30
    move v10, v9

    :goto_31
    and-int/lit8 v11, v4, 0x40

    if-eqz v11, :cond_37

    move v11, v8

    goto :goto_38

    :cond_37
    move v11, v9

    :goto_38
    const/4 v12, 0x4

    shr-int/2addr v5, v12

    and-int/2addr v5, v6

    and-int/lit8 v13, v4, 0x8

    if-eqz v13, :cond_41

    move v13, v8

    goto :goto_42

    :cond_41
    move v13, v9

    :goto_42
    and-int/lit8 v14, v4, 0x4

    if-eqz v14, :cond_48

    move v14, v8

    goto :goto_49

    :cond_48
    move v14, v9

    :goto_49
    and-int/2addr v4, v6

    const/16 p1, 0x28

    .line 115
    invoke-static/range {p1 .. p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v15

    const/4 v12, 0x2

    if-eqz v3, :cond_8d

    if-eq v3, v8, :cond_6b

    if-eq v3, v12, :cond_63

    if-ne v3, v6, :cond_5c

    move v3, v9

    move v6, v3

    goto :goto_ab

    .line 150
    :cond_5c
    const-string v0, "Illegal TF value"

    invoke-static {v0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_61
    const/4 v0, 0x0

    return v0

    .line 139
    :cond_63
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    move v6, v9

    goto :goto_ab

    .line 127
    :cond_6b
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v6, v3, 0xff

    shr-int/lit8 v6, v6, 0x6

    and-int/lit8 v3, v3, 0xf

    shl-int/lit8 v3, v3, 0x10

    .line 135
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v12

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v3, v12

    .line 136
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v12

    and-int/lit16 v12, v12, 0xff

    or-int/2addr v3, v12

    move/from16 v16, v6

    move v6, v3

    move/from16 v3, v16

    goto :goto_ab

    .line 121
    :cond_8d
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    .line 122
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v6

    and-int/lit8 v6, v6, 0xf

    shl-int/lit8 v6, v6, 0x10

    .line 123
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v12

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v6, v12

    .line 124
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v12

    and-int/lit16 v12, v12, 0xff

    or-int/2addr v6, v12

    :goto_ab
    shl-int/lit8 v3, v3, 0x14

    const/high16 v12, 0x60000000

    or-int/2addr v3, v12

    or-int/2addr v3, v6

    .line 155
    invoke-virtual {v15, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 158
    invoke-virtual {v15, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    if-nez v7, :cond_13d

    .line 164
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-virtual {v15, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_d5

    if-eq v2, v8, :cond_d9

    const/4 v3, 0x2

    if-eq v2, v3, :cond_d2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_cc

    const/4 v8, -0x1

    goto :goto_d9

    .line 182
    :cond_cc
    const-string v0, "Illegal HLIM value"

    invoke-static {v0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_61

    :cond_d2
    const/16 v8, 0x40

    goto :goto_d9

    .line 169
    :cond_d5
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v8

    .line 184
    :cond_d9
    :goto_d9
    invoke-virtual {v15, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 186
    const-string v2, "Context based compression not supported"

    if-nez v10, :cond_137

    if-nez v11, :cond_131

    if-nez v14, :cond_12b

    .line 191
    invoke-static {v1, v5, v9}, Landroid/net/connectivity/com/android/server/net/HeaderCompressionUtils;->decodeIpv6Address(Ljava/nio/ByteBuffer;IZ)[B

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 194
    invoke-static {v1, v4, v13}, Landroid/net/connectivity/com/android/server/net/HeaderCompressionUtils;->decodeIpv6Address(Ljava/nio/ByteBuffer;IZ)[B

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 197
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    int-to-short v2, v2

    const/4 v3, 0x4

    .line 198
    invoke-virtual {v15, v3, v2}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    .line 201
    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    move/from16 v4, p1

    if-ne v3, v4, :cond_124

    add-int/lit8 v3, v2, 0x28

    .line 208
    array-length v5, v0

    if-lt v5, v3, :cond_11c

    .line 213
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 214
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    invoke-static {v0, v5, v0, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 216
    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 217
    invoke-virtual {v15}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 218
    invoke-virtual {v1, v15}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    return v3

    .line 209
    :cond_11c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Decompressed packet exceeds buffer size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 203
    :cond_124
    const-string v0, "Faulty decompression wrote less than 40 bytes"

    invoke-static {v0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto/16 :goto_61

    .line 188
    :cond_12b
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 187
    :cond_131
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 186
    :cond_137
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 162
    :cond_13d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Next header cannot be compressed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    :cond_145
    new-instance v0, Ljava/io/IOException;

    const-string v1, "LOWPAN_IPHC does not start with 011"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
