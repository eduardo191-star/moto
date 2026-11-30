.class public Lcom/android/server/wifi/util/EncryptedData;
.super Ljava/lang/Object;
.source "EncryptedData.java"


# instance fields
.field private final mEncryptedData:[B

.field private final mIv:[B


# direct methods
.method public constructor <init>([B[B)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    invoke-static {p2}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    iput-object p1, p0, Lcom/android/server/wifi/util/EncryptedData;->mEncryptedData:[B

    .line 35
    iput-object p2, p0, Lcom/android/server/wifi/util/EncryptedData;->mIv:[B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 48
    instance-of v0, p1, Lcom/android/server/wifi/util/EncryptedData;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 49
    :cond_6
    check-cast p1, Lcom/android/server/wifi/util/EncryptedData;

    .line 50
    iget-object v0, p0, Lcom/android/server/wifi/util/EncryptedData;->mEncryptedData:[B

    iget-object v2, p1, Lcom/android/server/wifi/util/EncryptedData;->mEncryptedData:[B

    invoke-static {v0, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object p0, p0, Lcom/android/server/wifi/util/EncryptedData;->mIv:[B

    iget-object p1, p1, Lcom/android/server/wifi/util/EncryptedData;->mIv:[B

    .line 51
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    return v1
.end method

.method public getEncryptedData()[B
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/android/server/wifi/util/EncryptedData;->mEncryptedData:[B

    return-object p0
.end method

.method public getIv()[B
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/android/server/wifi/util/EncryptedData;->mIv:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/android/server/wifi/util/EncryptedData;->mEncryptedData:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/util/EncryptedData;->mIv:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
