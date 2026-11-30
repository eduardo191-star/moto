.class public Lcom/android/server/uwb/secure/iso7816/CommandApdu;
.super Ljava/lang/Object;
.source "CommandApdu.java"


# instance fields
.field private final mCdata:[B

.field private final mCla:B

.field private final mExpected:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

.field private final mForceExtended:Z

.field private final mIns:B

.field private final mLc:I

.field private final mLe:I

.field private final mP1:B

.field private final mP2:B


# direct methods
.method varargs constructor <init>(IIII[BIZ[Lcom/android/server/uwb/secure/iso7816/StatusWord;)V
    .registers 12

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    array-length v0, p8

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_a

    move v0, v1

    goto :goto_b

    :cond_a
    move v0, v2

    :goto_b
    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    .line 101
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCla:B

    and-int/lit16 p1, p2, 0xff

    int-to-byte p1, p1

    .line 102
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mIns:B

    and-int/lit16 p1, p3, 0xff

    int-to-byte p1, p1

    .line 103
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP1:B

    and-int/lit16 p1, p4, 0xff

    int-to-byte p1, p1

    .line 104
    iput-byte p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP2:B

    if-eqz p5, :cond_2b

    .line 105
    invoke-virtual {p5}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_2d

    :cond_2b
    new-array p1, v2, [B

    :goto_2d
    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCdata:[B

    .line 106
    array-length p1, p1

    iput p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLc:I

    .line 107
    iput p6, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    .line 108
    iput-boolean p7, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mForceExtended:Z

    shr-int/lit8 p2, p1, 0x10

    if-nez p2, :cond_3c

    move p2, v1

    goto :goto_3d

    :cond_3c
    move p2, v2

    .line 110
    :goto_3d
    const-string p3, "Lc must be between 0 and 65,535: %s"

    invoke-static {p2, p3, p1}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;I)V

    const/4 p1, -0x1

    if-eq p6, p1, :cond_4b

    shr-int/lit8 p1, p6, 0x10

    if-nez p1, :cond_4a

    goto :goto_4b

    :cond_4a
    move v1, v2

    .line 112
    :cond_4b
    :goto_4b
    const-string p1, "Le must be between 0 and 65,535: %s"

    invoke-static {v1, p1, p6}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;I)V

    .line 117
    invoke-static {p8}, Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;->copyOf([Ljava/lang/Object;)Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mExpected:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    .line 119
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->areAllKnown(Ljava/lang/Iterable;)Z

    move-result p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkArgument(Z)V

    return-void
.end method

.method public static builder(IIII)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;
    .registers 10

    .line 353
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    const/4 v5, 0x0

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;-><init>(IIIILcom/android/server/uwb/secure/iso7816/CommandApdu-IA;)V

    return-object v0
.end method

.method public static parse([B)Lcom/android/server/uwb/secure/iso7816/CommandApdu;
    .registers 6

    .line 292
    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 293
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 294
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 295
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    .line 296
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    .line 298
    invoke-static {v1, v2, v3, v4}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->builder(IIII)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    move-result-object v1

    .line 300
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 301
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/primitives/UnsignedBytes;->toInt(B)I

    move-result v2

    .line 303
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-nez v3, :cond_36

    .line 304
    invoke-virtual {v1, v2}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->setLe(I)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    goto :goto_4f

    .line 306
    :cond_36
    new-array v2, v2, [B

    .line 307
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 308
    invoke-virtual {v1, v2}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->setCdata([B)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    .line 310
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 311
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/primitives/UnsignedBytes;->toInt(B)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->setLe(I)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    .line 316
    :cond_4f
    :goto_4f
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_5a

    .line 320
    invoke-virtual {v1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->build()Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    move-result-object p0

    return-object p0

    .line 317
    :cond_5a
    const-string v0, "Invalid APDU: "

    invoke-static {p0}, Lcom/android/server/uwb/util/Hex;->encode([B)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 329
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_44

    .line 330
    check-cast p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    .line 332
    iget-byte v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCla:B

    iget-byte v2, p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCla:B

    if-ne v1, v2, :cond_44

    iget-byte v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mIns:B

    iget-byte v2, p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mIns:B

    if-ne v1, v2, :cond_44

    iget-byte v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP1:B

    iget-byte v2, p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP1:B

    if-ne v1, v2, :cond_44

    iget-byte v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP2:B

    iget-byte v2, p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP2:B

    if-ne v1, v2, :cond_44

    iget-object v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCdata:[B

    iget-object v2, p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCdata:[B

    .line 336
    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_44

    iget v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    iget v2, p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    if-ne v1, v2, :cond_44

    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mExpected:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mExpected:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    .line 338
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    const/4 p0, 0x1

    return p0

    :cond_44
    return v0
.end method

.method public getCla()B
    .registers 1

    .line 202
    iget-byte p0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCla:B

    return p0
.end method

.method public getEncoded()[B
    .registers 11

    .line 131
    iget-boolean v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mForceExtended:Z

    .line 134
    iget v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLc:I

    const/16 v2, 0xff

    const/4 v3, 0x1

    const/4 v4, 0x4

    if-lez v1, :cond_12

    add-int/lit8 v5, v1, 0x5

    if-le v1, v2, :cond_1a

    add-int/lit8 v5, v1, 0x7

    move v0, v3

    goto :goto_1a

    .line 143
    :cond_12
    iget v5, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    const/16 v6, 0x100

    if-le v5, v6, :cond_19

    move v0, v3

    :cond_19
    move v5, v4

    .line 149
    :cond_1a
    :goto_1a
    iget v6, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    const/4 v7, -0x1

    if-le v6, v7, :cond_27

    add-int/lit8 v6, v5, 0x1

    if-eqz v0, :cond_26

    add-int/lit8 v5, v5, 0x3

    goto :goto_27

    :cond_26
    move v5, v6

    .line 159
    :cond_27
    :goto_27
    new-array v5, v5, [B

    .line 160
    iget-byte v6, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCla:B

    const/4 v8, 0x0

    aput-byte v6, v5, v8

    .line 161
    iget-byte v6, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mIns:B

    aput-byte v6, v5, v3

    .line 162
    iget-byte v3, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP1:B

    const/4 v6, 0x2

    aput-byte v3, v5, v6

    .line 163
    iget-byte v3, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP2:B

    const/4 v9, 0x3

    aput-byte v3, v5, v9

    if-lez v1, :cond_64

    const/4 v3, 0x5

    if-eqz v0, :cond_58

    .line 171
    aput-byte v8, v5, v4

    shr-int/lit8 v4, v1, 0x8

    int-to-byte v4, v4

    .line 172
    aput-byte v4, v5, v3

    and-int/lit16 v3, v1, 0xff

    int-to-byte v3, v3

    const/4 v4, 0x6

    .line 173
    aput-byte v3, v5, v4

    .line 174
    iget-object v3, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCdata:[B

    const/4 v4, 0x7

    invoke-static {v3, v8, v5, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 175
    iget v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLc:I

    add-int/2addr v4, v1

    goto :goto_64

    :cond_58
    int-to-byte v9, v1

    .line 177
    aput-byte v9, v5, v4

    .line 178
    iget-object v4, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCdata:[B

    invoke-static {v4, v8, v5, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 179
    iget v1, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLc:I

    add-int v4, v3, v1

    .line 183
    :cond_64
    :goto_64
    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    if-le p0, v7, :cond_7c

    if-eqz v0, :cond_79

    add-int/lit8 v0, v4, 0x1

    .line 185
    aput-byte v8, v5, v4

    add-int/2addr v4, v6

    shr-int/lit8 v1, p0, 0x8

    int-to-byte v1, v1

    .line 186
    aput-byte v1, v5, v0

    and-int/2addr p0, v2

    int-to-byte p0, p0

    .line 187
    aput-byte p0, v5, v4

    return-object v5

    :cond_79
    int-to-byte p0, p0

    .line 191
    aput-byte p0, v5, v4

    :cond_7c
    return-object v5
.end method

.method public getIns()B
    .registers 1

    .line 209
    iget-byte p0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mIns:B

    return p0
.end method

.method public getP1()B
    .registers 1

    .line 216
    iget-byte p0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP1:B

    return p0
.end method

.method public hashCode()I
    .registers 9

    .line 346
    iget-byte v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCla:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    iget-byte v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mIns:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    iget-byte v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP1:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    iget-byte v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP2:B

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    iget-object v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCdata:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mExpected:Lcom/android/x/uwb/com/google/common/collect/ImmutableSet;

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/common/base/Objects;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 271
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 272
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 274
    iget-byte v2, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCla:B

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    iget-byte v3, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mIns:B

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    iget-byte v4, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP1:B

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    iget-byte v5, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mP2:B

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Command : CLA=%02x, INS=%02x, P1=%02x, P2=%02x"

    invoke-virtual {v1, v3, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 276
    iget v2, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLc:I

    if-lez v2, :cond_42

    .line 277
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mCdata:[B

    invoke-static {v3}, Lcom/android/server/uwb/util/Hex;->encode([B)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, ", Lc=%04x [%s]"

    invoke-virtual {v1, v3, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 280
    :cond_42
    iget p0, p0, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->mLe:I

    const/4 v2, -0x1

    if-le p0, v2, :cond_54

    .line 281
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, ", Le=%04x"

    invoke-virtual {v1, v2, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 284
    :cond_54
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
