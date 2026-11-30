.class public final Landroid/net/wifi/usd/SubscribeConfig$Builder;
.super Ljava/lang/Object;
.source "SubscribeConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/usd/SubscribeConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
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

.field private blacklist mQueryPeriodMillis:I

.field private blacklist mRecommendedFrequencies:[I

.field private blacklist mRxMatchFilterTlv:[B

.field private blacklist mSelfDevIk:[B

.field private final blacklist mServiceName:[B

.field private blacklist mServiceProtoType:I

.field private blacklist mServiceSpecificInfo:[B

.field private blacklist mSubscribeType:I

.field private blacklist mTtlSeconds:I

.field private blacklist mTxMatchFilterTlv:[B


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmEnableRanging(Landroid/net/wifi/usd/SubscribeConfig$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mEnableRanging:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmOperatingFrequencies(Landroid/net/wifi/usd/SubscribeConfig$Builder;)[I
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mOperatingFrequencies:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPeerDevIks(Landroid/net/wifi/usd/SubscribeConfig$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mPeerDevIks:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmQueryPeriodMillis(Landroid/net/wifi/usd/SubscribeConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mQueryPeriodMillis:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRecommendedFrequencies(Landroid/net/wifi/usd/SubscribeConfig$Builder;)[I
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mRecommendedFrequencies:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRxMatchFilterTlv(Landroid/net/wifi/usd/SubscribeConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mRxMatchFilterTlv:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSelfDevIk(Landroid/net/wifi/usd/SubscribeConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mSelfDevIk:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceName(Landroid/net/wifi/usd/SubscribeConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceName:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceProtoType(Landroid/net/wifi/usd/SubscribeConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceProtoType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceSpecificInfo(Landroid/net/wifi/usd/SubscribeConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceSpecificInfo:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSubscribeType(Landroid/net/wifi/usd/SubscribeConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mSubscribeType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTtlSeconds(Landroid/net/wifi/usd/SubscribeConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mTtlSeconds:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTxMatchFilterTlv(Landroid/net/wifi/usd/SubscribeConfig$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mTxMatchFilterTlv:[B

    return-object p0
.end method

.method public constructor whitelist <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "serviceName"    # Ljava/lang/String;

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mSubscribeType:I

    .line 174
    const/16 v0, 0x64

    iput v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mQueryPeriodMillis:I

    .line 175
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mRecommendedFrequencies:[I

    .line 177
    const/16 v1, 0xbb8

    iput v1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mTtlSeconds:I

    .line 178
    const/4 v1, 0x0

    iput v1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceProtoType:I

    .line 179
    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mTxMatchFilterTlv:[B

    .line 180
    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mRxMatchFilterTlv:[B

    .line 181
    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceSpecificInfo:[B

    .line 182
    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mOperatingFrequencies:[I

    .line 183
    iput-boolean v1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mEnableRanging:Z

    .line 184
    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mSelfDevIk:[B

    .line 185
    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mPeerDevIks:Ljava/util/List;

    .line 199
    const-string v0, "serviceName must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 200
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceName:[B

    .line 201
    iget-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceName:[B

    invoke-static {v0}, Landroid/net/wifi/aware/WifiAwareUtils;->validateServiceName([B)V

    .line 202
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/usd/SubscribeConfig;
    .registers 3

    .line 500
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 501
    iget-boolean v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mEnableRanging:Z

    if-eqz v0, :cond_18

    iget v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mSubscribeType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    goto :goto_18

    .line 502
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Proximity ranging is only supported for active subscribe sessions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 506
    :cond_18
    :goto_18
    new-instance v0, Landroid/net/wifi/usd/SubscribeConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/wifi/usd/SubscribeConfig;-><init>(Landroid/net/wifi/usd/SubscribeConfig$Builder;Landroid/net/wifi/usd/SubscribeConfig-IA;)V

    return-object v0
.end method

.method public whitelist setOperatingFrequenciesMhz([I)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 4
    .param p1, "operatingFrequencies"    # [I

    .line 402
    const-string v0, "operatingFrequencies must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 403
    array-length v0, p1

    const/16 v1, 0x20

    if-gt v0, v1, :cond_19

    .line 404
    invoke-static {p1}, Landroid/net/wifi/WifiNetworkSpecifier;->validateChannelFrequencyInMhz([I)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 407
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mOperatingFrequencies:[I

    .line 408
    return-object p0

    .line 405
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid operatingFrequencies"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setPeerDeviceIdentityKeys(Ljava/util/List;)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)",
            "Landroid/net/wifi/usd/SubscribeConfig$Builder;"
        }
    .end annotation

    .line 476
    .local p1, "peerDevIks":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 479
    const-string v0, "Peer device identity key list must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 482
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 483
    .local v1, "key":[B
    if-eqz v1, :cond_23

    array-length v2, v1

    const/16 v3, 0x10

    if-ne v2, v3, :cond_23

    .line 487
    .end local v1    # "key":[B
    goto :goto_f

    .line 484
    .restart local v1    # "key":[B
    :cond_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "All peer device identity keys must be 16 bytes long."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 488
    .end local v1    # "key":[B
    :cond_2b
    iput-object p1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mPeerDevIks:Ljava/util/List;

    .line 489
    return-object p0

    .line 477
    :cond_2e
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist setProximityRangingEnabled(Z)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 3
    .param p1, "enable"    # Z

    .line 432
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 435
    iput-boolean p1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mEnableRanging:Z

    .line 436
    return-object p0

    .line 433
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setQueryPeriodMillis(I)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 4
    .param p1, "queryPeriodMillis"    # I

    .line 315
    if-ltz p1, :cond_5

    .line 319
    iput p1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mQueryPeriodMillis:I

    .line 320
    return-object p0

    .line 316
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid queryPeriodMillis - must be non-negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setRecommendedOperatingFrequenciesMhz([I)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 4
    .param p1, "recommendedFrequencies"    # [I

    .line 348
    const-string v0, "recommendedFrequencies must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 350
    array-length v0, p1

    const/16 v1, 0x20

    if-gt v0, v1, :cond_19

    .line 351
    invoke-static {p1}, Landroid/net/wifi/WifiNetworkSpecifier;->validateChannelFrequencyInMhz([I)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 355
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mRecommendedFrequencies:[I

    .line 356
    return-object p0

    .line 353
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid recommendedFrequencies"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setRxMatchFilter(Ljava/util/List;)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)",
            "Landroid/net/wifi/usd/SubscribeConfig$Builder;"
        }
    .end annotation

    .line 280
    .local p1, "rxMatchFilter":Ljava/util/List;, "Ljava/util/List<[B>;"
    const-string v0, "rxMatchFilter must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 281
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocateAndPut(Ljava/util/List;)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    move-result-object v0

    .line 282
    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mRxMatchFilterTlv:[B

    .line 283
    iget-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mRxMatchFilterTlv:[B

    invoke-static {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils;->isValid([BII)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 288
    return-object p0

    .line 284
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid rxMatchFilter configuration - LV fields do not match up to length"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setSelfDeviceIdentityKey([B)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 4
    .param p1, "selfDevIk"    # [B

    .line 451
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 454
    const-string v0, "Self Device Identity Key must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 455
    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_13

    .line 459
    iput-object p1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mSelfDevIk:[B

    .line 460
    return-object p0

    .line 456
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Self Device Identity Key must be 16 bytes long."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 452
    :cond_1b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setServiceProtoType(I)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 5
    .param p1, "serviceProtoType"    # I

    .line 231
    if-ltz p1, :cond_8

    const/4 v0, 0x1

    if-gt p1, v0, :cond_8

    .line 236
    iput p1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceProtoType:I

    .line 237
    return-object p0

    .line 233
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

.method public whitelist setServiceSpecificInfo([B)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 3
    .param p1, "serviceSpecificInfo"    # [B

    .line 374
    const-string v0, "serviceSpecificInfo must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 375
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mServiceSpecificInfo:[B

    .line 376
    return-object p0
.end method

.method public whitelist setSubscribeType(I)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 5
    .param p1, "subscribeType"    # I

    .line 299
    if-ltz p1, :cond_8

    const/4 v0, 0x1

    if-gt p1, v0, :cond_8

    .line 302
    iput p1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mSubscribeType:I

    .line 303
    return-object p0

    .line 300
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid subscribeType - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setTtlSeconds(I)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 4
    .param p1, "ttlSeconds"    # I

    .line 214
    if-ltz p1, :cond_5

    .line 217
    iput p1, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mTtlSeconds:I

    .line 218
    return-object p0

    .line 215
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid ttlSec - must be non-negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setTxMatchFilter(Ljava/util/List;)Landroid/net/wifi/usd/SubscribeConfig$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)",
            "Landroid/net/wifi/usd/SubscribeConfig$Builder;"
        }
    .end annotation

    .line 253
    .local p1, "txMatchFilter":Ljava/util/List;, "Ljava/util/List<[B>;"
    const-string v0, "txMatchFilter must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 254
    new-instance v0, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->allocateAndPut(Ljava/util/List;)Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;

    move-result-object v0

    .line 255
    invoke-virtual {v0}, Landroid/net/wifi/aware/TlvBufferUtils$TlvConstructor;->getArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mTxMatchFilterTlv:[B

    .line 256
    iget-object v0, p0, Landroid/net/wifi/usd/SubscribeConfig$Builder;->mTxMatchFilterTlv:[B

    invoke-static {v0, v1, v2}, Landroid/net/wifi/aware/TlvBufferUtils;->isValid([BII)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 261
    return-object p0

    .line 257
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid txMatchFilter configuration - LV fields do not match up to length"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
