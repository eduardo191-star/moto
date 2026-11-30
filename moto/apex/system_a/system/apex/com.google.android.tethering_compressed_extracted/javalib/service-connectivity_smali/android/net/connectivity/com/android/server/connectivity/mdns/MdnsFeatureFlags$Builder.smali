.class public final Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
.super Ljava/lang/Object;
.source "MdnsFeatureFlags.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mAvoidAdvertisingEmptyTxtRecords:Z

.field private mCachedServicesRetentionTime:J

.field private mExemptFlags:J

.field private mIncludeInetAddressRecordsInProbing:Z

.field private mIsAccurateDelayCallbackEnabled:Z

.field private mIsAggressiveQueryModeEnabled:Z

.field private mIsCacheFlushPerAddressTypeEnabled:Z

.field private mIsCachedServicesRemovalEnabled:Z

.field private mIsExpiredServicesRemovalEnabled:Z

.field private mIsIgnoreTemporaryIPv6AddressesEnabled:Z

.field private mIsKnownAnswerSuppressionEnabled:Z

.field private mIsLabelCountLimitEnabled:Z

.field private mIsMdnsOffloadFeatureEnabled:Z

.field private mIsMdnsScanOffloadEnabled:Z

.field private mIsOptimizedExpiredServiceRemovalEnabled:Z

.field private mIsQueryWithKnownAnswerEnabled:Z

.field private mIsSelectiveMdnsResponseOffloadEnabled:Z

.field private mIsShortHostnamesEnabled:Z

.field private mIsSocketClientNetworkGuessingEnabled:Z

.field private mIsUnicastReplyEnabled:Z

.field private mMdnsSocketThreadStatsTag:I

.field private mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

.field private mSetFlags:J

.field private mUseNetworkCallbackForLocalNetworks:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 424
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsMdnsOffloadFeatureEnabled:Z

    .line 425
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIncludeInetAddressRecordsInProbing:Z

    const/4 v1, 0x1

    .line 426
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsExpiredServicesRemovalEnabled:Z

    .line 427
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsLabelCountLimitEnabled:Z

    .line 428
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsKnownAnswerSuppressionEnabled:Z

    .line 429
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsUnicastReplyEnabled:Z

    .line 430
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsAggressiveQueryModeEnabled:Z

    .line 431
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsQueryWithKnownAnswerEnabled:Z

    .line 432
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mAvoidAdvertisingEmptyTxtRecords:Z

    .line 433
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsCachedServicesRemovalEnabled:Z

    const-wide/16 v2, 0x2710

    .line 434
    iput-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mCachedServicesRetentionTime:J

    .line 435
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsAccurateDelayCallbackEnabled:Z

    .line 436
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsShortHostnamesEnabled:Z

    .line 437
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsSocketClientNetworkGuessingEnabled:Z

    .line 438
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsCacheFlushPerAddressTypeEnabled:Z

    .line 439
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsOptimizedExpiredServiceRemovalEnabled:Z

    .line 440
    iput-boolean v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsIgnoreTemporaryIPv6AddressesEnabled:Z

    .line 441
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsSelectiveMdnsResponseOffloadEnabled:Z

    .line 442
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mUseNetworkCallbackForLocalNetworks:Z

    .line 443
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsMdnsScanOffloadEnabled:Z

    const/4 v0, -0x1

    .line 444
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mMdnsSocketThreadStatsTag:I

    const/4 v0, 0x0

    .line 445
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

    const-wide/32 v0, 0x82000

    .line 448
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mExemptFlags:J

    return-void
.end method


