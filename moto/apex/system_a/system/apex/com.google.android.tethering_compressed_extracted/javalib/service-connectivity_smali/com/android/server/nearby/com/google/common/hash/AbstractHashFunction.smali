.class abstract Lcom/android/server/nearby/com/google/common/hash/AbstractHashFunction;
.super Ljava/lang/Object;
.source "AbstractHashFunction.java"

# interfaces
.implements Lcom/android/server/nearby/com/google/common/hash/HashFunction;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hashBytes([B)Lcom/android/server/nearby/com/google/common/hash/HashCode;
    .registers 4

    const/4 v0, 0x0

    .line 62
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/nearby/com/google/common/hash/AbstractHashFunction;->hashBytes([BII)Lcom/android/server/nearby/com/google/common/hash/HashCode;

    move-result-object p0

    return-object p0
.end method

.method public hashBytes([BII)Lcom/android/server/nearby/com/google/common/hash/HashCode;
    .registers 6

    add-int v0, p2, p3

    .line 67
    array-length v1, p1

    invoke-static {p2, v0, v1}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkPositionIndexes(III)V

    .line 68
    invoke-virtual {p0, p3}, Lcom/android/server/nearby/com/google/common/hash/AbstractHashFunction;->newHasher(I)Lcom/android/server/nearby/com/google/common/hash/Hasher;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/nearby/com/google/common/hash/Hasher;->putBytes([BII)Lcom/android/server/nearby/com/google/common/hash/Hasher;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/nearby/com/google/common/hash/Hasher;->hash()Lcom/android/server/nearby/com/google/common/hash/HashCode;

    move-result-object p0

    return-object p0
.end method

.method public newHasher(I)Lcom/android/server/nearby/com/google/common/hash/Hasher;
    .registers 4

    if-ltz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    .line 78
    :goto_5
    const-string v1, "expectedInputSize must be >= 0 but was %s"

    invoke-static {v0, v1, p1}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/String;I)V

    .line 80
    invoke-interface {p0}, Lcom/android/server/nearby/com/google/common/hash/HashFunction;->newHasher()Lcom/android/server/nearby/com/google/common/hash/Hasher;

    move-result-object p0

    return-object p0
.end method
