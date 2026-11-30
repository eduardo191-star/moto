.class public abstract Landroid/net/connectivity/com/google/protobuf/ByteString;
.super Ljava/lang/Object;
.source "ByteString.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$ByteArrayCopier;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$BoundedByteString;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$ByteIterator;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$SystemByteArrayCopier;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$ArraysByteArrayCopier;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$LeafByteString;,
        Landroid/net/connectivity/com/google/protobuf/ByteString$AbstractByteIterator;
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
.field public static final EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

.field private static final UNSIGNED_LEXICOGRAPHICAL_COMPARATOR:Ljava/util/Comparator;

.field private static final byteArrayCopier:Landroid/net/connectivity/com/google/protobuf/ByteString$ByteArrayCopier;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private hash:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 76
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;

    sget-object v1, Landroid/net/connectivity/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->EMPTY:Landroid/net/connectivity/com/google/protobuf/ByteString;

    .line 116
    invoke-static {}, Landroid/net/connectivity/com/google/protobuf/Android;->isOnAndroidDevice()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$SystemByteArrayCopier;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/google/protobuf/ByteString$SystemByteArrayCopier;-><init>(Landroid/net/connectivity/com/google/protobuf/ByteString$1;)V

    goto :goto_1b

    :cond_16
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$ArraysByteArrayCopier;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/google/protobuf/ByteString$ArraysByteArrayCopier;-><init>(Landroid/net/connectivity/com/google/protobuf/ByteString$1;)V

    :goto_1b
    sput-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->byteArrayCopier:Landroid/net/connectivity/com/google/protobuf/ByteString$ByteArrayCopier;

    .line 281
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$2;

    invoke-direct {v0}, Landroid/net/connectivity/com/google/protobuf/ByteString$2;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/google/protobuf/ByteString;->UNSIGNED_LEXICOGRAPHICAL_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 124
    iput v0, p0, Landroid/net/connectivity/com/google/protobuf/ByteString;->hash:I

    return-void
.end method

.method static synthetic access$200(B)I
    .registers 1

    .line 57
    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->toInt(B)I

    move-result p0

    return p0
.end method

.method static checkIndex(II)V
    .registers 5

    add-int/lit8 v0, p0, 0x1

    sub-int v0, p1, v0

    or-int/2addr v0, p0

    if-gez v0, :cond_39

    if-gez p0, :cond_1d

    .line 1308
    new-instance p1, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Index < 0: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1310
    :cond_1d
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Index > length: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39
    return-void
.end method

.method static checkRange(III)I
    .registers 6

    sub-int v0, p1, p0

    or-int v1, p0, p1

    or-int/2addr v1, v0

    sub-int v2, p2, p1

    or-int/2addr v1, v2

    if-gez v1, :cond_5f

    if-ltz p0, :cond_46

    if-ge p1, p0, :cond_2a

    .line 1331
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Beginning index larger than ending index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1335
    :cond_2a
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "End index: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " >= "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1328
    :cond_46
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Beginning index: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " < 0"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5f
    return v0
.end method

.method public static copyFrom([B)Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 3

    const/4 v0, 0x0

    .line 411
    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/net/connectivity/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public static copyFrom([BII)Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 5

    add-int v0, p1, p2

    .line 400
    array-length v1, p0

    invoke-static {p1, v0, v1}, Landroid/net/connectivity/com/google/protobuf/ByteString;->checkRange(III)I

    .line 401
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;

    sget-object v1, Landroid/net/connectivity/com/google/protobuf/ByteString;->byteArrayCopier:Landroid/net/connectivity/com/google/protobuf/ByteString$ByteArrayCopier;

    invoke-interface {v1, p0, p1, p2}, Landroid/net/connectivity/com/google/protobuf/ByteString$ByteArrayCopier;->copyFrom([BII)[B

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    return-object v0
.end method

.method public static copyFromUtf8(Ljava/lang/String;)Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 3

    .line 509
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;

    sget-object v1, Landroid/net/connectivity/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

    return-object v0
.end method

.method static newCodedBuilder(I)Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;
    .registers 3

    .line 1230
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/google/protobuf/ByteString$CodedBuilder;-><init>(ILandroid/net/connectivity/com/google/protobuf/ByteString$1;)V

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

    .line 1353
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->size()I

    move-result v0

    const/16 v1, 0x32

    if-gt v0, v1, :cond_d

    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/TextFormatEscaper;->escapeBytes(Landroid/net/connectivity/com/google/protobuf/ByteString;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Landroid/net/connectivity/com/google/protobuf/ByteString;->substring(II)Landroid/net/connectivity/com/google/protobuf/ByteString;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/TextFormatEscaper;->escapeBytes(Landroid/net/connectivity/com/google/protobuf/ByteString;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "..."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static wrap([B)Landroid/net/connectivity/com/google/protobuf/ByteString;
    .registers 2

    .line 438
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/google/protobuf/ByteString$LiteralByteString;-><init>([B)V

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

    .line 975
    iget v0, p0, Landroid/net/connectivity/com/google/protobuf/ByteString;->hash:I

    if-nez v0, :cond_12

    .line 978
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->size()I

    move-result v0

    const/4 v1, 0x0

    .line 979
    invoke-virtual {p0, v0, v1, v0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->partialHash(III)I

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    .line 983
    :cond_10
    iput v0, p0, Landroid/net/connectivity/com/google/protobuf/ByteString;->hash:I

    :cond_12
    return v0
.end method

.method abstract internalByteAt(I)B
.end method

.method public iterator()Landroid/net/connectivity/com/google/protobuf/ByteString$ByteIterator;
    .registers 2

    .line 157
    new-instance v0, Landroid/net/connectivity/com/google/protobuf/ByteString$1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/google/protobuf/ByteString$1;-><init>(Landroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-object v0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 56
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->iterator()Landroid/net/connectivity/com/google/protobuf/ByteString$ByteIterator;

    move-result-object p0

    return-object p0
.end method

.method protected abstract partialHash(III)I
.end method

.method protected final peekCachedHashCode()I
    .registers 1

    .line 1283
    iget p0, p0, Landroid/net/connectivity/com/google/protobuf/ByteString;->hash:I

    return p0
.end method

.method public abstract size()I
.end method

.method public abstract substring(II)Landroid/net/connectivity/com/google/protobuf/ByteString;
.end method

.method public final toByteArray()[B
    .registers 4

    .line 752
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->size()I

    move-result v0

    if-nez v0, :cond_9

    .line 754
    sget-object p0, Landroid/net/connectivity/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object p0

    .line 756
    :cond_9
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 757
    invoke-virtual {p0, v1, v2, v2, v0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->copyToInternal([BIII)V

    return-object v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    .line 1342
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1345
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 1346
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1347
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/ByteString;->truncateAndEscapeForDisplay()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1342
    const-string v1, "<ByteString@%s size=%d contents=\"%s\">"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method abstract writeTo(Landroid/net/connectivity/com/google/protobuf/ByteOutput;)V
.end method
