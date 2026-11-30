.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/Internal;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final EMPTY_BYTE_ARRAY:[B

.field public static final UTF_8:Ljava/nio/charset/Charset;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    const-string v0, "UTF-8"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 8
    .line 9
    const-string v0, "ISO-8859-1"

    .line 10
    .line 11
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 12
    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    new-array v1, v0, [B

    .line 16
    .line 17
    sput-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    .line 18
    .line 19
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 20
    .line 21
    .line 22
    new-instance v2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$ArrayDecoder;

    .line 23
    .line 24
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    const v3, 0x7fffffff

    .line 28
    .line 29
    .line 30
    iput v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    .line 31
    .line 32
    iput-object v1, v2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    .line 33
    .line 34
    add-int v1, v0, v0

    .line 35
    .line 36
    iput v1, v2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    .line 37
    .line 38
    iput v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 39
    .line 40
    iput v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    :try_start_2c
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$ArrayDecoder;->pushLimit(I)I
    :try_end_2f
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException; {:try_start_2c .. :try_end_2f} :catch_30

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :catch_30
    move-exception v0

    .line 50
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 51
    .line 52
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 53
    .line 54
    .line 55
    throw v1
.end method

.method public static checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 2

    .line 1
    if-eqz p0, :cond_3

    .line 2
    .line 3
    return-void

    .line 4
    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    .line 5
    .line 6
    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    throw p0
.end method

.method public static hashLong(J)I
    .registers 4

    .line 1
    const/16 v0, 0x20

    .line 2
    .line 3
    ushr-long v0, p0, v0

    .line 4
    .line 5
    xor-long/2addr p0, v0

    .line 6
    long-to-int p0, p0

    .line 7
    return p0
.end method
