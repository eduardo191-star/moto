.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;
.super Ljava/lang/Object;
.source "MdnsFeatureFlags.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    }
.end annotation


# instance fields
.field public final mAvoidAdvertisingEmptyTxtRecords:Z

.field public final mCachedServicesRetentionTime:J

.field public final mIncludeInetAddressRecordsInProbing:Z

.field public final mIsAccurateDelayCallbackEnabled:Z

.field public final mIsAggressiveQueryModeEnabled:Z

.field public final mIsCacheFlushPerAddressTypeEnabled:Z

.field public final mIsCachedServicesRemovalEnabled:Z

.field public final mIsExpiredServicesRemovalEnabled:Z

.field public final mIsIgnoreTemporaryIPv6AddressesEnabled:Z

.field public final mIsKnownAnswerSuppressionEnabled:Z

.field public final mIsLabelCountLimitEnabled:Z

.field public final mIsMdnsOffloadFeatureEnabled:Z

.field public final mIsMdnsScanOffloadEnabled:Z

.field public final mIsOptimizedExpiredServiceRemovalEnabled:Z

.field public final mIsQueryWithKnownAnswerEnabled:Z

.field public final mIsSelectiveMdnsResponseOffloadEnabled:Z

.field public final mIsShortHostnamesEnabled:Z

.field public final mIsSocketClientNetworkGuessingEnabled:Z

.field public final mIsUnicastReplyEnabled:Z

.field public final mMdnsSocketThreadStatsTag:I

.field private final mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

.field public final mUseNetworkCallbackForLocalNetworks:Z


# direct methods
.method public constructor <init>(ZZZZZZZZZZJZZZZZZZZZILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;)V
    .registers 24

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 341
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsMdnsOffloadFeatureEnabled:Z

    .line 342
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIncludeInetAddressRecordsInProbing:Z

    .line 343
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsExpiredServicesRemovalEnabled:Z

    .line 344
    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsLabelCountLimitEnabled:Z

    .line 345
    iput-boolean p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsKnownAnswerSuppressionEnabled:Z

    .line 346
    iput-boolean p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsUnicastReplyEnabled:Z

    .line 347
    iput-boolean p7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsAggressiveQueryModeEnabled:Z

    .line 348
    iput-boolean p8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsQueryWithKnownAnswerEnabled:Z

    .line 349
    iput-boolean p9, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mAvoidAdvertisingEmptyTxtRecords:Z

    .line 350
    iput-boolean p10, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsCachedServicesRemovalEnabled:Z

    .line 351
    iput-wide p11, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mCachedServicesRetentionTime:J

    .line 352
    iput-boolean p13, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsAccurateDelayCallbackEnabled:Z

    .line 353
    iput-boolean p14, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsShortHostnamesEnabled:Z

    .line 354
    iput-boolean p15, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsSocketClientNetworkGuessingEnabled:Z

    move/from16 p1, p16

    .line 355
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsCacheFlushPerAddressTypeEnabled:Z

    move/from16 p1, p17

    .line 356
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsOptimizedExpiredServiceRemovalEnabled:Z

    move/from16 p1, p22

    .line 357
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mMdnsSocketThreadStatsTag:I

    move/from16 p1, p18

    .line 358
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsIgnoreTemporaryIPv6AddressesEnabled:Z

    move/from16 p1, p19

    .line 359
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsSelectiveMdnsResponseOffloadEnabled:Z

    move/from16 p1, p20

    .line 360
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mUseNetworkCallbackForLocalNetworks:Z

    move/from16 p1, p21

    .line 361
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsMdnsScanOffloadEnabled:Z

    move-object/from16 p1, p23

    .line 362
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

    return-void
.end method

.method private getIntValueForTest(Ljava/lang/String;I)I
    .registers 3

    .line 233
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

    if-nez p0, :cond_5

    return p2

    .line 236
    :cond_5
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;->getIntValueForTest(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private isForceEnabledForTest(Ljava/lang/String;)Z
    .registers 2

    .line 223
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

    if-eqz p0, :cond_c

    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static newBuilder()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 1

    .line 368
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public avoidAdvertisingEmptyTxtRecords()Z
    .registers 2

    .line 274
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mAvoidAdvertisingEmptyTxtRecords:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_avoid_advertising_empty_txt_records"

    .line 275
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public getCachedServicesRetentionTime()J
    .registers 3

    .line 291
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mCachedServicesRetentionTime:J

    long-to-int v0, v0

    const-string v1, "nsd_cached_services_retention_time"

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->getIntValueForTest(Ljava/lang/String;I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public isAccurateDelayCallbackEnabled()Z
    .registers 2

    .line 303
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsAccurateDelayCallbackEnabled:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_accurate_delay_callback"

    .line 304
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isAggressiveQueryModeEnabled()Z
    .registers 2

    .line 250
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsAggressiveQueryModeEnabled:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_aggressive_query_mode"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isCachedServicesRemovalEnabled()Z
    .registers 2

    .line 282
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsCachedServicesRemovalEnabled:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_cached_services_removal"

    .line 283
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isKnownAnswerSuppressionEnabled()Z
    .registers 2

    .line 257
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsKnownAnswerSuppressionEnabled:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_known_answer_suppression"

    .line 258
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isQueryWithKnownAnswerEnabled()Z
    .registers 2

    .line 265
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsQueryWithKnownAnswerEnabled:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_query_with_known_answer"

    .line 266
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isShortHostnamesEnabled()Z
    .registers 2

    .line 296
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsShortHostnamesEnabled:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_use_short_hostnames"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method public isUnicastReplyEnabled()Z
    .registers 2

    .line 243
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsUnicastReplyEnabled:Z

    if-nez v0, :cond_f

    const-string v0, "nsd_unicast_reply_enabled"

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isForceEnabledForTest(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method
