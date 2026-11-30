.class public abstract Lcom/android/server/appsearch/protobuf/ByteString;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;,
        Lcom/android/server/appsearch/protobuf/ByteString$BoundedByteString;,
        Lcom/android/server/appsearch/protobuf/ByteString$LeafByteString;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Byte;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field public static final EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

.field public static final byteArrayCopier:Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private hash:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/appsearch/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;-><init>([B)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/android/server/appsearch/protobuf/ByteString;->EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

    .line 9
    .line 10
    invoke-static {}, Lcom/android/server/appsearch/protobuf/Android;->isOnAndroidDevice()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_16

    .line 15
    .line 16
    new-instance v0, Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;

    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;-><init>(I)V

    .line 20
    .line 21
    .line 22
    goto :goto_1c

    .line 23
    :cond_16
    new-instance v0, Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;

    .line 24
    .line 25
    const/4 v1, 0x0

    .line 26
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;-><init>(I)V

    .line 27
    .line 28
    .line 29
    :goto_1c
    sput-object v0, Lcom/android/server/appsearch/protobuf/ByteString;->byteArrayCopier:Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;

    .line 30
    .line 31
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/android/server/appsearch/protobuf/ByteString;->hash:I

    .line 6
    .line 7
    return-void
.end method

.method public static checkRange(III)I
    .registers 6

    .line 1
    sub-int v0, p1, p0

    .line 2
    .line 3
    or-int v1, p0, p1

    .line 4
    .line 5
    or-int/2addr v1, v0

    .line 6
    sub-int v2, p2, p1

    .line 7
    .line 8
    or-int/2addr v1, v2

    .line 9
    if-gez v1, :cond_5f

    .line 10
    .line 11
    if-ltz p0, :cond_46

    .line 12
    .line 13
    if-ge p1, p0, :cond_2a

    .line 14
    .line 15
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    .line 16
    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "Beginning index larger than ending index: "

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string p0, ", "

    .line 28
    .line 29
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    throw p2

    .line 43
    :cond_2a
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    .line 44
    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    const-string v1, "End index: "

    .line 48
    .line 49
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    const-string p1, " >= "

    .line 56
    .line 57
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    throw p0

    .line 71
    :cond_46
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    .line 72
    .line 73
    new-instance p2, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    const-string v0, "Beginning index: "

    .line 76
    .line 77
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string p0, " < 0"

    .line 84
    .line 85
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    throw p1

    .line 96
    :cond_5f
    return v0
.end method

.method public static copyFrom([BII)Lcom/android/server/appsearch/protobuf/ByteString;
    .registers 6

    .line 1
    add-int v0, p1, p2

    .line 2
    .line 3
    array-length v1, p0

    .line 4
    invoke-static {p1, v0, v1}, Lcom/android/server/appsearch/protobuf/ByteString;->checkRange(III)I

    .line 5
    .line 6
    .line 7
    new-instance v0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 8
    .line 9
    sget-object v1, Lcom/android/server/appsearch/protobuf/ByteString;->byteArrayCopier:Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;

    .line 10
    .line 11
    iget v1, v1, Lcom/android/server/appsearch/protobuf/ByteString$ArraysByteArrayCopier;->$r8$classId:I

    .line 12
    .line 13
    packed-switch v1, :pswitch_data_20

    .line 14
    .line 15
    .line 16
    new-array v1, p2, [B

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-static {p0, p1, v1, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 20
    .line 21
    .line 22
    goto :goto_1b

    .line 23
    :pswitch_16
    add-int/2addr p2, p1

    .line 24
    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    :goto_1b
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;-><init>([B)V

    .line 29
    .line 30
    .line 31
    return-object v0

    .line 32
    nop

    .line 33
    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_16
    .end packed-switch
.end method


# virtual methods
.method public abstract byteAt(I)B
.end method

.method public abstract copyToInternal([BI)V
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public final hashCode()I
    .registers 7

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/protobuf/ByteString;->hash:I

    .line 2
    .line 3
    if-nez v0, :cond_25

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    move-object v1, p0

    .line 10
    check-cast v1, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 11
    .line 12
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 13
    .line 14
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    move v4, v0

    .line 19
    move v3, v1

    .line 20
    :goto_13
    add-int v5, v1, v0

    .line 21
    .line 22
    if-ge v3, v5, :cond_1f

    .line 23
    .line 24
    mul-int/lit8 v4, v4, 0x1f

    .line 25
    .line 26
    aget-byte v5, v2, v3

    .line 27
    .line 28
    add-int/2addr v4, v5

    .line 29
    add-int/lit8 v3, v3, 0x1

    .line 30
    .line 31
    goto :goto_13

    .line 32
    :cond_1f
    if-nez v4, :cond_22

    .line 33
    .line 34
    const/4 v4, 0x1

    .line 35
    :cond_22
    iput v4, p0, Lcom/android/server/appsearch/protobuf/ByteString;->hash:I

    .line 36
    .line 37
    return v4

    .line 38
    :cond_25
    return v0
.end method

.method public abstract internalByteAt(I)B
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3

    .line 1
    new-instance v0, Lcom/android/server/appsearch/protobuf/ByteString$1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p0, v0, Lcom/android/server/appsearch/protobuf/ByteString$1;->this$0:Lcom/android/server/appsearch/protobuf/ByteString;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    iput v1, v0, Lcom/android/server/appsearch/protobuf/ByteString$1;->position:I

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    iput p0, v0, Lcom/android/server/appsearch/protobuf/ByteString$1;->limit:I

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 18
    .line 19
    .line 20
    return-object v0
.end method

.method public final peekCachedHashCode()I
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/protobuf/ByteString;->hash:I

    .line 2
    .line 3
    return p0
.end method

.method public abstract size()I
.end method

.method public final toByteArray()[B
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_9

    .line 6
    .line 7
    sget-object p0, Lcom/android/server/appsearch/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    new-array v1, v0, [B

    .line 11
    .line 12
    invoke-virtual {p0, v1, v0}, Lcom/android/server/appsearch/protobuf/ByteString;->copyToInternal([BI)V

    .line 13
    .line 14
    .line 15
    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    .line 1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    const/16 v3, 0x32

    .line 20
    .line 21
    if-gt v2, v3, :cond_1b

    .line 22
    .line 23
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/TextFormatEscaper;->escapeBytes(Lcom/android/server/appsearch/protobuf/ByteString;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    goto :goto_43

    .line 28
    :cond_1b
    check-cast p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 29
    .line 30
    const/4 v2, 0x0

    .line 31
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    const/16 v4, 0x2f

    .line 36
    .line 37
    invoke-static {v2, v4, v3}, Lcom/android/server/appsearch/protobuf/ByteString;->checkRange(III)I

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-nez v2, :cond_2d

    .line 42
    .line 43
    sget-object p0, Lcom/android/server/appsearch/protobuf/ByteString;->EMPTY:Lcom/android/server/appsearch/protobuf/ByteString;

    .line 44
    .line 45
    goto :goto_39

    .line 46
    :cond_2d
    new-instance v3, Lcom/android/server/appsearch/protobuf/ByteString$BoundedByteString;

    .line 47
    .line 48
    iget-object v4, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 49
    .line 50
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    invoke-direct {v3, v4, p0, v2}, Lcom/android/server/appsearch/protobuf/ByteString$BoundedByteString;-><init>([BII)V

    .line 55
    .line 56
    .line 57
    move-object p0, v3

    .line 58
    :goto_39
    invoke-static {p0}, Lcom/android/server/appsearch/protobuf/TextFormatEscaper;->escapeBytes(Lcom/android/server/appsearch/protobuf/ByteString;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    const-string v2, "..."

    .line 63
    .line 64
    invoke-virtual {p0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    :goto_43
    new-instance v2, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    const-string v3, "<ByteString@"

    .line 71
    .line 72
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    const-string v0, " size="

    .line 79
    .line 80
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string v0, " contents=\""

    .line 87
    .line 88
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const-string p0, "\">"

    .line 95
    .line 96
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    return-object p0
.end method

.method public final toStringUtf8()Ljava/lang/String;
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/appsearch/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_b

    .line 8
    .line 9
    const-string p0, ""

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    check-cast p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 13
    .line 14
    new-instance v1, Ljava/lang/String;

    .line 15
    .line 16
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 17
    .line 18
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    invoke-direct {v1, v2, v3, p0, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 27
    .line 28
    .line 29
    return-object v1
.end method
