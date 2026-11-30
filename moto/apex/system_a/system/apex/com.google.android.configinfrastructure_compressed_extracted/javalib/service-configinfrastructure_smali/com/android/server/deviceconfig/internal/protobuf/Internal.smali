.class public abstract Lcom/android/server/deviceconfig/internal/protobuf/Internal;
.super Ljava/lang/Object;
.source "Internal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLite;,
        Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;,
        Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumVerifier;,
        Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLiteMap;
    }
.end annotation


# static fields
.field public static final EMPTY_BYTE_ARRAY:[B

.field public static final EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

.field public static final EMPTY_CODED_INPUT_STREAM:Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;

.field static final ISO_8859_1:Ljava/nio/charset/Charset;

.field static final US_ASCII:Ljava/nio/charset/Charset;

.field static final UTF_8:Ljava/nio/charset/Charset;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 35
    const-string v0, "US-ASCII"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->US_ASCII:Ljava/nio/charset/Charset;

    .line 36
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 37
    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->ISO_8859_1:Ljava/nio/charset/Charset;

    const/4 v0, 0x0

    .line 360
    new-array v0, v0, [B

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    .line 363
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sput-object v1, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    .line 367
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->newInstance([B)Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->EMPTY_CODED_INPUT_STREAM:Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;

    return-void
.end method

.method static checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .line 42
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method static checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    if-eqz p0, :cond_3

    return-object p0

    .line 50
    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static hashBoolean(Z)I
    .registers 1

    .line 0
    if-eqz p0, :cond_5

    const/16 p0, 0x4cf

    return p0

    :cond_5
    const/16 p0, 0x4d5

    return p0
.end method

.method public static hashCode([B)I
    .registers 3

    const/4 v0, 0x0

    .line 265
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashCode([BII)I

    move-result p0

    return p0
.end method

.method static hashCode([BII)I
    .registers 3

    .line 274
    invoke-static {p2, p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->partialHash(I[BII)I

    move-result p0

    if-nez p0, :cond_7

    const/4 p0, 0x1

    :cond_7
    return p0
.end method

.method public static hashLong(J)I
    .registers 4

    .line 0
    const/16 v0, 0x20

    ushr-long v0, p0, v0

    xor-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method public static isValidUtf8([B)Z
    .registers 1

    .line 161
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/Utf8;->isValidUtf8([B)Z

    move-result p0

    return p0
.end method

.method static partialHash(I[BII)I
    .registers 6

    move v0, p2

    :goto_1
    add-int v1, p2, p3

    if-ge v0, v1, :cond_d

    mul-int/lit8 p0, p0, 0x1f

    .line 281
    aget-byte v1, p1, v0

    add-int/2addr p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_d
    return p0
.end method

.method public static toStringUtf8([B)Ljava/lang/String;
    .registers 3

    .line 171
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method
