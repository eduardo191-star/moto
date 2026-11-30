.class public abstract Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;
.super Lcom/android/server/deviceconfig/internal/protobuf/ByteOutput;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;
    }
.end annotation


# static fields
.field private static final HAS_UNSAFE_ARRAY_OPERATIONS:Z

.field private static final logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    const-class v0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;->logger:Ljava/util/logging/Logger;

    .line 38
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/UnsafeUtil;->hasUnsafeArrayOperations()Z

    move-result v0

    sput-boolean v0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 201
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/ByteOutput;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$1;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;-><init>()V

    return-void
.end method

.method public static newInstance([B)Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;
    .registers 3

    const/4 v0, 0x0

    .line 92
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;->newInstance([BII)Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;

    move-result-object p0

    return-object p0
.end method

.method public static newInstance([BII)Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;
    .registers 4

    .line 103
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream$ArrayEncoder;-><init>([BII)V

    return-object v0
.end method


# virtual methods
.method public final checkNoSpaceLeft()V
    .registers 2

    .line 915
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/CodedOutputStream;->spaceLeft()I

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 916
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Did not write as much data as expected."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public abstract spaceLeft()I
.end method