# virtual methods
.method public build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;
    .registers 29

    move-object/from16 v0, p0

    .line 749
    iget-wide v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mExemptFlags:J

    not-long v1, v1

    const-wide/32 v3, 0x1fffff

    and-long/2addr v1, v3

    .line 750
    iget-wide v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    not-long v3, v3

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-nez v3, :cond_5f

    .line 755
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v5, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsMdnsOffloadFeatureEnabled:Z

    iget-boolean v6, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIncludeInetAddressRecordsInProbing:Z

    iget-boolean v7, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsExpiredServicesRemovalEnabled:Z

    iget-boolean v8, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsLabelCountLimitEnabled:Z

    iget-boolean v9, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsKnownAnswerSuppressionEnabled:Z

    iget-boolean v10, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsUnicastReplyEnabled:Z

    iget-boolean v11, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsAggressiveQueryModeEnabled:Z

    iget-boolean v12, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsQueryWithKnownAnswerEnabled:Z

    iget-boolean v13, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mAvoidAdvertisingEmptyTxtRecords:Z

    iget-boolean v14, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsCachedServicesRemovalEnabled:Z

    iget-wide v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mCachedServicesRetentionTime:J

    iget-boolean v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsAccurateDelayCallbackEnabled:Z

    iget-boolean v15, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsShortHostnamesEnabled:Z

    move-wide/from16 v16, v1

    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsSocketClientNetworkGuessingEnabled:Z

    iget-boolean v2, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsCacheFlushPerAddressTypeEnabled:Z

    move/from16 v19, v1

    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsOptimizedExpiredServiceRemovalEnabled:Z

    move/from16 v21, v1

    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsIgnoreTemporaryIPv6AddressesEnabled:Z

    move/from16 v22, v1

    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsSelectiveMdnsResponseOffloadEnabled:Z

    move/from16 v23, v1

    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mUseNetworkCallbackForLocalNetworks:Z

    move/from16 v24, v1

    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsMdnsScanOffloadEnabled:Z

    move/from16 v25, v1

    iget v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mMdnsSocketThreadStatsTag:I

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

    move-object/from16 v27, v0

    move/from16 v26, v1

    move/from16 v20, v2

    move/from16 v18, v15

    move-wide/from16 v15, v16

    move/from16 v17, v3

    invoke-direct/range {v4 .. v27}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;-><init>(ZZZZZZZZZZJZZZZZZZZZILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;)V

    return-object v4

    .line 752
    :cond_5f
    const-string v0, "Not all flags are set. Missing flags: "

    .line 753
    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public setAllFlagsForTesting()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 5

    .line 456
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/32 v2, 0x1fffff

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setAvoidAdvertisingEmptyTxtRecords(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 598
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mAvoidAdvertisingEmptyTxtRecords:Z

    .line 599
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x100

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setCachedServicesRetentionTime(J)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 5

    .line 620
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mCachedServicesRetentionTime:J

    .line 621
    iget-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v0, 0x400

    or-long/2addr p1, v0

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIncludeInetAddressRecordsInProbing(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 510
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIncludeInetAddressRecordsInProbing:Z

    .line 511
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsAccurateDelayCallbackEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 631
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsAccurateDelayCallbackEnabled:Z

    .line 632
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x800

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsAggressiveQueryModeEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 576
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsAggressiveQueryModeEnabled:Z

    .line 577
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x40

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsCacheFlushPerAddressTypeEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 664
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsCacheFlushPerAddressTypeEnabled:Z

    .line 665
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x4000

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsCachedServicesRemovalEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 609
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsCachedServicesRemovalEnabled:Z

    .line 610
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x200

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsExpiredServicesRemovalEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 521
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsExpiredServicesRemovalEnabled:Z

    .line 522
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsIgnoreTemporaryIPv6AddressesEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 487
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsIgnoreTemporaryIPv6AddressesEnabled:Z

    .line 488
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/32 v2, 0x10000

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsKnownAnswerSuppressionEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 543
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsKnownAnswerSuppressionEnabled:Z

    .line 544
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsLabelCountLimitEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 532
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsLabelCountLimitEnabled:Z

    .line 533
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsMdnsOffloadFeatureEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 498
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsMdnsOffloadFeatureEnabled:Z

    .line 499
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsMdnsScanOffloadEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 718
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsMdnsScanOffloadEnabled:Z

    .line 719
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/32 v2, 0x100000

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsOptimizedExpiredServiceRemovalEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 676
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsOptimizedExpiredServiceRemovalEnabled:Z

    .line 677
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/32 v2, 0x8000

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsQueryWithKnownAnswerEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 587
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsQueryWithKnownAnswerEnabled:Z

    .line 588
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x80

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsSelectiveMdnsResponseOffloadEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 697
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsSelectiveMdnsResponseOffloadEnabled:Z

    .line 698
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/32 v2, 0x20000

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsShortHostnamesEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 642
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsShortHostnamesEnabled:Z

    .line 643
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x1000

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setIsUnicastReplyEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 554
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mIsUnicastReplyEnabled:Z

    .line 555
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method

.method public setOverrideProvider(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 2

    .line 566
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mOverrideProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;

    return-object p0
.end method

.method public setUseNetworkCallbackForLocalNetworksEnabled(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;
    .registers 6

    .line 707
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mUseNetworkCallbackForLocalNetworks:Z

    .line 708
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    const-wide/32 v2, 0x40000

    or-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$Builder;->mSetFlags:J

    return-object p0
.end method
