.class abstract Lcom/android/x/ranging/com/google/common/hash/Hashing$Sha256Holder;
.super Ljava/lang/Object;
.source "Hashing.java"


# static fields
.field static final SHA_256:Lcom/android/x/ranging/com/google/common/hash/HashFunction;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 252
    new-instance v0, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction;

    const-string v1, "SHA-256"

    const-string v2, "Hashing.sha256()"

    invoke-direct {v0, v1, v2}, Lcom/android/x/ranging/com/google/common/hash/MessageDigestHashFunction;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/hash/Hashing$Sha256Holder;->SHA_256:Lcom/android/x/ranging/com/google/common/hash/HashFunction;

    return-void
.end method
