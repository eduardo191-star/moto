.class public abstract Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
.super Ljava/lang/Object;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;,
        Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;
    }
.end annotation


# static fields
.field private static volatile defaultRecursionLimit:I = 0x64


# instance fields
.field recursionDepth:I

.field recursionLimit:I

.field private shouldDiscardUnknownFields:Z

.field sizeLimit:I

.field wrapper:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    sget v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->defaultRecursionLimit:I

    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionLimit:I

    const v0, 0x7fffffff

    .line 51
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->sizeLimit:I

    const/4 v0, 0x0

    .line 427
    iput-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->shouldDiscardUnknownFields:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$1;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;-><init>()V

    return-void
.end method

.method public static decodeZigZag32(I)I
    .registers 2

    .line 0
    ushr-int/lit8 v0, p0, 0x1

    and-int/lit8 p0, p0, 0x1

    neg-int p0, p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public static decodeZigZag64(J)J
    .registers 6

    .line 0
    const/4 v0, 0x1

    ushr-long v0, p0, v0

    const-wide/16 v2, 0x1

    and-long/2addr p0, v2

    neg-long p0, p0

    xor-long/2addr p0, v0

    return-wide p0
.end method

.method public static newInstance(Ljava/io/InputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
    .registers 2

    const/16 v0, 0x1000

    .line 58
    invoke-static {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;I)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance(Ljava/io/InputStream;I)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
    .registers 4

    if-lez p1, :cond_12

    if-nez p0, :cond_b

    .line 68
    sget-object p0, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->newInstance([B)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    move-result-object p0

    return-object p0

    .line 70
    :cond_b
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$StreamDecoder;-><init>(Ljava/io/InputStream;ILcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$1;)V

    return-object v0

    .line 64
    :cond_12
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bufferSize must be > 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static newInstance([B)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
    .registers 3

    const/4 v0, 0x0

    .line 112
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->newInstance([BII)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance([BII)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
    .registers 4

    const/4 v0, 0x0

    .line 117
    invoke-static {p0, p1, p2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->newInstance([BIIZ)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    move-result-object p0

    return-object p0
.end method

.method static newInstance([BIIZ)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;
    .registers 10

    .line 123
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;-><init>([BIIZLcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$1;)V

    .line 130
    :try_start_a
    invoke-virtual {v0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream$ArrayDecoder;->pushLimit(I)I
    :try_end_d
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException; {:try_start_a .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception v0

    move-object p0, v0

    .line 139
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public abstract checkLastTagWas(I)V
.end method

.method public checkRecursionLimit()V
    .registers 2

    .line 176
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionLimit:I

    if-ge v0, p0, :cond_7

    return-void

    .line 177
    :cond_7
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public abstract getTotalBytesRead()I
.end method

.method public abstract isAtEnd()Z
.end method

.method public abstract popLimit(I)V
.end method

.method public abstract pushLimit(I)I
.end method

.method public abstract readBool()Z
.end method

.method public abstract readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
.end method

.method public abstract readDouble()D
.end method

.method public abstract readEnum()I
.end method

.method public abstract readFixed32()I
.end method

.method public abstract readFixed64()J
.end method

.method public abstract readFloat()F
.end method

.method public abstract readInt32()I
.end method

.method public abstract readInt64()J
.end method

.method public abstract readSFixed32()I
.end method

.method public abstract readSFixed64()J
.end method

.method public abstract readSInt32()I
.end method

.method public abstract readSInt64()J
.end method

.method public abstract readString()Ljava/lang/String;
.end method

.method public abstract readStringRequireUtf8()Ljava/lang/String;
.end method

.method public abstract readTag()I
.end method

.method public abstract readUInt32()I
.end method

.method public abstract readUInt64()J
.end method

.method public abstract skipField(I)Z
.end method

.method public skipMessage()V
    .registers 3

    .line 228
    :cond_0
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1c

    .line 232
    :cond_7
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->checkRecursionLimit()V

    .line 233
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    .line 234
    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result v0

    .line 235
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    if-nez v0, :cond_0

    :goto_1c
    return-void
.end method
