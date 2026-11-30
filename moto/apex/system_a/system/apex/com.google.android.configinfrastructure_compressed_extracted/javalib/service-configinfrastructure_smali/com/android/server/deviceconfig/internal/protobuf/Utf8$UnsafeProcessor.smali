.class final Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;
.super Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;
.source "Utf8.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/protobuf/Utf8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UnsafeProcessor"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1147
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$Processor;-><init>()V

    return-void
.end method

.method static isAvailable()Z
    .registers 1

    .line 1150
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->hasUnsafeArrayOperations()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->hasUnsafeByteBufferOperations()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private static partialIsValidUtf8([BJI)I
    .registers 14

    .line 1648
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;->unsafeEstimateConsecutiveAscii([BJI)I

    move-result v0

    sub-int/2addr p3, v0

    int-to-long v0, v0

    add-long/2addr p1, v0

    :cond_7
    :goto_7
    const/4 v0, 0x0

    move v1, v0

    :goto_9
    const-wide/16 v2, 0x1

    if-lez p3, :cond_1a

    add-long v4, p1, v2

    .line 1657
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v1

    if-ltz v1, :cond_19

    add-int/lit8 p3, p3, -0x1

    move-wide p1, v4

    goto :goto_9

    :cond_19
    move-wide p1, v4

    :cond_1a
    if-nez p3, :cond_1d

    return v0

    :cond_1d
    add-int/lit8 v0, p3, -0x1

    const/16 v4, -0x20

    const/4 v5, -0x1

    const/16 v6, -0x41

    if-ge v1, v4, :cond_3a

    if-nez v0, :cond_29

    return v1

    :cond_29
    add-int/lit8 p3, p3, -0x2

    const/16 v0, -0x3e

    if-lt v1, v0, :cond_39

    add-long/2addr v2, p1

    .line 1674
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p1

    if-le p1, v6, :cond_37

    goto :goto_39

    :cond_37
    move-wide p1, v2

    goto :goto_7

    :cond_39
    :goto_39
    return v5

    :cond_3a
    const/16 v7, -0x10

    const-wide/16 v8, 0x2

    if-ge v1, v7, :cond_65

    const/4 v7, 0x2

    if-ge v0, v7, :cond_48

    .line 1681
    invoke-static {p0, v1, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;->unsafeIncompleteStateFor([BIJI)I

    move-result p0

    return p0

    :cond_48
    add-int/lit8 p3, p3, -0x3

    add-long/2addr v2, p1

    .line 1686
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v0

    if-gt v0, v6, :cond_64

    const/16 v7, -0x60

    if-ne v1, v4, :cond_57

    if-lt v0, v7, :cond_64

    :cond_57
    const/16 v4, -0x13

    if-ne v1, v4, :cond_5d

    if-ge v0, v7, :cond_64

    :cond_5d
    add-long/2addr p1, v8

    .line 1692
    invoke-static {p0, v2, v3}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v0

    if-le v0, v6, :cond_7

    :cond_64
    return v5

    :cond_65
    const/4 v4, 0x3

    if-ge v0, v4, :cond_6d

    .line 1699
    invoke-static {p0, v1, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;->unsafeIncompleteStateFor([BIJI)I

    move-result p0

    return p0

    :cond_6d
    add-int/lit8 p3, p3, -0x4

    add-long/2addr v2, p1

    .line 1704
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v0

    if-gt v0, v6, :cond_8f

    shl-int/lit8 v1, v1, 0x1c

    add-int/lit8 v0, v0, 0x70

    add-int/2addr v1, v0

    shr-int/lit8 v0, v1, 0x1e

    if-nez v0, :cond_8f

    add-long/2addr v8, p1

    .line 1711
    invoke-static {p0, v2, v3}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v0

    if-gt v0, v6, :cond_8f

    const-wide/16 v0, 0x3

    add-long/2addr p1, v0

    .line 1713
    invoke-static {p0, v8, v9}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v0

    if-le v0, v6, :cond_7

    :cond_8f
    return v5
.end method

.method private static unsafeEstimateConsecutiveAscii([BJI)I
    .registers 12

    const/16 v0, 0x10

    const/4 v1, 0x0

    if-ge p3, v0, :cond_6

    return v1

    :cond_6
    long-to-int v0, p1

    and-int/lit8 v0, v0, 0x7

    rsub-int/lit8 v0, v0, 0x8

    :goto_b
    const-wide/16 v2, 0x1

    if-ge v1, v0, :cond_1b

    add-long/2addr v2, p1

    .line 1593
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p1

    if-gez p1, :cond_17

    return v1

    :cond_17
    add-int/lit8 v1, v1, 0x1

    move-wide p1, v2

    goto :goto_b

    :cond_1b
    :goto_1b
    add-int/lit8 v0, v1, 0x8

    if-gt v0, p3, :cond_38

    .line 1599
    sget-wide v4, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->BYTE_ARRAY_BASE_OFFSET:J

    add-long/2addr v4, p1

    invoke-static {p0, v4, v5}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    const-wide v6, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_33

    goto :goto_38

    :cond_33
    const-wide/16 v4, 0x8

    add-long/2addr p1, v4

    move v1, v0

    goto :goto_1b

    :cond_38
    :goto_38
    if-ge v1, p3, :cond_47

    add-long v4, p1, v2

    .line 1608
    invoke-static {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p1

    if-gez p1, :cond_43

    return v1

    :cond_43
    add-int/lit8 v1, v1, 0x1

    move-wide p1, v4

    goto :goto_38

    :cond_47
    return p3
.end method

.method private static unsafeIncompleteStateFor([BIJI)I
    .registers 7

    if-eqz p4, :cond_27

    const/4 v0, 0x1

    if-eq p4, v0, :cond_1e

    const/4 v0, 0x2

    if-ne p4, v0, :cond_18

    .line 1805
    invoke-static {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p4

    const-wide/16 v0, 0x1

    add-long/2addr p2, v0

    invoke-static {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p0

    .line 1804
    # invokes: Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(III)I
    invoke-static {p1, p4, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->access$100(III)I

    move-result p0

    return p0

    .line 1807
    :cond_18
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 1802
    :cond_1e
    invoke-static {p0, p2, p3}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p0

    # invokes: Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(II)I
    invoke-static {p1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->access$000(II)I

    move-result p0

    return p0

    .line 1800
    :cond_27
    # invokes: Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(I)I
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->access$1200(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method decodeUtf8([BII)Ljava/lang/String;
    .registers 6

    .line 1347
    new-instance p0, Ljava/lang/String;

    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, p2, p3, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 1351
    const-string v1, "\ufffd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_1f

    .line 1361
    :cond_10
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    add-int/2addr p3, p2

    invoke-static {p1, p2, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 1360
    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_20

    :goto_1f
    return-object p0

    .line 1365
    :cond_20
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method partialIsValidUtf8(I[BII)I
    .registers 14

    or-int p0, p3, p4

    .line 1156
    array-length v0, p2

    sub-int/2addr v0, p4

    or-int/2addr p0, v0

    if-ltz p0, :cond_a8

    int-to-long v0, p3

    int-to-long p3, p4

    if-eqz p1, :cond_a1

    cmp-long p0, v0, p3

    if-ltz p0, :cond_10

    return p1

    :cond_10
    int-to-byte p0, p1

    const/16 v2, -0x20

    const/4 v3, -0x1

    const/16 v4, -0x41

    const-wide/16 v5, 0x1

    if-ge p0, v2, :cond_2a

    const/16 p1, -0x3e

    if-lt p0, p1, :cond_29

    add-long/2addr v5, v0

    .line 1182
    invoke-static {p2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p0

    if-le p0, v4, :cond_26

    goto :goto_29

    :cond_26
    move-wide v0, v5

    goto/16 :goto_a1

    :cond_29
    :goto_29
    return v3

    :cond_2a
    const/16 v7, -0x10

    if-ge p0, v7, :cond_5e

    shr-int/lit8 p1, p1, 0x8

    not-int p1, p1

    int-to-byte p1, p1

    if-nez p1, :cond_44

    add-long v7, v0, v5

    .line 1191
    invoke-static {p2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p1

    cmp-long v0, v7, p3

    if-ltz v0, :cond_43

    .line 1193
    # invokes: Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(II)I
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->access$000(II)I

    move-result p0

    return p0

    :cond_43
    move-wide v0, v7

    :cond_44
    if-gt p1, v4, :cond_5d

    const/16 v7, -0x60

    if-ne p0, v2, :cond_4c

    if-lt p1, v7, :cond_5d

    :cond_4c
    const/16 v2, -0x13

    if-ne p0, v2, :cond_52

    if-ge p1, v7, :cond_5d

    :cond_52
    add-long p0, v0, v5

    .line 1202
    invoke-static {p2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v0

    if-le v0, v4, :cond_5b

    goto :goto_5d

    :cond_5b
    move-wide v0, p0

    goto :goto_a1

    :cond_5d
    :goto_5d
    return v3

    :cond_5e
    shr-int/lit8 v2, p1, 0x8

    not-int v2, v2

    int-to-byte v2, v2

    if-nez v2, :cond_76

    add-long v7, v0, v5

    .line 1212
    invoke-static {p2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    cmp-long p1, v7, p3

    if-ltz p1, :cond_73

    .line 1214
    # invokes: Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(II)I
    invoke-static {p0, v2}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->access$000(II)I

    move-result p0

    return p0

    :cond_73
    const/4 p1, 0x0

    move-wide v0, v7

    goto :goto_79

    :cond_76
    shr-int/lit8 p1, p1, 0x10

    int-to-byte p1, p1

    :goto_79
    if-nez p1, :cond_8b

    add-long v7, v0, v5

    .line 1220
    invoke-static {p2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p1

    cmp-long v0, v7, p3

    if-ltz v0, :cond_8a

    .line 1222
    # invokes: Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->incompleteStateFor(III)I
    invoke-static {p0, v2, p1}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->access$100(III)I

    move-result p0

    return p0

    :cond_8a
    move-wide v0, v7

    :cond_8b
    if-gt v2, v4, :cond_a0

    shl-int/lit8 p0, p0, 0x1c

    add-int/lit8 v2, v2, 0x70

    add-int/2addr p0, v2

    shr-int/lit8 p0, p0, 0x1e

    if-nez p0, :cond_a0

    if-gt p1, v4, :cond_a0

    add-long p0, v0, v5

    .line 1239
    invoke-static {p2, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v0

    if-le v0, v4, :cond_5b

    :cond_a0
    return v3

    :cond_a1
    :goto_a1
    sub-long/2addr p3, v0

    long-to-int p0, p3

    .line 1245
    invoke-static {p2, v0, v1, p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8$UnsafeProcessor;->partialIsValidUtf8([BJI)I

    move-result p0

    return p0

    .line 1157
    :cond_a8
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    array-length p1, p2

    .line 1158
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Array length=%d, index=%d, limit=%d"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
