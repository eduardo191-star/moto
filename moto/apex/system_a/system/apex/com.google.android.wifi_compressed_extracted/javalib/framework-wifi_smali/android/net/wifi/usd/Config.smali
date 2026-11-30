.class public abstract Landroid/net/wifi/usd/Config;
.super Ljava/lang/Object;
.source "Config.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/usd/Config$ServiceProtoType;,
        Landroid/net/wifi/usd/Config$PublishType;,
        Landroid/net/wifi/usd/Config$SubscribeType;,
        Landroid/net/wifi/usd/Config$TransmissionType;
    }
.end annotation


# static fields
.field public static final blacklist MAX_NUM_OF_OPERATING_FREQUENCIES:I = 0x20

.field public static final blacklist PUBLISH_TYPE_DEFAULT_SOLICITED_AND_UNSOLICITED:I = 0x0

.field public static final blacklist PUBLISH_TYPE_SOLICITED:I = 0x2

.field public static final blacklist PUBLISH_TYPE_SOLICITED_AND_UNSOLICITED:I = 0x0

.field public static final blacklist PUBLISH_TYPE_UNSOLICITED:I = 0x1

.field public static final blacklist SERVICE_NAME_ANY:Ljava/lang/String; = "android.net.wifi.usd.ANY_SERVICE"

.field public static final whitelist SERVICE_PROTO_TYPE_CSA_MATTER:I = 0x1

.field public static final whitelist SERVICE_PROTO_TYPE_GENERIC:I = 0x0

.field public static final whitelist SUBSCRIBE_TYPE_ACTIVE:I = 0x1

.field public static final whitelist SUBSCRIBE_TYPE_PASSIVE:I = 0x0

.field public static final whitelist TRANSMISSION_TYPE_MULTICAST:I = 0x1

.field public static final whitelist TRANSMISSION_TYPE_UNICAST:I


# instance fields
.field private final blacklist mEnableRanging:Z

