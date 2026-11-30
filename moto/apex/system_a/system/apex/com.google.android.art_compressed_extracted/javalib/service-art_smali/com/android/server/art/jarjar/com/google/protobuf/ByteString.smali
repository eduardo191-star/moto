.class public abstract Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
.super Ljava/lang/Object;
.source "ByteString.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteArrayCopier;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$BoundedByteString;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteIterator;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$SystemByteArrayCopier;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ArraysByteArrayCopier;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LeafByteString;,
        Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$AbstractByteIterator;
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
.field public static final EMPTY:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

.field private static final UNSIGNED_LEXICOGRAPHICAL_COMPARATOR:Ljava/util/Comparator;

.field private static final byteArrayCopier:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteArrayCopier;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private hash:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 73
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    sget-object v1, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    invoke-direct {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->EMPTY:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    .line 113
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/Android;->isOnAndroidDevice()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$SystemByteArrayCopier;

    invoke-direct {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$SystemByteArrayCopier;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$1;)V

    goto :goto_1b

    :cond_16
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ArraysByteArrayCopier;

    invoke-direct {v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ArraysByteArrayCopier;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$1;)V

    :goto_1b
    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->byteArrayCopier:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteArrayCopier;

    .line 278
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$2;

    invoke-direct {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$2;-><init>()V

    sput-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->UNSIGNED_LEXICOGRAPHICAL_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 121
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->hash:I

    return-void
.end method

.method static synthetic access$200(B)I
    .registers 1

    .line 54
    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toInt(B)I

    move-result p0

    return p0
.end method

.method static checkIndex(II)V
    .registers 5

    add-int/lit8 v0, p0, 0x1

    sub-int v0, p1, v0

    or-int/2addr v0, p0

    if-gez v0, :cond_3f

    if-gez p0, :cond_20

    .line 1298
    new-instance p1, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Index < 0: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1300
    :cond_20
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Index > length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3f
    return-void
.end method

.method static checkRange(III)I
    .registers 6

    sub-int v0, p1, p0

    or-int v1, p0, p1

    or-int/2addr v1, v0

    sub-int v2, p2, p1

    or-int/2addr v1, v2

    if-gez v1, :cond_68

    if-ltz p0, :cond_4c

    if-ge p1, p0, :cond_2d

    .line 1321
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Beginning index larger than ending index: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1325
    :cond_2d
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "End index: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " >= "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1318
    :cond_4c
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Beginning index: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " < 0"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_68
    return v0
.end method

.method public static copyFrom([B)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 3

    const/4 v0, 0x0

    .line 409
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public static copyFrom([BII)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 5

    add-int v0, p1, p2

    .line 398
    array-length v1, p0

    invoke-static {p1, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->checkRange(III)I

    .line 399
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    sget-object v1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->byteArrayCopier:Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteArrayCopier;

    invoke-interface {v1, p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteArrayCopier;->copyFrom([BII)[B

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    return-object v0
.end method

.method public static copyFromUtf8(Ljava/lang/String;)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 3

    .line 502
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    sget-object v1, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    return-object v0
.end method

.method private static toInt(B)I
    .registers 1

    .line 0
    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private truncateAndEscapeForDisplay()Ljava/lang/String;
    .registers 4

    .line 1343
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    const/16 v1, 0x32

    if-gt v0, v1, :cond_d

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/TextFormatEscaper;->escapeBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->substring(II)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/TextFormatEscaper;->escapeBytes(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "..."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static wrap([B)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 2

    .line 431
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    return-object v0
.end method

.method static wrap([BII)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 4

    .line 439
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$BoundedByteString;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$BoundedByteString;-><init>([BII)V

    return-object v0
.end method


# virtual methods
.method public abstract byteAt(I)B
.end method

.method protected abstract copyToInternal([BIII)V
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public final hashCode()I
    .registers 3

    .line 965
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->hash:I

    if-nez v0, :cond_12

    .line 968
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    const/4 v1, 0x0

    .line 969
    invoke-virtual {p0, v0, v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->partialHash(III)I

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    .line 973
    :cond_10
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->hash:I

    :cond_12
    return v0
.end method

.method abstract internalByteAt(I)B
.end method

.method public abstract isValidUtf8()Z
.end method

.method public iterator()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteIterator;
    .registers 2

    .line 154
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$1;

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$1;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-object v0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 53
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->iterator()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteIterator;

    move-result-object p0

    return-object p0
.end method

.method protected abstract partialHash(III)I
.end method

.method protected final peekCachedHashCode()I
    .registers 1

    .line 1273
    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->hash:I

    return p0
.end method

.method public abstract size()I
.end method

.method public abstract substring(II)Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
.end method

.method public final toByteArray()[B
    .registers 4

    .line 745
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    if-nez v0, :cond_9

    .line 747
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    .line 749
    :cond_9
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 750
    invoke-virtual {p0, v1, v2, v2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->copyToInternal([BIII)V

    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 1332
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1335
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 1336
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1337
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->truncateAndEscapeForDisplay()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1332
    const-string v1, "<ByteString@%s size=%d contents=\"%s\">"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final toString(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 3

    .line 855
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    if-nez v0, :cond_9

    const-string p0, ""

    return-object p0

    :cond_9
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toStringInternal(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected abstract toStringInternal(Ljava/nio/charset/Charset;)Ljava/lang/String;
.end method

.method public final toStringUtf8()Ljava/lang/String;
    .registers 2

    .line 875
    sget-object v0, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method abstract writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/ByteOutput;)V
.end method
