.class public Lcom/android/server/nearby/presence/PresenceDiscoveryResult;
.super Ljava/lang/Object;
.source "PresenceDiscoveryResult.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    }
.end annotation


# instance fields
.field private final mEncryptedIdentityTag:[B

.field private final mExtendedProperties:Ljava/util/List;

.field private final mPresenceActions:Ljava/util/List;

.field private final mPublicCredential:Landroid/nearby/PublicCredential;

.field private final mRssi:I

.field private final mSalt:[B

.field private final mTxPower:I


# direct methods
.method private constructor <init>(II[BLjava/util/List;Landroid/nearby/PublicCredential;Ljava/util/List;[B)V
    .registers 8

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput p1, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mTxPower:I

    .line 87
    iput p2, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mRssi:I

    .line 88
    iput-object p3, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mSalt:[B

    .line 89
    iput-object p4, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mPresenceActions:Ljava/util/List;

    .line 90
    iput-object p5, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mPublicCredential:Landroid/nearby/PublicCredential;

    .line 91
    iput-object p6, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mExtendedProperties:Ljava/util/List;

    .line 92
    iput-object p7, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mEncryptedIdentityTag:[B

    return-void
.end method

.method synthetic constructor <init>(II[BLjava/util/List;Landroid/nearby/PublicCredential;Ljava/util/List;[BLcom/android/server/nearby/presence/PresenceDiscoveryResult-IA;)V
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;-><init>(II[BLjava/util/List;Landroid/nearby/PublicCredential;Ljava/util/List;[B)V

    return-void
.end method

.method private actionMatches(Ljava/util/List;)Z
    .registers 3

    .line 111
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 114
    :cond_8
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mPresenceActions:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$$ExternalSyntheticLambda0;-><init>(Ljava/util/List;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static fromDevice(Landroid/nearby/NearbyDeviceParcelable;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult;
    .registers 5

    .line 42
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getPresenceDevice()Landroid/nearby/PresenceDevice;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 44
    new-instance v1, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    invoke-direct {v1}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;-><init>()V

    .line 45
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getTxPower()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setTxPower(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v1

    .line 46
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getRssi()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setRssi(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v1

    .line 47
    invoke-virtual {v0}, Landroid/nearby/PresenceDevice;->getSalt()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setSalt([B)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v1

    .line 48
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getPublicCredential()Landroid/nearby/PublicCredential;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setPublicCredential(Landroid/nearby/PublicCredential;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v1

    .line 49
    invoke-virtual {v0}, Landroid/nearby/PresenceDevice;->getExtendedProperties()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->addExtendedProperties(Ljava/util/List;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v0

    .line 50
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getEncryptionKeyTag()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setEncryptedIdentityTag([B)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object p0

    .line 51
    invoke-virtual {p0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->build()Lcom/android/server/nearby/presence/PresenceDiscoveryResult;

    move-result-object p0

    return-object p0

    .line 53
    :cond_40
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getSalt()[B

    move-result-object v0

    if-nez v0, :cond_49

    const/4 v0, 0x0

    .line 55
    new-array v0, v0, [B

    .line 58
    :cond_49
    new-instance v1, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    invoke-direct {v1}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;-><init>()V

    .line 59
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getTxPower()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setTxPower(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v2

    .line 60
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getRssi()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setRssi(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v2

    .line 61
    invoke-virtual {v2, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setSalt([B)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v0

    .line 62
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getAction()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->addPresenceAction(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    move-result-object v0

    .line 63
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getPublicCredential()Landroid/nearby/PublicCredential;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->setPublicCredential(Landroid/nearby/PublicCredential;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    .line 64
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getPresenceDevice()Landroid/nearby/PresenceDevice;

    move-result-object v0

    if-eqz v0, :cond_82

    .line 65
    invoke-virtual {p0}, Landroid/nearby/NearbyDeviceParcelable;->getPresenceDevice()Landroid/nearby/PresenceDevice;

    move-result-object p0

    invoke-virtual {p0}, Landroid/nearby/PresenceDevice;->getExtendedProperties()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->addExtendedProperties(Ljava/util/List;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    .line 67
    :cond_82
    invoke-virtual {v1}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->build()Lcom/android/server/nearby/presence/PresenceDiscoveryResult;

    move-result-object p0

    return-object p0
.end method

.method private identityMatches(Ljava/util/List;)Z
    .registers 5

    .line 148
    iget-object v0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mEncryptedIdentityTag:[B

    array-length v0, v0

    const/4 v1, 0x1

    if-nez v0, :cond_7

    return v1

    .line 151
    :cond_7
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nearby/PublicCredential;

    .line 152
    iget-object v2, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mEncryptedIdentityTag:[B

    .line 153
    invoke-virtual {v0}, Landroid/nearby/PublicCredential;->getEncryptedMetadataKeyTag()[B

    move-result-object v0

    .line 152
    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_b

    return v1

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method private pathLossMatches(I)Z
    .registers 3

    .line 107
    iget v0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mTxPower:I

    iget p0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mRssi:I

    sub-int/2addr v0, p0

    if-gt v0, p1, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method accountKeyMatches(Ljava/util/List;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/nearby/DataElement;",
            ">;)Z"
        }
    .end annotation

    .line 119
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 120
    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mExtendedProperties:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v2, 0x9

    if-eqz v1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/nearby/DataElement;

    .line 121
    invoke-virtual {v1}, Landroid/nearby/DataElement;->getKey()I

    move-result v3

    if-eq v3, v2, :cond_20

    goto :goto_b

    .line 124
    :cond_20
    invoke-virtual {v1}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 126
    :cond_28
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2c
    :goto_2c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/nearby/DataElement;

    .line 127
    invoke-virtual {p1}, Landroid/nearby/DataElement;->getKey()I

    move-result v1

    if-eq v1, v2, :cond_3f

    goto :goto_2c

    .line 131
    :cond_3f
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_43
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 132
    invoke-virtual {p1}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_43

    const/4 p0, 0x1

    return p0

    :cond_5b
    const/4 p0, 0x0

    return p0
.end method

.method public getExtendedProperties()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/nearby/DataElement;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->mExtendedProperties:Ljava/util/List;

    return-object p0
.end method

.method public matches(Landroid/nearby/PresenceScanFilter;)Z
    .registers 4

    .line 97
    invoke-virtual {p1}, Landroid/nearby/PresenceScanFilter;->getExtendedProperties()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->accountKeyMatches(Ljava/util/List;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    return v1

    .line 101
    :cond_c
    invoke-virtual {p1}, Landroid/nearby/PresenceScanFilter;->getMaxPathLoss()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->pathLossMatches(I)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 102
    invoke-virtual {p1}, Landroid/nearby/PresenceScanFilter;->getPresenceActions()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->actionMatches(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 103
    invoke-virtual {p1}, Landroid/nearby/PresenceScanFilter;->getCredentials()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;->identityMatches(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_2b

    return v1

    :cond_2b
    const/4 p0, 0x0

    return p0
.end method
