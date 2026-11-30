.class final Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;
.super Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;
.source "MessageDigestHashFunction.java"


# instance fields
.field private final bytes:I

.field private final digest:Ljava/security/MessageDigest;

.field private done:Z


# direct methods
.method private constructor <init>(Ljava/security/MessageDigest;I)V
    .registers 3

    .line 135
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/hash/AbstractByteHasher;-><init>()V

    .line 136
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->digest:Ljava/security/MessageDigest;

    .line 137
    iput p2, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->bytes:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/security/MessageDigest;ILcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$1;)V
    .registers 4

    .line 130
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;-><init>(Ljava/security/MessageDigest;I)V

    return-void
.end method

.method private checkNotDone()V
    .registers 2

    .line 159
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->done:Z

    xor-int/lit8 p0, p0, 0x1

    const-string v0, "Cannot re-use a Hasher after calling hash() on it"

    invoke-static {p0, v0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public hash()Lcom/android/x/ranging/com/google/common/hash/HashCode;
    .registers 4

    .line 164
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->checkNotDone()V

    const/4 v0, 0x1

    .line 165
    iput-boolean v0, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->done:Z

    .line 166
    iget v0, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->bytes:I

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->digest:Ljava/security/MessageDigest;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->getDigestLength()I

    move-result v1

    .line 168
    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->digest:Ljava/security/MessageDigest;

    if-ne v0, v1, :cond_1b

    .line 167
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/hash/HashCode;->fromBytesNoCopy([B)Lcom/android/x/ranging/com/google/common/hash/HashCode;

    move-result-object p0

    return-object p0

    .line 168
    :cond_1b
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    iget p0, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->bytes:I

    invoke-static {v0, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/hash/HashCode;->fromBytesNoCopy([B)Lcom/android/x/ranging/com/google/common/hash/HashCode;

    move-result-object p0

    return-object p0
.end method

.method protected update([BII)V
    .registers 4

    .line 148
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->checkNotDone()V

    .line 149
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction$MessageDigestHasher;->digest:Ljava/security/MessageDigest;

    invoke-virtual {p0, p1, p2, p3}, Ljava/security/MessageDigest;->update([BII)V

    return-void
.end method
