.class public abstract Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;
.super Ljava/lang/Object;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream$ArrayDecoder;
    }
.end annotation


# static fields
.field private static volatile defaultRecursionLimit:I = 0x64


# instance fields
.field recursionLimit:I

.field private shouldDiscardUnknownFields:Z

.field sizeLimit:I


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
    sget v0, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->defaultRecursionLimit:I

    iput v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->recursionLimit:I

    const v0, 0x7fffffff

    .line 51
    iput v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->sizeLimit:I

    const/4 v0, 0x0

    .line 427
    iput-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->shouldDiscardUnknownFields:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream$1;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;-><init>()V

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

.method public static newInstance([B)Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;
    .registers 3

    const/4 v0, 0x0

    .line 112
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->newInstance([BII)Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance([BII)Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;
    .registers 4

    const/4 v0, 0x0

    .line 117
    invoke-static {p0, p1, p2, v0}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;->newInstance([BIIZ)Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;

    move-result-object p0

    return-object p0
.end method

.method static newInstance([BIIZ)Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream;
    .registers 10

    .line 123
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream$ArrayDecoder;

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream$ArrayDecoder;-><init>([BIIZLcom/android/server/deviceconfig/internal/protobuf/CodedInputStream$1;)V

    .line 130
    :try_start_a
    invoke-virtual {v0, v3}, Lcom/android/server/deviceconfig/internal/protobuf/CodedInputStream$ArrayDecoder;->pushLimit(I)I
    :try_end_d
    .catch Lcom/android/server/deviceconfig/internal/protobuf/InvalidProtocolBufferException; {:try_start_a .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception v0

    move-object p0, v0

    .line 139
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
