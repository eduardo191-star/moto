.class abstract Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;
.super Lcom/android/x/ranging/com/google/common/hash/AbstractHasher;
.source "AbstractByteHasher.java"


# instance fields
.field private final scratch:Ljava/nio/ByteBuffer;


# direct methods
.method constructor <init>()V
    .registers 3

    .line 35
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/hash/AbstractHasher;-><init>()V

    const/16 v0, 0x8

    .line 36
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->scratch:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private update(I)Lcom/android/x/ranging/com/google/common/hash/Hasher;
    .registers 4

    .line 69
    :try_start_0
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->scratch:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->update([BII)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_10

    .line 71
    iget-object p1, p0, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->scratch:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/hash/Java8Compatibility;->clear(Ljava/nio/Buffer;)V

    return-object p0

    :catchall_10
    move-exception p1

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->scratch:Ljava/nio/ByteBuffer;

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/hash/Java8Compatibility;->clear(Ljava/nio/Buffer;)V

    .line 72
    throw p1
.end method


# virtual methods
.method public putBytes([B)Lcom/android/x/ranging/com/google/common/hash/Hasher;
    .registers 2

    .line 86
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->update([B)V

    return-object p0
.end method

.method public putInt(I)Lcom/android/x/ranging/com/google/common/hash/Hasher;
    .registers 3

    .line 116
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->scratch:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 p1, 0x4

    .line 117
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->update(I)Lcom/android/x/ranging/com/google/common/hash/Hasher;

    move-result-object p0

    return-object p0
.end method

.method protected update([B)V
    .registers 4

    const/4 v0, 0x0

    .line 43
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;->update([BII)V

    return-void
.end method

.method protected abstract update([BII)V
.end method
