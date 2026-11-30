.class public final Lcom/android/safetycenter/SafetyCenterDataFactory;
.super Ljava/lang/Object;
.source "SafetyCenterDataFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;,
        Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

.field private final mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

.field private final mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

.field private final mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterRefreshTracker;Lcom/android/safetycenter/PendingIntentFactory;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V
    .registers 7

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mContext:Landroid/content/Context;

    .line 109
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 110
    iput-object p3, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 111
    iput-object p4, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    .line 112
    iput-object p5, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

    .line 113
    iput-object p6, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    return-void
.end method

.method private addSafetyCenterEntry(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;Ljava/util/List;Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)I
    .registers 15

    move-object v0, p0

    move-object v1, p4

    move-object v2, p5

    move v3, p6

    move v4, p7

    move v5, p8

    .line 590
    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)Landroid/safetycenter/SafetyCenterEntry;

    move-result-object p0

    if-nez p0, :cond_11

    .line 593
    invoke-direct {v0, p2, v1, v3, v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetyCenterEntrySeverityLevelFromIssues(Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;Landroid/safetycenter/config/SafetySource;IZ)I

    move-result p0

    return p0

    .line 599
    :cond_11
    invoke-virtual {p0}, Landroid/safetycenter/SafetyCenterEntry;->getSeverityLevel()I

    move-result p2

    .line 598
    invoke-static {p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->entryToSafetyCenterStatusOverallSeverityLevel(I)I

    move-result p2

    .line 597
    invoke-static {p1, p2}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$maddEntryOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;I)V

    .line 600
    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 602
    invoke-virtual {p0}, Landroid/safetycenter/SafetyCenterEntry;->getSeverityLevel()I

    move-result p0

    return p0
.end method

.method private addSafetyCenterEntryGroup(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Ljava/util/List;Landroid/safetycenter/config/SafetySourcesGroup;Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)V
    .registers 23

    move-object/from16 v9, p2

    move-object/from16 v10, p5

    .line 398
    new-instance v2, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;

    const/4 v0, 0x0

    invoke-direct {v2, v0}, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;-><init>(Lcom/android/safetycenter/SafetyCenterDataFactory-IA;)V

    .line 402
    invoke-virtual/range {p3 .. p3}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v11

    .line 403
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/16 v0, 0xc1c

    const/4 v13, 0x0

    .line 404
    :goto_1a
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-ge v13, v1, :cond_70

    .line 405
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/safetycenter/config/SafetySource;

    const/4 v14, 0x0

    .line 407
    :goto_28
    sget-object v1, Lcom/android/safetycenter/UserProfileGroup$ProfileType;->ALL_PROFILE_TYPES:[I

    array-length v5, v1

    if-ge v14, v5, :cond_6b

    .line 409
    aget v7, v1, v14

    .line 410
    invoke-static {v4, v7}, Lcom/android/safetycenter/SafetySources;->supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z

    move-result v1

    if-nez v1, :cond_38

    :goto_35
    move-object/from16 v1, p0

    goto :goto_68

    .line 414
    :cond_38
    invoke-virtual {v10, v7}, Lcom/android/safetycenter/UserProfileGroup;->getProfilesOfType(I)[I

    move-result-object v15

    const/4 v1, 0x0

    .line 415
    :goto_3d
    array-length v5, v15

    if-ge v1, v5, :cond_66

    .line 416
    aget v6, v15, v1

    .line 418
    invoke-virtual {v10, v6, v7}, Lcom/android/safetycenter/UserProfileGroup;->containsRunningUserId(II)Z

    move-result v8

    const/4 v5, 0x2

    if-ne v7, v5, :cond_50

    if-nez v8, :cond_50

    move/from16 v16, v1

    move-object/from16 v1, p0

    goto :goto_62

    :cond_50
    move-object/from16 v5, p4

    move v12, v0

    move/from16 v16, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 425
    invoke-direct/range {v0 .. v8}, Lcom/android/safetycenter/SafetyCenterDataFactory;->addSafetyCenterEntry(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;Ljava/util/List;Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)I

    move-result v6

    move-object v1, v0

    .line 423
    invoke-static {v12, v6}, Lcom/android/safetycenter/SafetyCenterDataFactory;->mergeSafetyCenterEntrySeverityLevels(II)I

    move-result v0

    :goto_62
    add-int/lit8 v5, v16, 0x1

    move v1, v5

    goto :goto_3d

    :cond_66
    move v12, v0

    goto :goto_35

    :goto_68
    add-int/lit8 v14, v14, 0x1

    goto :goto_28

    :cond_6b
    move-object/from16 v1, p0

    add-int/lit8 v13, v13, 0x1

    goto :goto_1a

    :cond_70
    move-object/from16 v1, p0

    .line 438
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_79

    return-void

    .line 442
    :cond_79
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getShowSubpages()Z

    move-result v4

    if-nez v4, :cond_96

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_96

    .line 443
    new-instance v0, Landroid/safetycenter/SafetyCenterEntryOrGroup;

    const/4 v1, 0x0

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/safetycenter/SafetyCenterEntry;

    invoke-direct {v0, v1}, Landroid/safetycenter/SafetyCenterEntryOrGroup;-><init>(Landroid/safetycenter/SafetyCenterEntry;)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_96
    move-object/from16 v4, p3

    .line 448
    invoke-direct {v1, v4, v0, v3, v2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetyCenterEntryGroupSummary(Landroid/safetycenter/config/SafetySourcesGroup;ILjava/util/List;Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 453
    new-instance v5, Landroid/safetycenter/SafetyCenterEntryOrGroup;

    new-instance v6, Landroid/safetycenter/SafetyCenterEntryGroup$Builder;

    .line 456
    invoke-virtual {v4}, Landroid/safetycenter/config/SafetySourcesGroup;->getId()Ljava/lang/String;

    move-result-object v7

    iget-object v1, v1, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 458
    invoke-virtual {v4}, Landroid/safetycenter/config/SafetySourcesGroup;->getTitleResId()I

    move-result v8

    .line 457
    invoke-virtual {v1, v8}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v7, v1}, Landroid/safetycenter/SafetyCenterEntryGroup$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 459
    invoke-virtual {v6, v0}, Landroid/safetycenter/SafetyCenterEntryGroup$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterEntryGroup$Builder;

    move-result-object v0

    .line 460
    invoke-virtual {v0, v2}, Landroid/safetycenter/SafetyCenterEntryGroup$Builder;->setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterEntryGroup$Builder;

    move-result-object v0

    .line 461
    invoke-virtual {v0, v3}, Landroid/safetycenter/SafetyCenterEntryGroup$Builder;->setEntries(Ljava/util/List;)Landroid/safetycenter/SafetyCenterEntryGroup$Builder;

    move-result-object v0

    .line 464
    invoke-virtual {v4}, Landroid/safetycenter/config/SafetySourcesGroup;->getStatelessIconType()I

    move-result v1

    .line 463
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toGroupSeverityUnspecifiedIconType(I)I

    move-result v1

    .line 462
    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetyCenterEntryGroup$Builder;->setSeverityUnspecifiedIconType(I)Landroid/safetycenter/SafetyCenterEntryGroup$Builder;

    move-result-object v0

    .line 465
    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterEntryGroup$Builder;->build()Landroid/safetycenter/SafetyCenterEntryGroup;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/safetycenter/SafetyCenterEntryOrGroup;-><init>(Landroid/safetycenter/SafetyCenterEntryGroup;)V

    .line 453
    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addSafetyCenterStaticEntry(Landroid/os/Bundle;Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Ljava/util/List;Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)V
    .registers 15

    move-object v0, p0

    move-object v1, p4

    move-object v2, p5

    move v3, p6

    move v4, p7

    move v5, p8

    .line 880
    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterStaticEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object p0

    if-nez p0, :cond_d

    return-void

    .line 885
    :cond_d
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p4

    if-eqz p4, :cond_32

    .line 887
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterBundles;->toBundleKey(Landroid/safetycenter/SafetyCenterStaticEntry;)Ljava/lang/String;

    move-result-object p4

    .line 889
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object p5

    .line 890
    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p5, p6}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object p5

    .line 891
    invoke-virtual {p5, v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object p5

    .line 892
    invoke-virtual {p5}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p5

    .line 888
    invoke-static {p5}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object p5

    .line 886
    invoke-virtual {p1, p4, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 894
    :cond_32
    iget-object p1, v0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 896
    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4, v3}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p4

    .line 895
    invoke-virtual {p1, p4}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result p1

    if-eqz p1, :cond_47

    const/16 p1, 0x3e8

    .line 898
    invoke-static {p2, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$maddEntryOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;I)V

    .line 901
    :cond_47
    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addSafetyCenterStaticEntryGroup(Landroid/os/Bundle;Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Ljava/util/List;Landroid/safetycenter/config/SafetySourcesGroup;Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)V
    .registers 23

    move-object/from16 v0, p6

    .line 828
    invoke-virtual/range {p4 .. p4}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v1

    .line 829
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v11, 0x0

    move v12, v11

    .line 830
    :goto_11
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v12, v2, :cond_55

    .line 831
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/safetycenter/config/SafetySource;

    move v13, v11

    .line 833
    :goto_1f
    sget-object v2, Lcom/android/safetycenter/UserProfileGroup$ProfileType;->ALL_PROFILE_TYPES:[I

    array-length v3, v2

    if-ge v13, v3, :cond_52

    .line 835
    aget v9, v2, v13

    .line 836
    invoke-static {v6, v9}, Lcom/android/safetycenter/SafetySources;->supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z

    move-result v2

    if-nez v2, :cond_2d

    goto :goto_4f

    .line 839
    :cond_2d
    invoke-virtual {v0, v9}, Lcom/android/safetycenter/UserProfileGroup;->getProfilesOfType(I)[I

    move-result-object v14

    move v15, v11

    .line 840
    :goto_32
    array-length v2, v14

    if-ge v15, v2, :cond_4f

    .line 841
    aget v8, v14, v15

    .line 843
    invoke-virtual {v0, v8, v9}, Lcom/android/safetycenter/UserProfileGroup;->containsRunningUserId(II)Z

    move-result v10

    const/4 v2, 0x2

    if-ne v9, v2, :cond_41

    if-nez v10, :cond_41

    goto :goto_4c

    :cond_41
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v7, p5

    .line 847
    invoke-direct/range {v2 .. v10}, Lcom/android/safetycenter/SafetyCenterDataFactory;->addSafetyCenterStaticEntry(Landroid/os/Bundle;Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Ljava/util/List;Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)V

    :goto_4c
    add-int/lit8 v15, v15, 0x1

    goto :goto_32

    :cond_4f
    :goto_4f
    add-int/lit8 v13, v13, 0x1

    goto :goto_1f

    :cond_52
    add-int/lit8 v12, v12, 0x1

    goto :goto_11

    .line 860
    :cond_55
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5c

    return-void

    .line 864
    :cond_5c
    new-instance v0, Landroid/safetycenter/SafetyCenterStaticEntryGroup;

    move-object/from16 v2, p0

    iget-object v1, v2, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 866
    invoke-virtual/range {p4 .. p4}, Landroid/safetycenter/config/SafetySourcesGroup;->getTitleResId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v5}, Landroid/safetycenter/SafetyCenterStaticEntryGroup;-><init>(Ljava/lang/CharSequence;Ljava/util/List;)V

    move-object/from16 v1, p3

    .line 864
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static createSafetyCenterEntryBuilder(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterEntry$Builder;
    .registers 5

    .line 1350
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1351
    new-instance v0, Landroid/safetycenter/SafetyCenterEntry$Builder;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/safetycenter/SafetyCenterEntry$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-object v0

    .line 1353
    :cond_c
    new-instance p2, Landroid/safetycenter/SafetyCenterEntry$Builder;

    invoke-direct {p2, p0, p1}, Landroid/safetycenter/SafetyCenterEntry$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method private static createSafetyCenterIssueBuilder(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;
    .registers 16

    .line 1383
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1384
    new-instance v1, Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Landroid/safetycenter/SafetyCenterIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_13
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .line 1394
    new-instance p0, Landroid/safetycenter/SafetyCenterIssue$Builder;

    invoke-direct {p0, v2, v3, v4}, Landroid/safetycenter/SafetyCenterIssue$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method private static createSafetyCenterStaticEntryBuilder(Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;
    .registers 4

    .line 1361
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1362
    new-instance v0, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    invoke-direct {v0, p0, p1, p2}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;-><init>(Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-object v0

    .line 1364
    :cond_c
    new-instance p1, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    invoke-direct {p1, p0}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method private static entryToSafetyCenterStatusOverallSeverityLevel(I)I
    .registers 4

    const/16 v0, 0xbb8

    const/16 v1, 0x3e8

    if-eq p0, v0, :cond_33

    const/16 v0, 0xc1c

    if-eq p0, v0, :cond_30

    const/16 v0, 0xc80

    if-eq p0, v0, :cond_30

    const/16 v0, 0xce4

    if-eq p0, v0, :cond_2d

    const/16 v0, 0xd48

    if-eq p0, v0, :cond_2a

    .line 1063
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected SafetyCenterEntry.EntrySeverityLevel: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterDataFactory"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2a
    const/16 p0, 0x514

    return p0

    :cond_2d
    const/16 p0, 0x4b0

    return p0

    :cond_30
    const/16 p0, 0x44c

    return p0

    :cond_33
    return v1
.end method

.method private getAllGroups()Ljava/util/List;
    .registers 1

    .line 292
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    invoke-virtual {p0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getSafetySourcesGroups()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getDefaultGroupSummary(Landroid/safetycenter/config/SafetySourcesGroup;Ljava/util/List;)Ljava/lang/CharSequence;
    .registers 7

    .line 550
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 551
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySourcesGroup;->getSummaryResId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalString(I)Ljava/lang/String;

    move-result-object v0

    .line 553
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getGenerateSummarySafetySourcesGroupIds()Landroid/util/ArraySet;

    move-result-object v1

    .line 554
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySourcesGroup;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_62

    .line 555
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_62

    .line 556
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 557
    :goto_24
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4f

    .line 558
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/safetycenter/SafetyCenterEntry;

    .line 559
    invoke-virtual {v1}, Landroid/safetycenter/SafetyCenterEntry;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->entryIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    move-result-object v2

    .line 561
    invoke-virtual {v2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->getUserId()I

    move-result v2

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mContext:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result v2

    if-eqz v2, :cond_45

    goto :goto_4c

    .line 566
    :cond_45
    invoke-virtual {v1}, Landroid/safetycenter/SafetyCenterEntry;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4c
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 568
    :cond_4f
    sget-object p0, Landroid/icu/util/ULocale$Category;->FORMAT:Landroid/icu/util/ULocale$Category;

    .line 570
    invoke-static {p0}, Landroid/icu/util/ULocale;->getDefault(Landroid/icu/util/ULocale$Category;)Landroid/icu/util/ULocale;

    move-result-object p0

    sget-object p2, Landroid/icu/text/ListFormatter$Type;->AND:Landroid/icu/text/ListFormatter$Type;

    sget-object v0, Landroid/icu/text/ListFormatter$Width;->NARROW:Landroid/icu/text/ListFormatter$Width;

    .line 569
    invoke-static {p0, p2, v0}, Landroid/icu/text/ListFormatter;->getInstance(Landroid/icu/util/ULocale;Landroid/icu/text/ListFormatter$Type;Landroid/icu/text/ListFormatter$Width;)Landroid/icu/text/ListFormatter;

    move-result-object p0

    .line 573
    invoke-virtual {p0, p1}, Landroid/icu/text/ListFormatter;->format(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_62
    return-object v0
.end method

.method static getDefaultSafetyCenterData()Landroid/safetycenter/SafetyCenterData;
    .registers 3

    .line 120
    new-instance v0, Landroid/safetycenter/SafetyCenterStatus$Builder;

    const-string v1, ""

    invoke-direct {v0, v1, v1}, Landroid/safetycenter/SafetyCenterStatus$Builder;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    const/16 v1, 0x3e8

    .line 122
    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetyCenterStatus$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterStatus$Builder;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterStatus$Builder;->build()Landroid/safetycenter/SafetyCenterStatus;

    move-result-object v0

    .line 124
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 125
    new-instance v1, Landroid/safetycenter/SafetyCenterData$Builder;

    invoke-direct {v1, v0}, Landroid/safetycenter/SafetyCenterData$Builder;-><init>(Landroid/safetycenter/SafetyCenterStatus;)V

    invoke-virtual {v1}, Landroid/safetycenter/SafetyCenterData$Builder;->build()Landroid/safetycenter/SafetyCenterData;

    move-result-object v0

    return-object v0

    .line 127
    :cond_21
    new-instance v1, Landroid/safetycenter/SafetyCenterData;

    .line 128
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-direct {v1, v0, v2, v2, v2}, Landroid/safetycenter/SafetyCenterData;-><init>(Landroid/safetycenter/SafetyCenterStatus;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v1
.end method

.method private varargs getIcuPluralsString(Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 5

    .line 1281
    new-instance v0, Landroid/icu/text/MessageFormat;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 1283
    invoke-virtual {p0, p1, p3}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1284
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroid/icu/text/MessageFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1285
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    .line 1286
    const-string p1, "count"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1287
    invoke-virtual {v0, p0}, Landroid/icu/text/MessageFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getRefreshErrorString()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    .line 1277
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "refresh_error"

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2, v0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getIcuPluralsString(Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSafetyCenterEntryGroupSummary(Landroid/safetycenter/config/SafetySourcesGroup;ILjava/util/List;Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;)Ljava/lang/CharSequence;
    .registers 10

    const/16 v0, 0xbb8

    const/4 v1, 0x0

    if-eq p2, v0, :cond_86

    const/16 v0, 0xc1c

    if-eq p2, v0, :cond_81

    const/16 v0, 0xc80

    if-eq p2, v0, :cond_2d

    const/16 v2, 0xce4

    if-eq p2, v2, :cond_2d

    const/16 v2, 0xd48

    if-eq p2, v2, :cond_2d

    .line 540
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected SafetyCenterEntry.EntrySeverityLevel for SafetyCenterEntryGroup: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "SafetyCenterDataFactory"

    invoke-static {p4, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 544
    invoke-direct {p0, p1, p3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getDefaultGroupSummary(Landroid/safetycenter/config/SafetySourcesGroup;Ljava/util/List;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 493
    :cond_2d
    :goto_2d
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_67

    .line 494
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetyCenterEntry;

    .line 496
    invoke-virtual {v2}, Landroid/safetycenter/SafetyCenterEntry;->getSummary()Ljava/lang/CharSequence;

    move-result-object v3

    .line 497
    invoke-virtual {v2}, Landroid/safetycenter/SafetyCenterEntry;->getSeverityLevel()I

    move-result v4

    if-ne v4, p2, :cond_64

    if-nez v3, :cond_46

    goto :goto_64

    :cond_46
    if-le p2, v0, :cond_49

    return-object v3

    .line 506
    :cond_49
    invoke-virtual {v2}, Landroid/safetycenter/SafetyCenterEntry;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetySourceKey(Ljava/lang/String;)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v2

    .line 507
    iget-object v4, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 508
    invoke-virtual {v4, v2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object v2

    if-eqz v2, :cond_64

    .line 510
    invoke-virtual {v2}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_64

    return-object v3

    :cond_64
    :goto_64
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    .line 517
    :cond_67
    invoke-static {p4}, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;->-$$Nest$fgetmSafetySourceIssue(Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object p4

    if-eqz p4, :cond_7c

    .line 522
    invoke-virtual {p4}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v0

    .line 520
    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterEntrySeverityLevel(I)I

    move-result v0

    if-ne v0, p2, :cond_7c

    .line 524
    invoke-virtual {p4}, Landroid/safetycenter/SafetySourceIssue;->getTitle()Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 527
    :cond_7c
    invoke-direct {p0, p1, p3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getDefaultGroupSummary(Landroid/safetycenter/config/SafetySourcesGroup;Ljava/util/List;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 529
    :cond_81
    invoke-direct {p0, p1, p3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getDefaultGroupSummary(Landroid/safetycenter/config/SafetySourcesGroup;Ljava/util/List;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 531
    :cond_86
    :goto_86
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    if-ge v1, p1, :cond_aa

    .line 532
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/safetycenter/SafetyCenterEntry;

    invoke-virtual {p1}, Landroid/safetycenter/SafetyCenterEntry;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetySourceKey(Ljava/lang/String;)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p1

    .line 533
    iget-object p2, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p2, p1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result p1

    if-eqz p1, :cond_a7

    .line 534
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getRefreshErrorString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a7
    add-int/lit8 v1, v1, 0x1

    goto :goto_86

    .line 537
    :cond_aa
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    const-string p1, "group_unknown_summary"

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSafetyCenterEntrySeverityLevelFromIssues(Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;Landroid/safetycenter/config/SafetySource;IZ)I
    .registers 11

    .line 614
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v0

    const/4 v1, 0x3

    const/16 v2, 0xc1c

    if-eq v0, v1, :cond_a

    return v2

    :cond_a
    if-nez p4, :cond_d

    return v2

    .line 621
    :cond_d
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4, p3}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p4

    .line 622
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 623
    invoke-virtual {v0, p4}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object p4

    if-nez p4, :cond_1e

    return v2

    .line 627
    :cond_1e
    invoke-virtual {p4}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object p4

    const/4 v0, 0x0

    .line 629
    :goto_23
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_75

    .line 630
    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/safetycenter/SafetySourceIssue;

    .line 633
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v3

    .line 634
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v3

    .line 635
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceIssue;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceIssueId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v3

    .line 636
    invoke-virtual {v3, p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v3

    .line 637
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v3

    check-cast v3, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 639
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v4

    .line 641
    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {v5, v3, v4}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result v3

    if-eqz v3, :cond_5a

    goto :goto_72

    .line 646
    :cond_5a
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;->-$$Nest$fgetmSafetySourceIssue(Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;)Landroid/safetycenter/SafetySourceIssue;

    move-result-object v3

    if-eqz v3, :cond_66

    .line 650
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v3

    if-le v4, v3, :cond_69

    .line 651
    :cond_66
    invoke-static {p1, v1}, Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;->-$$Nest$fputmSafetySourceIssue(Lcom/android/safetycenter/SafetyCenterDataFactory$HighestSeverityIssueOnlyIssue;Landroid/safetycenter/SafetySourceIssue;)V

    .line 657
    :cond_69
    invoke-static {v4}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterEntrySeverityLevel(I)I

    move-result v1

    .line 655
    invoke-static {v2, v1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->mergeSafetyCenterEntrySeverityLevels(II)I

    move-result v1

    move v2, v1

    :goto_72
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :cond_75
    return v2
.end method

.method private getSafetyCenterRefreshStatusSummary(I)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_28

    const/16 v1, 0x2774

    if-eq p1, v1, :cond_1f

    const/16 v1, 0x27d8

    if-eq p1, v1, :cond_1f

    .line 1320
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected SafetyCenterStatus.RefreshStatus: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterDataFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 1317
    :cond_1f
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    const-string p1, "loading_summary"

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_28
    return-object v0
.end method

.method private getSafetyCenterRefreshStatusTitle(IZ)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_2b

    const/16 v1, 0x2774

    if-eq p1, v1, :cond_1f

    const/16 p2, 0x27d8

    if-eq p1, p2, :cond_22

    .line 1305
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Unexpected SafetyCenterStatus.RefreshStatus: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterDataFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_1f
    if-nez p2, :cond_22

    return-object v0

    .line 1302
    :cond_22
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    const-string p1, "scanning_title"

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2b
    return-object v0
.end method

.method private getSafetyCenterStatusSummary(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Lcom/android/safetycenter/SafetySourceIssueInfo;IIII)Ljava/lang/String;
    .registers 9

    .line 1232
    invoke-direct {p0, p3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetyCenterRefreshStatusSummary(I)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_7

    return-object p3

    .line 1236
    :cond_7
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$mgetOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;)I

    move-result p3

    const/16 v0, 0x3e8

    const/4 v1, 0x0

    if-eq p3, v0, :cond_32

    const/16 v0, 0x44c

    if-eq p3, v0, :cond_32

    const/16 p1, 0x4b0

    if-eq p3, p1, :cond_70

    const/16 p1, 0x514

    if-eq p3, p1, :cond_70

    .line 1260
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unexpected SafetyCenterStatus.OverallSeverityLevel: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterDataFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1261
    const-string p0, ""

    return-object p0

    :cond_32
    if-nez p2, :cond_4a

    .line 1241
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$mhasSettingsToReview(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;)Z

    move-result p1

    .line 1245
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    if-eqz p1, :cond_43

    .line 1242
    const-string p1, "overall_severity_level_ok_review_summary"

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1245
    :cond_43
    const-string p1, "overall_severity_level_ok_summary"

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1247
    :cond_4a
    invoke-virtual {p2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p1

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->isTip(Landroid/safetycenter/SafetySourceIssue;)Z

    move-result p1

    if-eqz p1, :cond_5d

    .line 1248
    const-string p1, "overall_severity_level_tip_summary"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-direct {p0, p1, p4, p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getIcuPluralsString(Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1250
    :cond_5d
    invoke-virtual {p2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p1

    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->isAutomatic(Landroid/safetycenter/SafetySourceIssue;)Z

    move-result p1

    if-eqz p1, :cond_70

    .line 1251
    const-string p1, "overall_severity_level_action_taken_summary"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-direct {p0, p1, p5, p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getIcuPluralsString(Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1257
    :cond_70
    const-string p1, "overall_severity_n_alerts_summary"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-direct {p0, p1, p6, p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getIcuPluralsString(Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getSafetyCenterStatusTitle(ILcom/android/safetycenter/SafetySourceIssueInfo;IZ)Ljava/lang/String;
    .registers 13

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_6

    const/4 v1, 0x1

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    .line 1155
    :goto_7
    invoke-direct {p0, p3, v1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetyCenterRefreshStatusTitle(IZ)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_e

    return-object p3

    :cond_e
    if-eq p1, v0, :cond_58

    const/16 p3, 0x44c

    if-eq p1, p3, :cond_58

    const/16 p3, 0x4b0

    if-eq p1, p3, :cond_45

    const/16 p3, 0x514

    if-eq p1, p3, :cond_32

    .line 1187
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Unexpected SafetyCenterStatus.OverallSeverityLevel: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterDataFactory"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    const-string p0, ""

    return-object p0

    .line 1177
    :cond_32
    const-string v6, "overall_severity_level_critical_passwords_warning_title"

    const-string v7, "overall_severity_level_critical_personal_warning_title"

    const-string v2, "overall_severity_level_critical_device_warning_title"

    const-string v3, "overall_severity_level_critical_account_warning_title"

    const-string v4, "overall_severity_level_critical_safety_warning_title"

    const-string v5, "overall_severity_level_critical_data_warning_title"

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v7}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getStatusTitleFromIssueCategories(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_45
    move-object v0, p0

    move-object v1, p2

    .line 1168
    const-string v6, "overall_severity_level_passwords_recommendation_title"

    const-string v7, "overall_severity_level_personal_recommendation_title"

    const-string v2, "overall_severity_level_device_recommendation_title"

    const-string v3, "overall_severity_level_account_recommendation_title"

    const-string v4, "overall_severity_level_safety_recommendation_title"

    const-string v5, "overall_severity_level_data_recommendation_title"

    invoke-direct/range {v0 .. v7}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getStatusTitleFromIssueCategories(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_58
    move-object v0, p0

    .line 1166
    iget-object p0, v0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    if-eqz p4, :cond_64

    .line 1163
    const-string p1, "overall_severity_level_ok_review_title"

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1166
    :cond_64
    const-string p1, "overall_severity_level_ok_title"

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getSafetySourceStatus(Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceStatus;
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1016
    :cond_4
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceData;->getStatus()Landroid/safetycenter/SafetySourceStatus;

    move-result-object p0

    return-object p0
.end method

.method private static getStaticSourcePackageNameOrDefault(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1021
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_d

    .line 1024
    :cond_7
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySource;->getOptionalPackageName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_e

    :goto_d
    return-object p1

    :cond_e
    return-object p0
.end method

.method private getStatusTitleFromIssueCategories(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 1200
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {v0, p4}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 1201
    const-string v0, "SafetyCenterDataFactory"

    if-nez p1, :cond_10

    .line 1202
    const-string p0, "No safety center issues found in a non-green status"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p4

    .line 1205
    :cond_10
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getIssueCategory()I

    move-result p1

    const/16 v1, 0x64

    if-eq p1, v1, :cond_5f

    const/16 p2, 0xc8

    if-eq p1, p2, :cond_58

    const/16 p2, 0x12c

    if-eq p1, p2, :cond_57

    const/16 p2, 0x190

    if-eq p1, p2, :cond_50

    const/16 p2, 0x1f4

    if-eq p1, p2, :cond_49

    const/16 p2, 0x258

    if-eq p1, p2, :cond_42

    .line 1221
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Unexpected SafetySourceIssue.IssueCategory: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object p4

    .line 1218
    :cond_42
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0, p7}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1216
    :cond_49
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0, p6}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1214
    :cond_50
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0, p5}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_57
    return-object p4

    .line 1210
    :cond_58
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0, p3}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1208
    :cond_5f
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getStringByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getTitleForProfileType(ILandroid/safetycenter/config/SafetySource;)Ljava/lang/CharSequence;
    .registers 6

    if-eqz p1, :cond_56

    const/4 v0, 0x1

    if-eq p1, v0, :cond_47

    const/4 v0, 0x2

    .line 1326
    const-string v1, "SafetyCenterDataFactory"

    if-eq p1, v0, :cond_26

    .line 1342
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "unexpected value for the profile type "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getTitleResId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1335
    :cond_26
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_37

    .line 1336
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 1337
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getTitleForPrivateProfileResId()I

    move-result p1

    .line 1336
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1339
    :cond_37
    const-string p1, "unsupported private profile type encountered"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1340
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getTitleResId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1330
    :cond_47
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 1332
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p1

    .line 1333
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getTitleForWorkResId()I

    move-result p2

    .line 1330
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/DevicePolicyResources;->getSafetySourceWorkString(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1328
    :cond_56
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getTitleResId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isAutomatic(Landroid/safetycenter/SafetySourceIssue;)Z
    .registers 2

    .line 1271
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1272
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getIssueActionability()I

    move-result p0

    const/16 v0, 0xc8

    if-ne p0, v0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static isTip(Landroid/safetycenter/SafetySourceIssue;)Z
    .registers 2

    .line 1265
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1266
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getIssueActionability()I

    move-result p0

    const/16 v0, 0x64

    if-ne p0, v0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static mergeSafetyCenterEntrySeverityLevels(II)I
    .registers 3

    const/16 v0, 0xc80

    if-gt p0, v0, :cond_14

    if-le p1, v0, :cond_7

    goto :goto_14

    :cond_7
    const/16 v0, 0xbb8

    if-eq p0, v0, :cond_13

    if-ne p1, v0, :cond_e

    goto :goto_13

    .line 480
    :cond_e
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_13
    :goto_13
    return v0

    .line 474
    :cond_14
    :goto_14
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private toDefaultSafetyCenterEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIIIZ)Landroid/safetycenter/SafetyCenterEntry;
    .registers 18

    move/from16 v6, p6

    .line 772
    invoke-static {p1}, Lcom/android/safetycenter/SafetySources;->isDefaultEntryHidden(Landroid/safetycenter/config/SafetySource;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 777
    :cond_a
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object v0

    .line 778
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object v0

    .line 779
    invoke-virtual {v0, p5}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object v0

    .line 780
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ne v9, v6, :cond_29

    if-nez p7, :cond_29

    move v5, v9

    goto :goto_2a

    :cond_29
    move v5, v8

    .line 782
    :goto_2a
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

    .line 784
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v1

    .line 785
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getIntentAction()Ljava/lang/String;

    move-result-object v2

    move-object v3, p2

    move v4, p5

    .line 783
    invoke-virtual/range {v0 .. v5}, Lcom/android/safetycenter/PendingIntentFactory;->getPendingIntent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/app/PendingIntent;

    move-result-object p2

    if-eqz p2, :cond_43

    .line 790
    invoke-static {p1}, Lcom/android/safetycenter/SafetySources;->isDefaultEntryDisabled(Landroid/safetycenter/config/SafetySource;)Z

    move-result v0

    if-nez v0, :cond_43

    goto :goto_44

    :cond_43
    move v9, v8

    .line 791
    :goto_44
    invoke-direct {p0, v6, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getTitleForProfileType(ILandroid/safetycenter/config/SafetySource;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 792
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 794
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p5}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v2

    .line 793
    invoke-virtual {v1, v2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 797
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getRefreshErrorString()Ljava/lang/String;

    move-result-object v2

    goto :goto_67

    .line 798
    :cond_5d
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 799
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getSummaryResId()I

    move-result v3

    .line 798
    invoke-virtual {v2, v3}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalString(I)Ljava/lang/String;

    move-result-object v2

    :goto_67
    if-eqz v5, :cond_70

    .line 802
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-static {p0}, Lcom/android/safetycenter/DevicePolicyResources;->getWorkProfilePausedString(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)Ljava/lang/String;

    move-result-object v2

    goto :goto_71

    :cond_70
    move v8, v9

    .line 806
    :goto_71
    invoke-static {v7}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object p0

    .line 808
    invoke-static {p5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    .line 809
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p1

    .line 805
    invoke-static {p0, v0, v3, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->createSafetyCenterEntryBuilder(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object p0

    .line 810
    invoke-virtual {p0, p3}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object p0

    .line 811
    invoke-virtual {p0, v2}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object p0

    .line 812
    invoke-virtual {p0, v8}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setEnabled(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object p0

    .line 813
    invoke-virtual {p0, p2}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object p0

    .line 814
    invoke-virtual {p0, p4}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSeverityUnspecifiedIconType(I)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object p0

    .line 815
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result p1

    if-eqz p1, :cond_9e

    .line 816
    invoke-virtual {p0, v1}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setHasError(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;

    .line 818
    :cond_9e
    invoke-virtual {p0}, Landroid/safetycenter/SafetyCenterEntry$Builder;->build()Landroid/safetycenter/SafetyCenterEntry;

    move-result-object p0

    return-object p0
.end method

.method private toDefaultSafetyCenterStaticEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)Landroid/safetycenter/SafetyCenterStaticEntry;
    .registers 14

    .line 974
    invoke-static {p1}, Lcom/android/safetycenter/SafetySources;->isDefaultEntryHidden(Landroid/safetycenter/config/SafetySource;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    const/4 v0, 0x1

    if-ne p4, v0, :cond_f

    if-nez p5, :cond_f

    :goto_d
    move v7, v0

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_d

    .line 978
    :goto_11
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

    .line 980
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v3

    .line 981
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getIntentAction()Ljava/lang/String;

    move-result-object v4

    move-object v5, p2

    move v6, p3

    .line 979
    invoke-virtual/range {v2 .. v7}, Lcom/android/safetycenter/PendingIntentFactory;->getPendingIntent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/app/PendingIntent;

    move-result-object p2

    if-nez p2, :cond_24

    return-object v1

    .line 991
    :cond_24
    invoke-direct {p0, p4, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getTitleForProfileType(ILandroid/safetycenter/config/SafetySource;)Ljava/lang/CharSequence;

    move-result-object p3

    .line 993
    iget-object p4, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 994
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5, v6}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p5

    .line 993
    invoke-virtual {p4, p5}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result p4

    if-eqz p4, :cond_3d

    .line 995
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getRefreshErrorString()Ljava/lang/String;

    move-result-object p4

    goto :goto_47

    .line 996
    :cond_3d
    iget-object p4, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 997
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getSummaryResId()I

    move-result p5

    .line 996
    invoke-virtual {p4, p5}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalString(I)Ljava/lang/String;

    move-result-object p4

    :goto_47
    if-eqz v7, :cond_4f

    .line 999
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-static {p0}, Lcom/android/safetycenter/DevicePolicyResources;->getWorkProfilePausedString(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)Ljava/lang/String;

    move-result-object p4

    .line 1003
    :cond_4f
    invoke-static {v6}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p1

    .line 1002
    invoke-static {p3, p0, p1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->createSafetyCenterStaticEntryBuilder(Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object p0

    .line 1004
    invoke-virtual {p0, p4}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object p0

    .line 1005
    invoke-virtual {p0, p2}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object p0

    .line 1006
    invoke-virtual {p0}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->build()Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object p0

    return-object p0
.end method

.method private static toGroupSeverityUnspecifiedIconType(I)I
    .registers 3

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    .line 1126
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected SafetySourcesGroup.StatelessIconType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterDataFactory"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1a
    return v0

    :cond_1b
    const/4 p0, 0x2

    return p0
.end method

.method private toSafetyCenterEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)Landroid/safetycenter/SafetyCenterEntry;
    .registers 18

    move v5, p3

    .line 670
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v1

    const/4 v6, 0x1

    if-eq v1, v6, :cond_114

    const/4 v7, 0x2

    const/4 v2, 0x0

    if-eq v1, v7, :cond_27

    const/4 v0, 0x3

    if-eq v1, v0, :cond_26

    .line 757
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown safety source type found in collapsible group: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 759
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 757
    const-string v1, "SafetyCenterDataFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    return-object v2

    .line 674
    :cond_27
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p3}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v8

    .line 675
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 677
    invoke-virtual {v1, v8}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object v1

    .line 676
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetySourceStatus(Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceStatus;

    move-result-object v9

    const/4 v10, 0x0

    move/from16 v1, p4

    if-ne v6, v1, :cond_42

    if-nez p5, :cond_42

    move v5, v6

    goto :goto_43

    :cond_42
    move v5, v10

    :goto_43
    const/16 v11, 0xc1c

    if-nez v9, :cond_5e

    if-eqz v5, :cond_4b

    :goto_49
    move v3, v11

    goto :goto_4e

    :cond_4b
    const/16 v11, 0xbb8

    goto :goto_49

    .line 686
    :goto_4e
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    move-object v0, p0

    move v5, p3

    move/from16 v7, p5

    move v6, v1

    move-object v1, p1

    .line 684
    invoke-direct/range {v0 .. v7}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toDefaultSafetyCenterEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIIIZ)Landroid/safetycenter/SafetyCenterEntry;

    move-result-object v0

    return-object v0

    :cond_5e
    if-eqz v5, :cond_61

    goto :goto_65

    .line 694
    :cond_61
    invoke-virtual {v9}, Landroid/safetycenter/SafetySourceStatus;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v2

    :goto_65
    if-eqz v2, :cond_6a

    move v0, v5

    move v5, p3

    goto :goto_7f

    .line 698
    :cond_6a
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

    .line 699
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v1

    .line 700
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getIntentAction()Ljava/lang/String;

    move-result-object v2

    .line 701
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v3

    move v4, p3

    .line 698
    invoke-virtual/range {v0 .. v5}, Lcom/android/safetycenter/PendingIntentFactory;->getPendingIntent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/app/PendingIntent;

    move-result-object v2

    move v0, v5

    move v5, v4

    .line 705
    :goto_7f
    invoke-virtual {v9}, Landroid/safetycenter/SafetySourceStatus;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_8a

    if-nez v0, :cond_8a

    if-eqz v2, :cond_8a

    goto :goto_8b

    :cond_8a
    move v6, v10

    .line 709
    :goto_8b
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object v1

    .line 710
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object v1

    .line 711
    invoke-virtual {v1, p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId$Builder;

    move-result-object v1

    .line 712
    invoke-virtual {v1}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    if-eqz v6, :cond_ab

    .line 718
    invoke-virtual {v9}, Landroid/safetycenter/SafetySourceStatus;->getSeverityLevel()I

    move-result v3

    .line 717
    invoke-static {v3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterEntrySeverityLevel(I)I

    move-result v11

    .line 722
    :cond_ab
    invoke-static {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object v1

    .line 723
    invoke-virtual {v9}, Landroid/safetycenter/SafetySourceStatus;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    .line 724
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v4

    .line 725
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v5

    .line 721
    invoke-static {v1, v3, v4, v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->createSafetyCenterEntryBuilder(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v1

    .line 726
    invoke-virtual {v1, v11}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v1

    if-eqz v0, :cond_cc

    .line 729
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-static {v0}, Lcom/android/safetycenter/DevicePolicyResources;->getWorkProfilePausedString(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d0

    .line 731
    :cond_cc
    invoke-virtual {v9}, Landroid/safetycenter/SafetySourceStatus;->getSummary()Ljava/lang/CharSequence;

    move-result-object v0

    .line 727
    :goto_d0
    invoke-virtual {v1, v0}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v0

    .line 732
    invoke-virtual {v0, v6}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setEnabled(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v0

    .line 733
    invoke-virtual {v0, v7}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setSeverityUnspecifiedIconType(I)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v0

    .line 734
    invoke-virtual {v0, v2}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v0

    .line 735
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->openSafetyCenterApis()Z

    move-result v1

    if-eqz v1, :cond_ef

    .line 736
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {v1, v8}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->sourceHasError(Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setHasError(Z)Landroid/safetycenter/SafetyCenterEntry$Builder;

    .line 738
    :cond_ef
    invoke-virtual {v9}, Landroid/safetycenter/SafetySourceStatus;->getIconAction()Landroid/safetycenter/SafetySourceStatus$IconAction;

    move-result-object v1

    if-nez v1, :cond_fa

    .line 740
    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterEntry$Builder;->build()Landroid/safetycenter/SafetyCenterEntry;

    move-result-object v0

    return-object v0

    .line 742
    :cond_fa
    new-instance v2, Landroid/safetycenter/SafetyCenterEntry$IconAction;

    .line 744
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceStatus$IconAction;->getIconType()I

    move-result v3

    invoke-static {v3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterEntryIconActionType(I)I

    move-result v3

    .line 745
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceStatus$IconAction;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Landroid/safetycenter/SafetyCenterEntry$IconAction;-><init>(ILandroid/app/PendingIntent;)V

    .line 742
    invoke-virtual {v0, v2}, Landroid/safetycenter/SafetyCenterEntry$Builder;->setIconAction(Landroid/safetycenter/SafetyCenterEntry$IconAction;)Landroid/safetycenter/SafetyCenterEntry$Builder;

    move-result-object v0

    .line 746
    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterEntry$Builder;->build()Landroid/safetycenter/SafetyCenterEntry;

    move-result-object v0

    return-object v0

    .line 750
    :cond_114
    invoke-static/range {p1 .. p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getStaticSourcePackageNameOrDefault(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc1c

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v6, p4

    move/from16 v7, p5

    .line 748
    invoke-direct/range {v0 .. v7}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toDefaultSafetyCenterEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIIIZ)Landroid/safetycenter/SafetyCenterEntry;

    move-result-object v0

    return-object v0
.end method

.method private static toSafetyCenterEntryIconActionType(I)I
    .registers 4

    const/16 v0, 0x64

    if-eq p0, v0, :cond_1e

    const/16 v0, 0xc8

    const/16 v1, 0x75f8

    if-eq p0, v0, :cond_1d

    .line 1140
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected SafetySourceStatus.IconAction.IconActionType: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterDataFactory"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    return v1

    :cond_1e
    const/16 p0, 0x7594

    return p0
.end method

.method private static toSafetyCenterEntrySeverityLevel(I)I
    .registers 3

    const/16 v0, 0x64

    if-eq p0, v0, :cond_2f

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_2c

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_29

    const/16 v0, 0x190

    if-eq p0, v0, :cond_26

    .line 1084
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected SafetySourceData.SeverityLevel in SafetySourceData: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterDataFactory"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0xbb8

    return p0

    :cond_26
    const/16 p0, 0xd48

    return p0

    :cond_29
    const/16 p0, 0xce4

    return p0

    :cond_2c
    const/16 p0, 0xc80

    return p0

    :cond_2f
    const/16 p0, 0xc1c

    return p0
.end method

.method private toSafetyCenterIssue(Landroid/safetycenter/SafetySourceIssue;Landroid/safetycenter/config/SafetySourcesGroup;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetyCenterIssue;
    .registers 15

    .line 308
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;

    move-result-object v0

    .line 309
    invoke-virtual {v0, p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;->setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;

    move-result-object v0

    .line 310
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;->setIssueTypeId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId$Builder;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;

    .line 313
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getActions()Ljava/util/List;

    move-result-object v1

    .line 314
    new-instance v2, Ljava/util/ArrayList;

    .line 315
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    move v4, v3

    .line 316
    :goto_25
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3f

    .line 317
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/safetycenter/SafetySourceIssue$Action;

    .line 322
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v6

    .line 320
    invoke-direct {p0, v5, v6}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterIssueAction(Landroid/safetycenter/SafetySourceIssue$Action;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetyCenterIssue$Action;

    move-result-object v5

    .line 319
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    .line 326
    :cond_3f
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v1

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterIssueSeverityLevel(I)I

    move-result v1

    .line 329
    invoke-static {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object v4

    .line 330
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getTitle()Ljava/lang/CharSequence;

    move-result-object v5

    .line 331
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getSummary()Ljava/lang/CharSequence;

    move-result-object v6

    .line 332
    invoke-virtual {p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v7

    invoke-static {v7}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v7

    iget-object v8, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 333
    invoke-virtual {v8, p3}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceIdsForIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;

    move-result-object v8

    .line 335
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object v9

    .line 337
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p3

    .line 338
    invoke-virtual {p3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v10

    .line 328
    invoke-static/range {v4 .. v10}, Lcom/android/safetycenter/SafetyCenterDataFactory;->createSafetyCenterIssueBuilder(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object p3

    .line 339
    invoke-virtual {p3, v1}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object p3

    const/16 v0, 0x834

    if-le v1, v0, :cond_7a

    const/4 v3, 0x1

    .line 340
    :cond_7a
    invoke-virtual {p3, v3}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setShouldConfirmDismissal(Z)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object p3

    .line 343
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getSubtitle()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object p3

    .line 344
    invoke-virtual {p3, v2}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setActions(Ljava/util/List;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    move-result-object p3

    .line 345
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_b3

    .line 347
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getAttributionTitle()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a5

    .line 348
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    .line 349
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySourcesGroup;->getTitleResId()I

    move-result p1

    .line 348
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;->getOptionalString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_a9

    .line 350
    :cond_a5
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getAttributionTitle()Ljava/lang/CharSequence;

    move-result-object p0

    .line 351
    :goto_a9
    invoke-virtual {p3, p0}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setAttributionTitle(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    .line 352
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySourcesGroup;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/safetycenter/SafetyCenterIssue$Builder;->setGroupId(Ljava/lang/String;)Landroid/safetycenter/SafetyCenterIssue$Builder;

    .line 354
    :cond_b3
    invoke-virtual {p3}, Landroid/safetycenter/SafetyCenterIssue$Builder;->build()Landroid/safetycenter/SafetyCenterIssue;

    move-result-object p0

    return-object p0
.end method

.method private toSafetyCenterIssueAction(Landroid/safetycenter/SafetySourceIssue$Action;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetyCenterIssue$Action;
    .registers 7

    .line 361
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object v0

    .line 362
    invoke-virtual {v0, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;->setSafetyCenterIssueKey(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object p2

    .line 363
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;->setSafetySourceIssueActionId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId$Builder;

    move-result-object p2

    .line 364
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 366
    new-instance v0, Landroid/safetycenter/SafetyCenterIssue$Action$Builder;

    .line 368
    invoke-static {p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->encodeToString(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Ljava/lang/String;

    move-result-object v1

    .line 369
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    .line 370
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Landroid/safetycenter/SafetyCenterIssue$Action$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 371
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getSuccessMessage()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetyCenterIssue$Action$Builder;->setSuccessMessage(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterIssue$Action$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 373
    invoke-virtual {p0, p2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->actionIsInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Z

    move-result p0

    .line 372
    invoke-virtual {v0, p0}, Landroid/safetycenter/SafetyCenterIssue$Action$Builder;->setIsInFlight(Z)Landroid/safetycenter/SafetyCenterIssue$Action$Builder;

    move-result-object p0

    .line 375
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->willResolve()Z

    move-result p2

    invoke-virtual {p0, p2}, Landroid/safetycenter/SafetyCenterIssue$Action$Builder;->setWillResolve(Z)Landroid/safetycenter/SafetyCenterIssue$Action$Builder;

    move-result-object p0

    .line 376
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p2

    if-eqz p2, :cond_69

    .line 377
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getConfirmationDialogDetails()Landroid/safetycenter/SafetySourceIssue$Action$ConfirmationDialogDetails;

    move-result-object p2

    if-eqz p2, :cond_69

    .line 379
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action;->getConfirmationDialogDetails()Landroid/safetycenter/SafetySourceIssue$Action$ConfirmationDialogDetails;

    move-result-object p1

    .line 380
    new-instance p2, Landroid/safetycenter/SafetyCenterIssue$Action$ConfirmationDialogDetails;

    .line 382
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action$ConfirmationDialogDetails;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    .line 383
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action$ConfirmationDialogDetails;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 384
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action$ConfirmationDialogDetails;->getAcceptButtonText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 385
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue$Action$ConfirmationDialogDetails;->getDenyButtonText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-direct {p2, v0, v1, v2, p1}, Landroid/safetycenter/SafetyCenterIssue$Action$ConfirmationDialogDetails;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 386
    invoke-virtual {p0, p2}, Landroid/safetycenter/SafetyCenterIssue$Action$Builder;->setConfirmationDialogDetails(Landroid/safetycenter/SafetyCenterIssue$Action$ConfirmationDialogDetails;)Landroid/safetycenter/SafetyCenterIssue$Action$Builder;

    .line 389
    :cond_69
    invoke-virtual {p0}, Landroid/safetycenter/SafetyCenterIssue$Action$Builder;->build()Landroid/safetycenter/SafetyCenterIssue$Action;

    move-result-object p0

    return-object p0
.end method

.method private static toSafetyCenterIssueSeverityLevel(I)I
    .registers 5

    const/16 v0, 0x64

    .line 1094
    const-string v1, "SafetyCenterDataFactory"

    const/16 v2, 0x834

    if-eq p0, v0, :cond_2d

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_2c

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_29

    const/16 v0, 0x190

    if-eq p0, v0, :cond_26

    .line 1109
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected SafetySourceData.SeverityLevel in SafetySourceIssue: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_26
    const/16 p0, 0x8fc

    return p0

    :cond_29
    const/16 p0, 0x898

    return p0

    :cond_2c
    return v2

    .line 1096
    :cond_2d
    const-string p0, "Unexpected use of SafetySourceData.SEVERITY_LEVEL_UNSPECIFIED in SafetySourceIssue"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method private toSafetyCenterStaticEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)Landroid/safetycenter/SafetyCenterStaticEntry;
    .registers 17

    .line 911
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_9c

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eq v1, v3, :cond_26

    const/4 v0, 0x3

    if-eq v1, v0, :cond_25

    .line 963
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown safety source type found in rigid group: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SafetyCenterDataFactory"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    return-object v4

    .line 915
    :cond_26
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p3}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v1

    .line 916
    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 918
    invoke-virtual {v5, v1}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object v1

    .line 917
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetySourceStatus(Landroid/safetycenter/SafetySourceData;)Landroid/safetycenter/SafetySourceStatus;

    move-result-object v1

    if-ne p4, v2, :cond_3e

    if-nez p5, :cond_3e

    :goto_3c
    move v10, v2

    goto :goto_40

    :cond_3e
    const/4 v2, 0x0

    goto :goto_3c

    :goto_40
    if-eqz v1, :cond_8d

    if-eqz v10, :cond_46

    move-object v2, v4

    goto :goto_4a

    .line 922
    :cond_46
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceStatus;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v2

    :goto_4a
    if-eqz v2, :cond_4d

    goto :goto_60

    .line 926
    :cond_4d
    iget-object v5, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mPendingIntentFactory:Lcom/android/safetycenter/PendingIntentFactory;

    .line 927
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v6

    .line 928
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getIntentAction()Ljava/lang/String;

    move-result-object v7

    .line 929
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v8

    move v9, p3

    .line 926
    invoke-virtual/range {v5 .. v10}, Lcom/android/safetycenter/PendingIntentFactory;->getPendingIntent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/app/PendingIntent;

    move-result-object v2

    :goto_60
    if-nez v2, :cond_63

    return-object v4

    .line 938
    :cond_63
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceStatus;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    .line 939
    invoke-static {p3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v4

    .line 940
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v5

    .line 937
    invoke-static {v3, v4, v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->createSafetyCenterStaticEntryBuilder(Ljava/lang/CharSequence;Landroid/os/UserHandle;Ljava/lang/String;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object v3

    if-eqz v10, :cond_7c

    .line 943
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterResourcesApk:Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;

    invoke-static {v0}, Lcom/android/safetycenter/DevicePolicyResources;->getWorkProfilePausedString(Lcom/android/permission/jarjar/com/android/safetycenter/resources/SafetyCenterResourcesApk;)Ljava/lang/String;

    move-result-object v0

    goto :goto_80

    .line 945
    :cond_7c
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceStatus;->getSummary()Ljava/lang/CharSequence;

    move-result-object v0

    .line 941
    :goto_80
    invoke-virtual {v3, v0}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->setSummary(Ljava/lang/CharSequence;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object v0

    .line 946
    invoke-virtual {v0, v2}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->setPendingIntent(Landroid/app/PendingIntent;)Landroid/safetycenter/SafetyCenterStaticEntry$Builder;

    move-result-object v0

    .line 947
    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterStaticEntry$Builder;->build()Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object v0

    return-object v0

    .line 951
    :cond_8d
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    .line 949
    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toDefaultSafetyCenterStaticEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object v0

    return-object v0

    .line 958
    :cond_9c
    invoke-static/range {p1 .. p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getStaticSourcePackageNameOrDefault(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    move v4, p4

    move/from16 v5, p5

    .line 956
    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toDefaultSafetyCenterStaticEntry(Landroid/safetycenter/config/SafetySource;Ljava/lang/String;IIZ)Landroid/safetycenter/SafetyCenterStaticEntry;

    move-result-object v0

    return-object v0
.end method

.method private static toSafetyCenterStatusOverallSeverityLevel(I)I
    .registers 3

    const/16 v0, 0x64

    if-eq p0, v0, :cond_2c

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_2c

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_29

    const/16 v0, 0x190

    if-eq p0, v0, :cond_26

    .line 1044
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected SafetySourceData.SeverityLevel: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterDataFactory"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p0, 0x3e8

    return p0

    :cond_26
    const/16 p0, 0x514

    return p0

    :cond_29
    const/16 p0, 0x4b0

    return p0

    :cond_2c
    const/16 p0, 0x44c

    return p0
.end method

.method private static toSafetySourceKey(Ljava/lang/String;)Lcom/android/safetycenter/SafetySourceKey;
    .registers 2

    .line 1370
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->entryIdFromString(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;

    move-result-object p0

    .line 1371
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->getSafetySourceId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterEntryId;->getUserId()I

    move-result p0

    invoke-static {v0, p0}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p0

    return-object p0
.end method

.method private updateIssuesToGroups(Landroid/os/Bundle;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)V
    .registers 4

    .line 297
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p0, p2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getGroupMappingFor(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;

    move-result-object p0

    .line 298
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_14

    .line 299
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_14
    return-void
.end method


# virtual methods
.method assembleSafetyCenterData(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)Landroid/safetycenter/SafetyCenterData;
    .registers 4

    .line 141
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getAllGroups()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/safetycenter/SafetyCenterDataFactory;->assembleSafetyCenterData(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)Landroid/safetycenter/SafetyCenterData;

    move-result-object p0

    return-object p0
.end method

.method public assembleSafetyCenterData(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)Landroid/safetycenter/SafetyCenterData;
    .registers 21

    .line 156
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 157
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 158
    new-instance v1, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;

    const/4 v8, 0x0

    invoke-direct {v1, v8}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;-><init>(Lcom/android/safetycenter/SafetyCenterDataFactory-IA;)V

    move-object v2, v1

    .line 159
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/4 v10, 0x0

    .line 161
    :goto_17
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_6c

    move-object/from16 v11, p3

    .line 162
    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/safetycenter/config/SafetySourcesGroup;

    .line 164
    invoke-virtual {v4}, Landroid/safetycenter/config/SafetySourcesGroup;->getType()I

    move-result v0

    if-eqz v0, :cond_58

    const/4 v5, 0x1

    if-eq v0, v5, :cond_4b

    const/4 v4, 0x2

    if-eq v0, v4, :cond_45

    .line 186
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unexpected SafetySourceGroupType: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "SafetyCenterDataFactory"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_45
    move-object/from16 v0, p0

    move-object v13, v1

    move-object v1, v2

    move-object v12, v3

    goto :goto_66

    :cond_4b
    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    .line 175
    invoke-direct/range {v0 .. v6}, Lcom/android/safetycenter/SafetyCenterDataFactory;->addSafetyCenterStaticEntryGroup(Landroid/os/Bundle;Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Ljava/util/List;Landroid/safetycenter/config/SafetySourcesGroup;Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)V

    move-object v13, v1

    move-object v12, v3

    move-object v1, v2

    goto :goto_66

    :cond_58
    move-object/from16 v0, p0

    move-object/from16 v5, p2

    move-object v13, v1

    move-object v1, v2

    move-object v12, v3

    move-object v3, v4

    move-object v2, v7

    move-object/from16 v4, p1

    .line 167
    invoke-direct/range {v0 .. v5}, Lcom/android/safetycenter/SafetyCenterDataFactory;->addSafetyCenterEntryGroup(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Ljava/util/List;Landroid/safetycenter/config/SafetySourcesGroup;Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;)V

    :goto_66
    add-int/lit8 v10, v10, 0x1

    move-object v2, v1

    move-object v3, v12

    move-object v1, v13

    goto :goto_17

    :cond_6c
    move-object/from16 v0, p0

    move-object v13, v1

    move-object v1, v2

    move-object v12, v3

    .line 191
    iget-object v2, v0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    move-object/from16 v5, p2

    .line 192
    invoke-virtual {v2, v5}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getIssuesDedupedSortedDescFor(Lcom/android/safetycenter/UserProfileGroup;)Ljava/util/List;

    move-result-object v2

    .line 194
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 195
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 199
    new-instance v14, Landroid/os/Bundle;

    invoke-direct {v14}, Landroid/os/Bundle;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 201
    :goto_8b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_107

    .line 202
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 205
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v15

    .line 206
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourcesGroup()Landroid/safetycenter/config/SafetySourcesGroup;

    move-result-object v9

    move-object/from16 p1, v2

    .line 207
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v2

    .line 204
    invoke-direct {v0, v15, v9, v2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterIssue(Landroid/safetycenter/SafetySourceIssue;Landroid/safetycenter/config/SafetySourcesGroup;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Landroid/safetycenter/SafetyCenterIssue;

    move-result-object v2

    .line 209
    iget-object v9, v0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 210
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v15

    .line 211
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v16

    move/from16 p2, v3

    invoke-virtual/range {v16 .. v16}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v3

    .line 209
    invoke-virtual {v9, v15, v3}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result v3

    if-eqz v3, :cond_c3

    .line 212
    invoke-interface {v11, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f1

    .line 214
    :cond_c3
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v3

    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v3

    .line 216
    invoke-static {v3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->toSafetyCenterStatusOverallSeverityLevel(I)I

    move-result v3

    .line 215
    invoke-static {v1, v3}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$maddIssueOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;I)V

    if-nez v8, :cond_d8

    move-object v8, v6

    .line 221
    :cond_d8
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v3

    invoke-static {v3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->isTip(Landroid/safetycenter/SafetySourceIssue;)Z

    move-result v3

    if-eqz v3, :cond_e5

    add-int/lit8 v4, v4, 0x1

    goto :goto_f1

    .line 223
    :cond_e5
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v3

    invoke-static {v3}, Lcom/android/safetycenter/SafetyCenterDataFactory;->isAutomatic(Landroid/safetycenter/SafetySourceIssue;)Z

    move-result v3

    if-eqz v3, :cond_f1

    add-int/lit8 v5, v5, 0x1

    .line 228
    :cond_f1
    :goto_f1
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v3

    if-eqz v3, :cond_102

    .line 231
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 232
    invoke-virtual {v2}, Landroid/safetycenter/SafetyCenterIssue;->getId()Ljava/lang/String;

    move-result-object v2

    .line 229
    invoke-direct {v0, v14, v3, v2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->updateIssuesToGroups(Landroid/os/Bundle;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Ljava/lang/String;)V

    :cond_102
    add-int/lit8 v3, p2, 0x1

    move-object/from16 v2, p1

    goto :goto_8b

    .line 236
    :cond_107
    iget-object v2, v0, Lcom/android/safetycenter/SafetyCenterDataFactory;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-virtual {v2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->getRefreshStatus()I

    move-result v3

    .line 237
    new-instance v9, Landroid/safetycenter/SafetyCenterStatus$Builder;

    .line 240
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$mgetOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;)I

    move-result v2

    .line 243
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$mhasSettingsToReview(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;)Z

    move-result v6

    .line 239
    invoke-direct {v0, v2, v8, v3, v6}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetyCenterStatusTitle(ILcom/android/safetycenter/SafetySourceIssueInfo;IZ)Ljava/lang/String;

    move-result-object v15

    .line 250
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v6

    move-object v2, v8

    .line 244
    invoke-direct/range {v0 .. v6}, Lcom/android/safetycenter/SafetyCenterDataFactory;->getSafetyCenterStatusSummary(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;Lcom/android/safetycenter/SafetySourceIssueInfo;IIII)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v15, v0}, Landroid/safetycenter/SafetyCenterStatus$Builder;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 251
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;->-$$Nest$mgetOverallSeverityLevel(Lcom/android/safetycenter/SafetyCenterDataFactory$SafetyCenterOverallState;)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/safetycenter/SafetyCenterStatus$Builder;->setSeverityLevel(I)Landroid/safetycenter/SafetyCenterStatus$Builder;

    move-result-object v0

    .line 252
    invoke-virtual {v0, v3}, Landroid/safetycenter/SafetyCenterStatus$Builder;->setRefreshStatus(I)Landroid/safetycenter/SafetyCenterStatus$Builder;

    move-result-object v0

    .line 253
    invoke-virtual {v0}, Landroid/safetycenter/SafetyCenterStatus$Builder;->build()Landroid/safetycenter/SafetyCenterStatus;

    move-result-object v0

    .line 255
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_1bd

    .line 256
    new-instance v1, Landroid/safetycenter/SafetyCenterData$Builder;

    invoke-direct {v1, v0}, Landroid/safetycenter/SafetyCenterData$Builder;-><init>(Landroid/safetycenter/SafetyCenterStatus;)V

    const/4 v0, 0x0

    .line 257
    :goto_143
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_155

    .line 258
    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetyCenterIssue;

    invoke-virtual {v1, v2}, Landroid/safetycenter/SafetyCenterData$Builder;->addIssue(Landroid/safetycenter/SafetyCenterIssue;)Landroid/safetycenter/SafetyCenterData$Builder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_143

    :cond_155
    const/4 v0, 0x0

    .line 260
    :goto_156
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_168

    .line 261
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetyCenterEntryOrGroup;

    invoke-virtual {v1, v2}, Landroid/safetycenter/SafetyCenterData$Builder;->addEntryOrGroup(Landroid/safetycenter/SafetyCenterEntryOrGroup;)Landroid/safetycenter/SafetyCenterData$Builder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_156

    :cond_168
    const/4 v0, 0x0

    .line 263
    :goto_169
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_17b

    .line 264
    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetyCenterStaticEntryGroup;

    invoke-virtual {v1, v2}, Landroid/safetycenter/SafetyCenterData$Builder;->addStaticEntryGroup(Landroid/safetycenter/SafetyCenterStaticEntryGroup;)Landroid/safetycenter/SafetyCenterData$Builder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_169

    :cond_17b
    const/4 v9, 0x0

    .line 266
    :goto_17c
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    if-ge v9, v0, :cond_18e

    .line 267
    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/safetycenter/SafetyCenterIssue;

    invoke-virtual {v1, v0}, Landroid/safetycenter/SafetyCenterData$Builder;->addDismissedIssue(Landroid/safetycenter/SafetyCenterIssue;)Landroid/safetycenter/SafetyCenterData$Builder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_17c

    .line 270
    :cond_18e
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 271
    invoke-virtual {v14}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_19e

    .line 272
    const-string v2, "IssuesToGroups"

    invoke-virtual {v0, v2, v14}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 274
    :cond_19e
    invoke-virtual {v13}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a9

    .line 275
    const-string v2, "StaticEntriesToIds"

    invoke-virtual {v0, v2, v13}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 277
    :cond_1a9
    invoke-virtual {v14}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b5

    invoke-virtual {v13}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1b8

    .line 278
    :cond_1b5
    invoke-virtual {v1, v0}, Landroid/safetycenter/SafetyCenterData$Builder;->setExtras(Landroid/os/Bundle;)Landroid/safetycenter/SafetyCenterData$Builder;

    .line 281
    :cond_1b8
    invoke-virtual {v1}, Landroid/safetycenter/SafetyCenterData$Builder;->build()Landroid/safetycenter/SafetyCenterData;

    move-result-object v0

    return-object v0

    .line 283
    :cond_1bd
    new-instance v1, Landroid/safetycenter/SafetyCenterData;

    invoke-direct {v1, v0, v10, v7, v12}, Landroid/safetycenter/SafetyCenterData;-><init>(Landroid/safetycenter/SafetyCenterStatus;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v1
.end method
