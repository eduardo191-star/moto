.class abstract Lcom/android/server/nearby/com/google/common/hash/AbstractByteHasher;
.super Lcom/android/server/nearby/com/google/common/hash/AbstractHasher;
.source "AbstractByteHasher.java"


# instance fields
.field private final scratch:Ljava/nio/ByteBuffer;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 35
    invoke-direct {p0}, Lcom/android/server/nearby/com/google/common/hash/AbstractHasher;-><init>()V

    const/16 v0, 0x8

    .line 36
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/com/google/common/hash/AbstractByteHasher;->scratch:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public putBytes([BII)Lcom/android/server/nearby/com/google/common/hash/Hasher;
    .registers 6

    add-int v0, p2, p3

    .line 94
    array-length v1, p1

    invoke-static {p2, v0, v1}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkPositionIndexes(III)V

    .line 95
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/nearby/com/google/common/hash/AbstractByteHasher;->update([BII)V

    return-object p0
.end method

.method protected abstract update([BII)V
.end method
