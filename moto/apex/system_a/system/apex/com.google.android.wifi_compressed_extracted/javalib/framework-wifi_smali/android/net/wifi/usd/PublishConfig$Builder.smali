.class public final Landroid/net/wifi/usd/PublishConfig$Builder;
.super Ljava/lang/Object;
.source "PublishConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/usd/PublishConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAnnouncementPeriodMillis:I

.field private blacklist mEnableEvents:Z

.field private blacklist mEnableRanging:Z

.field private blacklist mOperatingFrequencies:[I

.field private blacklist mPeerDevIks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field private blacklist mPublishType:I

.field private blacklist mRxMatchFilterTlv:[B

.field private blacklist mSelfDevIk:[B

.field private final blacklist mServiceName:[B

.field private blacklist mServiceProtoType:I

.field private blacklist mServiceSpecificInfo:[B

.field private blacklist mSolicitedTransmissionType:I

.field private blacklist mTtlSeconds:I

.field private blacklist mTxMatchFilterTlv:[B


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAnnouncementPeriodMillis(Landroid/net/wifi/usd/PublishConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mAnnouncementPeriodMillis:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEnableEvents(Landroid/net/wifi/usd/PublishConfig$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mEnableEvents:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEnableRanging(Landroid/net/wifi/usd/PublishConfig$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mEnableRanging:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmOperatingFrequencies(Landroid/net/wifi/usd/PublishConfig$Builder;)[I
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mOperatingFrequencies:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPeerDevIks(Landroid/net/wifi/usd/PublishConfig$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mPeerDevIks:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPublishType(Landroid/net/wifi/usd/PublishConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mPublishType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRxMatchFilterTlv(Landroid/net/wifi/usd/PublishConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mRxMatchFilterTlv:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSelfDevIk(Landroid/net/wifi/usd/PublishConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mSelfDevIk:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceName(Landroid/net/wifi/usd/PublishConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceName:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceProtoType(Landroid/net/wifi/usd/PublishConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceProtoType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceSpecificInfo(Landroid/net/wifi/usd/PublishConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceSpecificInfo:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSolicitedTransmissionType(Landroid/net/wifi/usd/PublishConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mSolicitedTransmissionType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTtlSeconds(Landroid/net/wifi/usd/PublishConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mTtlSeconds:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTxMatchFilterTlv(Landroid/net/wifi/usd/PublishConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mTxMatchFilterTlv:[B

    return-object p0
.end method

.method public constructor whitelist <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "serviceName"    # Ljava/lang/String;

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mSolicitedTransmissionType:I

    .line 186
    const/16 v1, 0x64

    iput v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mAnnouncementPeriodMillis:I

    .line 187
    iput-boolean v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mEnableEvents:Z

    .line 189
    const/16 v1, 0xbb8

    iput v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mTtlSeconds:I

    .line 190
    iput v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceProtoType:I

    .line 192
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mTxMatchFilterTlv:[B

    .line 193
    iput-object v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mRxMatchFilterTlv:[B

    .line 194
    iput-object v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceSpecificInfo:[B

    .line 195
    iput-object v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mOperatingFrequencies:[I

    .line 196
    iput-boolean v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mEnableRanging:Z

    .line 197
    iput v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mPublishType:I

    .line 199
    iput-object v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mSelfDevIk:[B

    .line 200
    iput-object v1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mPeerDevIks:Ljava/util/List;

    .line 214
    const-string v0, "serviceName must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 215
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceName:[B

    .line 216
    iget-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceName:[B

    invoke-static {v0}, Landroid/net/wifi/aware/WifiAwareUtils;->validateServiceName([B)V

    .line 217
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/usd/PublishConfig;
    .registers 3

    .line 537
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 538
    iget-boolean v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mEnableRanging:Z

    if-eqz v0, :cond_18

    iget v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mPublishType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    goto :goto_18

    .line 539
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Proximity ranging is only supported for solicited publish sessions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 543
    :cond_18
    :goto_18
    new-instance v0, Landroid/net/wifi/usd/PublishConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/wifi/usd/PublishConfig;-><init>(Landroid/net/wifi/usd/PublishConfig$Builder;Landroid/net/wifi/usd/PublishConfig-IA;)V

    return-object v0
.end method

.method public whitelist setAnnouncementPeriodMillis(I)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 4
    .param p1, "announcementPeriodMillis"    # I

    .line 338
    if-ltz p1, :cond_5

    .line 342
    iput p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mAnnouncementPeriodMillis:I

    .line 343
    return-object p0

    .line 339
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid announcementPeriodMillis - must be non-negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setEventsEnabled(Z)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 2
    .param p1, "enableEvents"    # Z

    .line 357
    iput-boolean p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mEnableEvents:Z

    .line 358
    return-object p0
.end method

.method public whitelist setOperatingFrequenciesMhz([I)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 4
    .param p1, "operatingFrequencies"    # [I

    .line 404
    const-string v0, "operatingFrequencies must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 405
    array-length v0, p1

    const/16 v1, 0x20

    if-gt v0, v1, :cond_19

    .line 406
    invoke-static {p1}, Landroid/net/wifi/WifiNetworkSpecifier;->validateChannelFrequencyInMhz([I)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 409
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mOperatingFrequencies:[I

    .line 410
    return-object p0

    .line 407
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid operatingFrequencies"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setPeerDeviceIdentityKeys(Ljava/util/List;)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)",
            "Landroid/net/wifi/usd/PublishConfig$Builder;"
        }
    .end annotation

    .line 485
    .local p1, "peerDevIks":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 488
    const-string v0, "Peer device identity key list must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 491
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 492
    .local v1, "key":[B
    if-eqz v1, :cond_23

    array-length v2, v1

    const/16 v3, 0x10

    if-ne v2, v3, :cond_23

    .line 496
    .end local v1    # "key":[B
    goto :goto_f

    .line 493
    .restart local v1    # "key":[B
    :cond_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "All peer device identity keys must be 16 bytes long."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 497
    .end local v1    # "key":[B
    :cond_2b
    iput-object p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mPeerDevIks:Ljava/util/List;

    .line 498
    return-object p0

    .line 486
    :cond_2e
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist setProximityRangingEnabled(Z)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 3
    .param p1, "enable"    # Z

    .line 441
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 444
    iput-boolean p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mEnableRanging:Z

    .line 445
    return-object p0

    .line 442
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist setPublishType(I)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 5
    .param p1, "publishType"    # I

    .line 518
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 521
    if-ltz p1, :cond_e

    const/4 v0, 0x2

    if-gt p1, v0, :cond_e

    .line 525
    iput p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mPublishType:I

    .line 526
    return-object p0

    .line 523
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid publishType - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 519
    :cond_27
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setRxMatchFilter(Ljava/util/List;)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)",
            "Landroid/net/wifi/usd/PublishConfig$Builder;"
        }
    .end annotation

    .line 295
    .local p1, "rxMatchFilter":Ljava/util/List;, "Ljava/util/List<[B>;"
    const-string v0, "rxMatchFilter must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 296
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocateAndPut(Ljava/util/List;)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    move-result-object v0

    .line 297
    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mRxMatchFilterTlv:[B

    .line 298
    iget-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mRxMatchFilterTlv:[B

    invoke-static {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils;->isValid([BII)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 303
    return-object p0

    .line 299
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid rxMatchFilter configuration - LV fields do not match up to length"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setSelfDeviceIdentityKey([B)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 4
    .param p1, "selfDevIk"    # [B

    .line 460
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 463
    const-string v0, "Self Device Identity Key must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 464
    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_13

    .line 468
    iput-object p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mSelfDevIk:[B

    .line 469
    return-object p0

    .line 465
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Self Device Identity Key must be 16 bytes long."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 461
    :cond_1b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setServiceProtoType(I)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 5
    .param p1, "serviceProtoType"    # I

    .line 246
    if-ltz p1, :cond_8

    const/4 v0, 0x1

    if-gt p1, v0, :cond_8

    .line 251
    iput p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceProtoType:I

    .line 252
    return-object p0

    .line 248
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid serviceProtoType - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setServiceSpecificInfo([B)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 3
    .param p1, "serviceSpecificInfo"    # [B

    .line 376
    const-string v0, "serviceSpecificInfo must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 377
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mServiceSpecificInfo:[B

    .line 378
    return-object p0
.end method

.method public whitelist setSolicitedTransmissionType(I)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 5
    .param p1, "solicitedTransmissionType"    # I

    .line 318
    if-ltz p1, :cond_8

    const/4 v0, 0x1

    if-gt p1, v0, :cond_8

    .line 323
    iput p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mSolicitedTransmissionType:I

    .line 324
    return-object p0

    .line 320
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid solicitedTransmissionType - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setTtlSeconds(I)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 4
    .param p1, "ttlSeconds"    # I

    .line 229
    if-ltz p1, :cond_5

    .line 232
    iput p1, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mTtlSeconds:I

    .line 233
    return-object p0

    .line 230
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid ttlSec - must be non-negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setTxMatchFilter(Ljava/util/List;)Landroid/net/wifi/usd/PublishConfig$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)",
            "Landroid/net/wifi/usd/PublishConfig$Builder;"
        }
    .end annotation

    .line 268
    .local p1, "txMatchFilter":Ljava/util/List;, "Ljava/util/List<[B>;"
    const-string v0, "txMatchFilter must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 269
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocateAndPut(Ljava/util/List;)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    move-result-object v0

    .line 270
    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mTxMatchFilterTlv:[B

    .line 271
    iget-object v0, p0, Landroid/net/wifi/usd/PublishConfig$Builder;->mTxMatchFilterTlv:[B

    invoke-static {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils;->isValid([BII)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 276
    return-object p0

    .line 272
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid txMatchFilter configuration - LV fields do not match up to length"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
