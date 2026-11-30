.class public Lcom/android/server/nearby/presence/FastAdvertisement;
.super Lcom/android/server/nearby/presence/Advertisement;
.source "FastAdvertisement.java"


# instance fields
.field private final mLtvFieldCount:I

.field private final mTxPower:Ljava/lang/Byte;


# direct methods
.method constructor <init>(I[B[BLjava/util/List;Ljava/lang/Byte;)V
    .registers 7

    .line 113
    invoke-direct {p0}, Lcom/android/server/nearby/presence/Advertisement;-><init>()V

    const/4 v0, 0x0

    .line 114
    iput v0, p0, Lcom/android/server/nearby/presence/Advertisement;->mVersion:I

    .line 115
    iput p1, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentityType:I

    .line 116
    iput-object p2, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentity:[B

    .line 117
    iput-object p3, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    .line 118
    iput-object p4, p0, Lcom/android/server/nearby/presence/Advertisement;->mActions:Ljava/util/List;

    .line 119
    iput-object p5, p0, Lcom/android/server/nearby/presence/FastAdvertisement;->mTxPower:Ljava/lang/Byte;

    .line 121
    array-length p1, p2

    const/4 p2, 0x1

    add-int/2addr p1, p2

    array-length p3, p3

    add-int/2addr p1, p3

    .line 125
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p3

    add-int/2addr p1, p3

    add-int/2addr p1, p2

    if-eqz p5, :cond_1f

    const/4 p3, 0x4

    goto :goto_20

    :cond_1f
    const/4 p3, 0x3

    .line 130
    :goto_20
    iput p1, p0, Lcom/android/server/nearby/presence/Advertisement;->mLength:I

    .line 131
    iput p3, p0, Lcom/android/server/nearby/presence/FastAdvertisement;->mLtvFieldCount:I

    const/16 p0, 0x18

    if-gt p1, p0, :cond_29

    move v0, p2

    .line 132
    :cond_29
    const-string p0, "FastAdvertisement exceeds maximum length"

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    return-void
.end method

.method public static createFromRequest(Landroid/nearby/PresenceBroadcastRequest;)Lcom/android/server/nearby/presence/FastAdvertisement;
    .registers 8

    .line 64
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getSalt()[B

    move-result-object v3

    .line 65
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getCredential()Landroid/nearby/PrivateCredential;

    move-result-object v0

    invoke-virtual {v0}, Landroid/nearby/PrivateCredential;->getMetadataEncryptionKey()[B

    move-result-object v2

    .line 66
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getActions()Ljava/util/List;

    move-result-object v4

    .line 67
    array-length v0, v3

    const/4 v1, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v0, v1, :cond_18

    move v0, v6

    goto :goto_19

    :cond_18
    move v0, v5

    :goto_19
    const-string v1, "FastAdvertisement\'s salt does not match correct length"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 70
    array-length v0, v2

    const/16 v1, 0xe

    if-ne v0, v1, :cond_25

    move v0, v6

    goto :goto_26

    :cond_25
    move v0, v5

    :goto_26
    const-string v1, "FastAdvertisement\'s identity does not match correct length"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 74
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v6

    const-string v1, "FastAdvertisement must contain at least one action"

    .line 73
    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 76
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x6

    if-gt v0, v1, :cond_3d

    move v5, v6

    :cond_3d
    const-string v0, "FastAdvertisement advertised actions cannot exceed max count 6"

    .line 75
    invoke-static {v5, v0}, Landroid/net/connectivity/com/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 79
    new-instance v0, Lcom/android/server/nearby/presence/FastAdvertisement;

    .line 80
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getCredential()Landroid/nearby/PrivateCredential;

    move-result-object v1

    invoke-virtual {v1}, Landroid/nearby/PrivateCredential;->getIdentityType()I

    move-result v1

    .line 84
    invoke-virtual {p0}, Landroid/nearby/PresenceBroadcastRequest;->getTxPower()I

    move-result p0

    int-to-byte p0, p0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/nearby/presence/FastAdvertisement;-><init>(I[B[BLjava/util/List;Ljava/lang/Byte;)V

    return-object v0
.end method


# virtual methods
.method public getLtvFieldCount()I
    .registers 1

    .line 145
    iget p0, p0, Lcom/android/server/nearby/presence/FastAdvertisement;->mLtvFieldCount:I

    return p0
.end method

.method public getTxPower()Ljava/lang/Byte;
    .registers 1

    .line 140
    iget-object p0, p0, Lcom/android/server/nearby/presence/FastAdvertisement;->mTxPower:Ljava/lang/Byte;

    return-object p0
.end method

.method public toBytes()[B
    .registers 4

    .line 90
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getLength()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 92
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getVersion()I

    move-result v1

    iget v2, p0, Lcom/android/server/nearby/presence/Advertisement;->mIdentityType:I

    invoke-static {v1, v2}, Lcom/android/server/nearby/presence/FastAdvertisementUtils;->constructHeader(II)B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 93
    iget-object v1, p0, Lcom/android/server/nearby/presence/Advertisement;->mSalt:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 94
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getIdentity()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 96
    iget-object v1, p0, Lcom/android/server/nearby/presence/FastAdvertisement;->mTxPower:Ljava/lang/Byte;

    if-nez v1, :cond_27

    const/4 v1, -0x1

    goto :goto_2b

    :cond_27
    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    :goto_2b
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 97
    iget-object p0, p0, Lcom/android/server/nearby/presence/Advertisement;->mActions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_34
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-byte v1, v1

    .line 98
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto :goto_34

    .line 100
    :cond_49
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 10

    .line 153
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getVersion()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 154
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getLength()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 155
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/FastAdvertisement;->getLtvFieldCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 156
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getIdentityType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 157
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getIdentity()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    .line 158
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getSalt()[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v6

    .line 159
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/Advertisement;->getActions()Ljava/util/List;

    move-result-object v7

    .line 160
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/FastAdvertisement;->getTxPower()Ljava/lang/Byte;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 150
    const-string v0, "FastAdvertisement:<VERSION: %s, length: %s, ltvFieldCount: %s, identityType: %s, identity: %s, salt: %s, actions: %s, txPower: %s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
