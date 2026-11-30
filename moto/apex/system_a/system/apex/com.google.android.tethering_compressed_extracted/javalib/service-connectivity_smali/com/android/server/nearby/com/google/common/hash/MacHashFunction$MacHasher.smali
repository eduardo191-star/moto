.class final Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;
.super Lcom/android/server/nearby/com/google/common/hash/AbstractByteHasher;
.source "MacHashFunction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/com/google/common/hash/MacHashFunction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MacHasher"
.end annotation


# instance fields
.field private done:Z

.field private final mac:Ljavax/crypto/Mac;


# direct methods
.method private constructor <init>(Ljavax/crypto/Mac;)V
    .registers 2

    .line 102
    invoke-direct {p0}, Lcom/android/server/nearby/com/google/common/hash/AbstractByteHasher;-><init>()V

    .line 103
    iput-object p1, p0, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;->mac:Ljavax/crypto/Mac;

    return-void
.end method

.method synthetic constructor <init>(Ljavax/crypto/Mac;Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$1;)V
    .registers 3

    .line 98
    invoke-direct {p0, p1}, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;-><init>(Ljavax/crypto/Mac;)V

    return-void
.end method

.method private checkNotDone()V
    .registers 2

    .line 132
    iget-boolean p0, p0, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;->done:Z

    xor-int/lit8 p0, p0, 0x1

    const-string v0, "Cannot re-use a Hasher after calling hash() on it"

    invoke-static {p0, v0}, Lcom/android/server/nearby/com/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public hash()Lcom/android/server/nearby/com/google/common/hash/HashCode;
    .registers 2

    .line 137
    invoke-direct {p0}, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;->checkNotDone()V

    const/4 v0, 0x1

    .line 138
    iput-boolean v0, p0, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;->done:Z

    .line 139
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;->mac:Ljavax/crypto/Mac;

    invoke-virtual {p0}, Ljavax/crypto/Mac;->doFinal()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/nearby/com/google/common/hash/HashCode;->fromBytesNoCopy([B)Lcom/android/server/nearby/com/google/common/hash/HashCode;

    move-result-object p0

    return-object p0
.end method

.method protected update([BII)V
    .registers 4

    .line 120
    invoke-direct {p0}, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;->checkNotDone()V

    .line 121
    iget-object p0, p0, Lcom/android/server/nearby/com/google/common/hash/MacHashFunction$MacHasher;->mac:Ljavax/crypto/Mac;

    invoke-virtual {p0, p1, p2, p3}, Ljavax/crypto/Mac;->update([BII)V

    return-void
.end method
