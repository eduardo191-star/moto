.class public Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
.super Ljava/lang/Object;
.source "PresenceDiscoveryResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/presence/PresenceDiscoveryResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mEncryptedIdentityTag:[B

.field private final mExtendedProperties:Ljava/util/List;

.field private final mPresenceActions:Ljava/util/List;

.field private mPublicCredential:Landroid/nearby/PublicCredential;

.field private mRssi:I

.field private mSalt:[B

.field private mTxPower:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 169
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mEncryptedIdentityTag:[B

    .line 172
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mPresenceActions:Ljava/util/List;

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mExtendedProperties:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addExtendedProperties(Landroid/nearby/DataElement;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 4

    .line 219
    invoke-virtual {p1}, Landroid/nearby/DataElement;->getKey()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_22

    .line 220
    invoke-virtual {p1}, Landroid/nearby/DataElement;->getValue()[B

    move-result-object p1

    .line 221
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    const/4 v0, 0x0

    .line 222
    aget-byte p1, p1, v0

    invoke-static {p1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->addPresenceAction(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    return-object p0

    .line 224
    :cond_1a
    const-string p1, "NearbyService"

    const-string v0, "invalid action data element"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    .line 227
    :cond_22
    iget-object v0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mExtendedProperties:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addExtendedProperties(Ljava/util/List;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 3

    .line 234
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nearby/DataElement;

    .line 235
    invoke-virtual {p0, v0}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->addExtendedProperties(Landroid/nearby/DataElement;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;

    goto :goto_4

    :cond_14
    return-object p0
.end method

.method public addPresenceAction(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 3

    .line 213
    iget-object v0, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mPresenceActions:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/server/nearby/presence/PresenceDiscoveryResult;
    .registers 10

    .line 242
    new-instance v0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;

    iget v1, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mTxPower:I

    iget v2, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mRssi:I

    iget-object v3, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mSalt:[B

    iget-object v4, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mPresenceActions:Ljava/util/List;

    iget-object v5, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mPublicCredential:Landroid/nearby/PublicCredential;

    iget-object v6, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mExtendedProperties:Ljava/util/List;

    iget-object v7, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mEncryptedIdentityTag:[B

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Lcom/android/server/nearby/presence/PresenceDiscoveryResult;-><init>(II[BLjava/util/List;Landroid/nearby/PublicCredential;Ljava/util/List;[BLcom/android/server/nearby/presence/PresenceDiscoveryResult-IA;)V

    return-object v0
.end method

.method public setEncryptedIdentityTag([B)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 2

    .line 207
    iput-object p1, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mEncryptedIdentityTag:[B

    return-object p0
.end method

.method public setPublicCredential(Landroid/nearby/PublicCredential;)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 2

    if-eqz p1, :cond_4

    .line 197
    iput-object p1, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mPublicCredential:Landroid/nearby/PublicCredential;

    :cond_4
    return-object p0
.end method

.method public setRssi(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 2

    .line 184
    iput p1, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mRssi:I

    return-object p0
.end method

.method public setSalt([B)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 2

    .line 190
    iput-object p1, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mSalt:[B

    return-object p0
.end method

.method public setTxPower(I)Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;
    .registers 2

    .line 178
    iput p1, p0, Lcom/android/server/nearby/presence/PresenceDiscoveryResult$Builder;->mTxPower:I

    return-object p0
.end method