.field private final blacklist mOperatingFrequencies:[I

.field private final blacklist mPeerDevIks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field private final blacklist mRxMatchFilterTlv:[B

.field private final blacklist mSelfDevIk:[B

.field private final blacklist mServiceName:[B

.field private final blacklist mServiceProtoType:I

.field private final blacklist mServiceSpecificInfo:[B

.field private final blacklist mTtlSeconds:I

.field private final blacklist mTxMatchFilterTlv:[B


# direct methods
.method public constructor blacklist <init>([BII[B[B[B[IZ[BLjava/util/List;)V
    .registers 11
    .param p1, "serviceName"    # [B
    .param p2, "ttlSeconds"    # I
    .param p3, "serviceProtoType"    # I
    .param p4, "txMatchFilterTlv"    # [B
    .param p5, "rxMatchFilterTlv"    # [B
    .param p6, "serviceSpecificInfo"    # [B
    .param p7, "operatingFrequencies"    # [I
    .param p8, "enableRanging"    # Z
    .param p9, "selfDevIk"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII[B[B[B[IZ[B",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    .line 204
    .local p10, "peerDevIks":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 205
    iput-object p1, p0, Landroid/net/wifi/usd/Config;->mServiceName:[B

    .line 206
    iput p2, p0, Landroid/net/wifi/usd/Config;->mTtlSeconds:I

    .line 207
    iput p3, p0, Landroid/net/wifi/usd/Config;->mServiceProtoType:I

    .line 208
    iput-object p4, p0, Landroid/net/wifi/usd/Config;->mTxMatchFilterTlv:[B

    .line 209
    iput-object p5, p0, Landroid/net/wifi/usd/Config;->mRxMatchFilterTlv:[B

    .line 210
    iput-object p6, p0, Landroid/net/wifi/usd/Config;->mServiceSpecificInfo:[B

    .line 211
    iput-object p7, p0, Landroid/net/wifi/usd/Config;->mOperatingFrequencies:[I

    .line 212
    iput-boolean p8, p0, Landroid/net/wifi/usd/Config;->mEnableRanging:Z

    .line 213
    iput-object p9, p0, Landroid/net/wifi/usd/Config;->mSelfDevIk:[B

    .line 214
    iput-object p10, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    .line 215
    return-void
.end method

.method protected static blacklist readPeerDevIksFromParcel(Landroid/os/Parcel;)Ljava/util/List;
    .registers 5
    .param p0, "in"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            ")",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 411
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 412
    .local v0, "size":I
    if-gez v0, :cond_8

    .line 413
    const/4 v1, 0x0

    return-object v1

    .line 415
    :cond_8
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 416
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_e
    if-ge v2, v0, :cond_1a

    .line 417
    invoke-virtual {p0}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 416
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 419
    .end local v2    # "i":I
    :cond_1a
    return-object v1
.end method

.method protected static blacklist writePeerDevIksToParcel(Landroid/os/Parcel;Ljava/util/List;)V
    .registers 4
    .param p0, "dest"    # Landroid/os/Parcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    .line 399
    .local p1, "peerDevIks":Ljava/util/List;, "Ljava/util/List<[B>;"
    if-nez p1, :cond_7

    .line 400
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 401
    return-void

    .line 403
    :cond_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 404
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 405
    .local v1, "key":[B
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 406
    .end local v1    # "key":[B
    goto :goto_12

    .line 407
    :cond_22
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1, "o"    # Ljava/lang/Object;

    .line 437
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 438
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/usd/Config;

    const/4 v2, 0x0

    if-eqz v1, :cond_a1

    move-object v1, p1

    check-cast v1, Landroid/net/wifi/usd/Config;

    .line 441
    .local v1, "config":Landroid/net/wifi/usd/Config;
    iget v3, p0, Landroid/net/wifi/usd/Config;->mTtlSeconds:I

    iget v4, v1, Landroid/net/wifi/usd/Config;->mTtlSeconds:I

    if-ne v3, v4, :cond_a0

    iget v3, p0, Landroid/net/wifi/usd/Config;->mServiceProtoType:I

    iget v4, v1, Landroid/net/wifi/usd/Config;->mServiceProtoType:I

    if-ne v3, v4, :cond_a0

    iget-boolean v3, p0, Landroid/net/wifi/usd/Config;->mEnableRanging:Z

    iget-boolean v4, v1, Landroid/net/wifi/usd/Config;->mEnableRanging:Z

    if-ne v3, v4, :cond_a0

    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mServiceName:[B

    iget-object v4, v1, Landroid/net/wifi/usd/Config;->mServiceName:[B

    .line 444
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_a0

    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mTxMatchFilterTlv:[B

    iget-object v4, v1, Landroid/net/wifi/usd/Config;->mTxMatchFilterTlv:[B

    .line 445
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_a0

    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mRxMatchFilterTlv:[B

    iget-object v4, v1, Landroid/net/wifi/usd/Config;->mRxMatchFilterTlv:[B

    .line 446
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_a0

    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mServiceSpecificInfo:[B

    iget-object v4, v1, Landroid/net/wifi/usd/Config;->mServiceSpecificInfo:[B

    .line 447
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_a0

    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mOperatingFrequencies:[I

    iget-object v4, v1, Landroid/net/wifi/usd/Config;->mOperatingFrequencies:[I

    .line 448
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v3

    if-eqz v3, :cond_a0

    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mSelfDevIk:[B

    iget-object v4, v1, Landroid/net/wifi/usd/Config;->mSelfDevIk:[B

    .line 449
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_5b

    goto :goto_a0

    .line 454
    :cond_5b
    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    if-nez v3, :cond_64

    iget-object v3, v1, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    if-nez v3, :cond_64

    .line 455
    return v0

    .line 457
    :cond_64
    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    if-eqz v3, :cond_9f

    iget-object v3, v1, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    if-eqz v3, :cond_9f

    iget-object v3, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    .line 458
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, v1, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eq v3, v4, :cond_7b

    goto :goto_9f

    .line 461
    :cond_7b
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_7c
    iget-object v4, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9e

    .line 462
    iget-object v4, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    iget-object v5, v1, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_9b

    .line 463
    return v2

    .line 461
    :cond_9b
    add-int/lit8 v3, v3, 0x1

    goto :goto_7c

    .line 467
    .end local v3    # "i":I
    :cond_9e
    return v0

    .line 459
    :cond_9f
    :goto_9f
    return v2

    .line 450
    :cond_a0
    :goto_a0
    return v2

    .line 438
    .end local v1    # "config":Landroid/net/wifi/usd/Config;
    :cond_a1
    return v2
.end method

.method public whitelist getOperatingFrequenciesMhz()[I
    .registers 2

    .line 326
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mOperatingFrequencies:[I

    return-object v0
.end method

.method public blacklist getPeerDeviceIdentityKeys()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 381
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 384
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_11

    :cond_f
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    :goto_11
    return-object v0

    .line 382
    :cond_12
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method blacklist getPeerDeviceIdentityKeysInternal()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 393
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getRxMatchFilter()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 281
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;

    const/4 v1, 0x1

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mRxMatchFilterTlv:[B

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;-><init>(II[B)V

    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->toList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getRxMatchFilterTlv()[B
    .registers 2

    .line 290
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mRxMatchFilterTlv:[B

    return-object v0
.end method

.method public blacklist getSelfDeviceIdentityKey()[B
    .registers 2

    .line 362
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 365
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mSelfDevIk:[B

    return-object v0

    .line 363
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist getServiceName()[B
    .registers 2

    .line 229
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mServiceName:[B

    return-object v0
.end method

.method public whitelist getServiceProtoType()I
    .registers 2

    .line 250
    iget v0, p0, Landroid/net/wifi/usd/Config;->mServiceProtoType:I

    return v0
.end method

.method public whitelist getServiceSpecificInfo()[B
    .registers 2

    .line 300
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mServiceSpecificInfo:[B

    return-object v0
.end method

.method public whitelist getTtlSeconds()I
    .registers 2

    .line 240
    iget v0, p0, Landroid/net/wifi/usd/Config;->mTtlSeconds:I

    return v0
.end method

.method public whitelist getTxMatchFilter()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 261
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;

    const/4 v1, 0x1

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mTxMatchFilterTlv:[B

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;-><init>(II[B)V

    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvIterable;->toList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getTxMatchFilterTlv()[B
    .registers 2

    .line 270
    iget-object v0, p0, Landroid/net/wifi/usd/Config;->mTxMatchFilterTlv:[B

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 472
    iget v0, p0, Landroid/net/wifi/usd/Config;->mTtlSeconds:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/Config;->mServiceProtoType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v2, p0, Landroid/net/wifi/usd/Config;->mEnableRanging:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    .line 473
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mServiceName:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 474
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mTxMatchFilterTlv:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 475
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mRxMatchFilterTlv:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 476
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mServiceSpecificInfo:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 477
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mOperatingFrequencies:[I

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([I)I

    move-result v2

    add-int/2addr v1, v2

    .line 478
    .end local v0    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroid/net/wifi/usd/Config;->mSelfDevIk:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v0, v2

    .line 481
    .end local v1    # "result":I
    .restart local v0    # "result":I
    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    if-eqz v1, :cond_6f

    .line 482
    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 483
    .local v2, "peerIk":[B
    mul-int/lit8 v3, v0, 0x1f

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    add-int v0, v3, v4

    .line 484
    .end local v2    # "peerIk":[B
    goto :goto_5a

    .line 487
    :cond_6f
    return v0
.end method

.method public blacklist isProximityRangingEnabled()Z
    .registers 2

    .line 336
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 339
    iget-boolean v0, p0, Landroid/net/wifi/usd/Config;->mEnableRanging:Z

    return v0

    .line 337
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Config{mServiceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mServiceName:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTtlSeconds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/Config;->mTtlSeconds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mServiceProtoType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/usd/Config;->mServiceProtoType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTxMatchFilterTlv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mTxMatchFilterTlv:[B

    .line 426
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRxMatchFilterTlv="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mRxMatchFilterTlv:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mServiceSpecificInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mServiceSpecificInfo:[B

    .line 427
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mOperatingFrequencies="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mOperatingFrequencies:[I

    .line 429
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mEnableRanging="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/usd/Config;->mEnableRanging:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSelfDevIk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mSelfDevIk:[B

    .line 431
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPeerDevIks="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/usd/Config;->mPeerDevIks:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 424
    return-object v0
.end method
