.class final Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;
.super Ljava/lang/Object;
.source "SafetySourceStateCollectedLogger.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

.field private final mIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

.field private final mSourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/data/SafetySourceDataRepository;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;Lcom/android/safetycenter/data/SafetyCenterIssueRepository;)V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mContext:Landroid/content/Context;

    .line 59
    iput-object p2, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mSourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 60
    iput-object p3, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 61
    iput-object p4, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    return-void
.end method

.method private getDuplicateCount(Lcom/android/safetycenter/SafetySourceKey;)J
    .registers 7

    .line 159
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mIssueRepository:Lcom/android/safetycenter/data/SafetyCenterIssueRepository;

    .line 160
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getLatestDuplicates(I)Ljava/util/List;

    move-result-object p0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 161
    :goto_d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_31

    .line 162
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {v3}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object v3

    invoke-virtual {v3}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    :cond_2e
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_31
    return-wide v0
.end method

.method private isIssueDismissed(Landroid/safetycenter/SafetySourceIssue;Lcom/android/safetycenter/SafetySourceKey;)Z
    .registers 5

    .line 149
    invoke-static {}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->newBuilder()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v0

    .line 150
    invoke-virtual {p2}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v0

    .line 151
    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setSafetySourceIssueId(Ljava/lang/String;)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object v0

    .line 152
    invoke-virtual {p2}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;->setUserId(I)Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey$Builder;

    move-result-object p2

    .line 153
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p2

    check-cast p2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 154
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p1

    invoke-virtual {p0, p2, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result p0

    return p0
.end method

.method private logSafetySourceStateCollected(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;Ljava/lang/Integer;ZILandroid/safetycenter/SafetyEvent;Ljava/lang/Long;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez p2, :cond_9

    move-object v3, v2

    goto :goto_d

    .line 107
    :cond_9
    invoke-virtual/range {p2 .. p2}, Landroid/safetycenter/SafetySourceData;->getStatus()Landroid/safetycenter/SafetySourceStatus;

    move-result-object v3

    :goto_d
    if-nez p2, :cond_12

    .line 109
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_16

    :cond_12
    invoke-virtual/range {p2 .. p2}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object v4

    :goto_16
    const/high16 v5, -0x80000000

    if-eqz v3, :cond_1f

    .line 113
    invoke-virtual {v3}, Landroid/safetycenter/SafetySourceStatus;->getSeverityLevel()I

    move-result v3

    goto :goto_25

    :cond_1f
    if-eqz p2, :cond_24

    const/16 v3, 0x64

    goto :goto_25

    :cond_24
    move v3, v5

    :goto_25
    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    move-wide v9, v6

    move-wide v11, v9

    .line 122
    :goto_2a
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v8, v6, :cond_4c

    .line 123
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/safetycenter/SafetySourceIssue;

    .line 124
    invoke-direct {v0, v6, v1}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->isIssueDismissed(Landroid/safetycenter/SafetySourceIssue;Lcom/android/safetycenter/SafetySourceKey;)Z

    move-result v7

    const-wide/16 v13, 0x1

    if-eqz v7, :cond_40

    add-long/2addr v11, v13

    goto :goto_49

    :cond_40
    add-long/2addr v9, v13

    .line 128
    invoke-virtual {v6}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_49
    add-int/lit8 v8, v8, 0x1

    goto :goto_2a

    :cond_4c
    if-le v3, v5, :cond_52

    .line 132
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_52
    move-object v8, v2

    .line 134
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v6

    .line 139
    invoke-direct/range {p0 .. p1}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->getDuplicateCount(Lcom/android/safetycenter/SafetySourceKey;)J

    move-result-wide v13

    iget-object v0, v0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mSourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 140
    invoke-virtual {v0, v1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSourceState(Lcom/android/safetycenter/SafetySourceKey;)I

    move-result v15

    move-object/from16 v17, p3

    move/from16 v18, p4

    move/from16 v7, p5

    move-object/from16 v16, p6

    move-object/from16 v19, p7

    .line 133
    invoke-static/range {v6 .. v19}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeSafetySourceStateCollected(Ljava/lang/String;ILjava/lang/Integer;JJJILandroid/safetycenter/SafetyEvent;Ljava/lang/Integer;ZLjava/lang/Long;)V

    return-void
.end method


# virtual methods
.method writeAutomaticAtom(Lcom/android/safetycenter/SafetySourceKey;I)V
    .registers 12

    .line 68
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mSourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 70
    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceData(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object v3

    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mSourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 75
    invoke-virtual {v0, p1}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceLastUpdated(Lcom/android/safetycenter/SafetySourceKey;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move v6, p2

    .line 68
    invoke-direct/range {v1 .. v8}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->logSafetySourceStateCollected(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;Ljava/lang/Integer;ZILandroid/safetycenter/SafetyEvent;Ljava/lang/Long;)V

    return-void
.end method

.method writeSourceUpdatedAtom(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;Ljava/lang/Integer;ZILandroid/safetycenter/SafetyEvent;)V
    .registers 16

    .line 89
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->mContext:Landroid/content/Context;

    .line 94
    invoke-static {p5, v0}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result v6

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v7, p6

    .line 89
    invoke-direct/range {v1 .. v8}, Lcom/android/safetycenter/data/SafetySourceStateCollectedLogger;->logSafetySourceStateCollected(Lcom/android/safetycenter/SafetySourceKey;Landroid/safetycenter/SafetySourceData;Ljava/lang/Integer;ZILandroid/safetycenter/SafetyEvent;Ljava/lang/Long;)V

    return-void
.end method
