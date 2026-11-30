.class final Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;
.super Ljava/lang/Object;
.source "SafetyCenterIssueDeduplicator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;,
        Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;
    }
.end annotation


# instance fields
.field private final mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;


# direct methods
.method constructor <init>(Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;)V
    .registers 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    return-void
.end method

.method private alignAllDismissals(Landroid/util/ArrayMap;)V
    .registers 6

    const/4 v0, 0x0

    .line 226
    :goto_1
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 227
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 228
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_15

    goto :goto_23

    .line 231
    :cond_15
    invoke-direct {p0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->getHighestPriorityDismissedIssue(Ljava/util/List;)Lcom/android/safetycenter/SafetySourceIssueInfo;

    move-result-object v2

    .line 233
    invoke-direct {p0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->getHighestPriorityNotificationDismissedIssue(Ljava/util/List;)Lcom/android/safetycenter/SafetySourceIssueInfo;

    move-result-object v3

    .line 234
    invoke-direct {p0, v2, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->alignDismissalsInBucket(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/util/List;)V

    .line 235
    invoke-direct {p0, v3, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->alignNotificationDismissalsInBucket(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/util/List;)V

    :goto_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_26
    return-void
.end method

.method private alignDismissalsInBucket(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/util/List;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_20

    .line 248
    :cond_3
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    .line 249
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->getRecipientKeys(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    .line 250
    :goto_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_20

    .line 251
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 252
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 251
    invoke-virtual {v1, v0, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->copyDismissalData(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_c

    :cond_20
    :goto_20
    return-void
.end method

.method private alignNotificationDismissalsInBucket(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/util/List;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_20

    .line 267
    :cond_3
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    .line 269
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->getRecipientKeys(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    .line 270
    :goto_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_20

    .line 271
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 272
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 271
    invoke-virtual {v1, v0, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->copyNotificationDismissalData(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_c

    :cond_20
    :goto_20
    return-void
.end method

.method private createBasicIssueToSourceIdsMapping(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 6

    .line 198
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    const/4 v0, 0x0

    .line 199
    :goto_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 200
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 201
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v2

    .line 202
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .line 203
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object v1

    invoke-virtual {v1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 204
    invoke-virtual {p0, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_2c
    return-object p0
.end method

.method private static createDedupBuckets(Ljava/util/List;)Landroid/util/ArrayMap;
    .registers 6

    .line 349
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    const/4 v1, 0x0

    .line 351
    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 352
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 353
    invoke-static {v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->getDedupKey(Lcom/android/safetycenter/SafetySourceIssueInfo;)Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;

    move-result-object v3

    if-nez v3, :cond_19

    goto :goto_2a

    .line 359
    :cond_19
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 360
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 361
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 363
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_2d
    return-object v0
.end method

.method private static getDedupKey(Lcom/android/safetycenter/SafetySourceIssueInfo;)Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;
    .registers 5

    .line 372
    invoke-virtual {p0}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object v0

    invoke-virtual {v0}, Landroid/safetycenter/config/SafetySource;->getDeduplicationGroup()Ljava/lang/String;

    move-result-object v0

    .line 373
    invoke-virtual {p0}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v1

    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceIssue;->getDeduplicationId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_24

    if-nez v1, :cond_16

    goto :goto_24

    .line 378
    :cond_16
    new-instance v3, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;

    .line 381
    invoke-virtual {p0}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result p0

    invoke-direct {v3, v0, v1, p0, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationKey;-><init>(Ljava/lang/String;Ljava/lang/String;ILcom/android/safetycenter/data/SafetyCenterIssueDeduplicator-IA;)V

    return-object v3

    :cond_24
    :goto_24
    return-object v2
.end method

.method private getDuplicatesToFilterOut(Landroid/util/ArrayMap;)Landroid/util/ArraySet;
    .registers 6

    .line 331
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    const/4 v0, 0x0

    .line 333
    :goto_6
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_2c

    .line 334
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v2, 0x1

    .line 337
    :goto_13
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_29

    .line 338
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {v3}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 339
    invoke-virtual {p0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_2c
    return-object p0
.end method

.method private getHighestPriorityDismissedIssue(Ljava/util/List;)Lcom/android/safetycenter/SafetySourceIssueInfo;
    .registers 7

    const/4 v0, 0x0

    .line 301
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 302
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 303
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 304
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 305
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v4

    invoke-virtual {v4}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v4

    .line 303
    invoke-virtual {v2, v3, v4}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isIssueDismissed(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result v2

    if-eqz v2, :cond_22

    return-object v1

    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_25
    const/4 p0, 0x0

    return-object p0
.end method

.method private getHighestPriorityNotificationDismissedIssue(Ljava/util/List;)Lcom/android/safetycenter/SafetySourceIssueInfo;
    .registers 7

    const/4 v0, 0x0

    .line 316
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 317
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 318
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 319
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 320
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v4

    invoke-virtual {v4}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v4

    .line 318
    invoke-virtual {v2, v3, v4}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isNotificationDismissedNow(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;I)Z

    move-result v2

    if-eqz v2, :cond_22

    return-object v1

    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_25
    const/4 p0, 0x0

    return-object p0
.end method

.method private getRecipientKeys(Lcom/android/safetycenter/SafetySourceIssueInfo;Ljava/util/List;)Ljava/util/List;
    .registers 8

    .line 283
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 284
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    .line 285
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result p1

    const/4 v1, 0x0

    .line 287
    :goto_12
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_38

    .line 288
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 289
    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 290
    invoke-virtual {v3, v0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 291
    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourceIssue()Landroid/safetycenter/SafetySourceIssue;

    move-result-object v2

    invoke-virtual {v2}, Landroid/safetycenter/SafetySourceIssue;->getSeverityLevel()I

    move-result v2

    if-gt v2, p1, :cond_35

    .line 292
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_38
    return-object p0
.end method

.method private getTopIssueToGroupMapping(Landroid/util/ArrayMap;)Landroid/util/ArrayMap;
    .registers 9

    .line 153
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    .line 154
    :goto_7
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_5d

    .line 155
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 157
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_1b

    goto :goto_5a

    .line 162
    :cond_1b
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {v3}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    move v4, v0

    .line 163
    :goto_26
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_5a

    .line 164
    new-instance v5, Landroid/util/ArraySet;

    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {p0, v3, v5}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    .line 165
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySourcesGroup()Landroid/safetycenter/config/SafetySourcesGroup;

    move-result-object v6

    invoke-virtual {v6}, Landroid/safetycenter/config/SafetySourcesGroup;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 166
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-ne v4, v6, :cond_54

    .line 167
    invoke-static {v5}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5

    .line 169
    :cond_54
    invoke-virtual {p0, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    :cond_5a
    :goto_5a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_5d
    return-object p0
.end method

.method private removeDuplicatesFromIssueToSourceIdsMapping(Landroid/util/ArrayMap;Landroid/util/ArraySet;)V
    .registers 4

    const/4 p0, 0x0

    .line 213
    :goto_1
    invoke-virtual {p2}, Landroid/util/ArraySet;->size()I

    move-result v0

    if-ge p0, v0, :cond_13

    .line 214
    invoke-virtual {p2, p0}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    .line 215
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_13
    return-void
.end method

.method private resurfaceHiddenIssuesIfNeeded(Landroid/util/ArrayMap;)V
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 133
    :goto_2
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_36

    .line 134
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 135
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 136
    const-string v2, "SafetyCenterDedup"

    const-string v3, "List of duplicates in a deduplication bucket is empty"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    .line 141
    :cond_1c
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v2

    .line 142
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v3, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isIssueHidden(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 143
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v3, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->resurfaceHiddenIssueAfterPeriod(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    :cond_33
    :goto_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_36
    return-void
.end method

.method private updateIssueToSafetySourceIdsMapping(Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V
    .registers 9

    const/4 p0, 0x0

    move v0, p0

    .line 183
    :goto_2
    invoke-virtual {p2}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_44

    .line 184
    invoke-virtual {p2, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 186
    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v2

    .line 187
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {p1, v2, v3}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    move v4, p0

    .line 188
    :goto_24
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3e

    .line 189
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-virtual {v5}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object v5

    invoke-virtual {v5}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    .line 191
    :cond_3e
    invoke-virtual {p1, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_44
    return-void
.end method


# virtual methods
.method deduplicateIssues(Ljava/util/List;)Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;
    .registers 11

    .line 79
    invoke-static {p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->createDedupBuckets(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v0

    .line 82
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->createBasicIssueToSourceIdsMapping(Ljava/util/List;)Landroid/util/ArrayMap;

    move-result-object v1

    .line 85
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 86
    new-instance p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 87
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-direct {p0, v0, p1, v2, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    return-object p0

    .line 90
    :cond_1d
    invoke-direct {p0, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->alignAllDismissals(Landroid/util/ArrayMap;)V

    .line 93
    invoke-direct {p0, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->getDuplicatesToFilterOut(Landroid/util/ArrayMap;)Landroid/util/ArraySet;

    move-result-object v2

    .line 95
    invoke-direct {p0, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->resurfaceHiddenIssuesIfNeeded(Landroid/util/ArrayMap;)V

    .line 97
    invoke-direct {p0, v1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->updateIssueToSafetySourceIdsMapping(Landroid/util/ArrayMap;Landroid/util/ArrayMap;)V

    .line 99
    invoke-virtual {v2}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 100
    new-instance p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 102
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 103
    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-direct {p0, v0, p1, v2, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    return-object p0

    .line 108
    :cond_3f
    invoke-direct {p0, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->getTopIssueToGroupMapping(Landroid/util/ArrayMap;)Landroid/util/ArrayMap;

    move-result-object v0

    .line 110
    invoke-direct {p0, v1, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->removeDuplicatesFromIssueToSourceIdsMapping(Landroid/util/ArrayMap;Landroid/util/ArraySet;)V

    .line 112
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 113
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    .line 114
    :goto_55
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_7a

    .line 115
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 116
    invoke-virtual {v6}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v7

    .line 117
    invoke-virtual {v2, v7}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_74

    .line 118
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object v6, p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    invoke-virtual {v6, v7}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->hideIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)V

    goto :goto_77

    .line 123
    :cond_74
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_77
    add-int/lit8 v5, v5, 0x1

    goto :goto_55

    .line 127
    :cond_7a
    new-instance p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    invoke-direct {p0, v4, v3, v0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    return-object p0
.end method
