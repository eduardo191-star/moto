.class final Lcom/android/safetycenter/data/SafetyCenterIssueRepository;
.super Ljava/lang/Object;
.source "SafetyCenterIssueRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;
    }
.end annotation


# static fields
.field private static final EMPTY_DEDUP_INFO:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

.field private static final SAFETY_SOURCE_ISSUES_INFO_BY_SEVERITY_DESCENDING:Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

.field private final mSafetyCenterIssueDeduplicator:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;

.field private final mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

.field private final mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

.field private final mUserIdToDedupInfo:Landroid/util/SparseArray;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 59
    new-instance v0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;-><init>(Lcom/android/safetycenter/data/SafetyCenterIssueRepository-IA;)V

    sput-object v0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->SAFETY_SOURCE_ISSUES_INFO_BY_SEVERITY_DESCENDING:Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;

    .line 62
    new-instance v0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    .line 63
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-direct {v0, v1, v1, v2, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    sput-object v0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->EMPTY_DEDUP_INFO:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/data/SafetySourceDataRepository;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;)V
    .registers 7

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    .line 79
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mContext:Landroid/content/Context;

    .line 80
    iput-object p2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    .line 81
    iput-object p3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 82
    iput-object p4, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 83
    iput-object p5, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetyCenterIssueDeduplicator:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;

    return-void
.end method

.method private addSafetySourceIssuesInfo(Ljava/util/List;Landroid/safetycenter/config/SafetySource;Landroid/safetycenter/config/SafetySourcesGroup;I)V
    .registers 8

    .line 231
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p4}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v0

    .line 232
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetySourceDataRepository:Lcom/android/safetycenter/data/SafetySourceDataRepository;

    invoke-virtual {p0, v0}, Lcom/android/safetycenter/data/SafetySourceDataRepository;->getSafetySourceData(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_2d

    .line 238
    :cond_11
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    .line 239
    :goto_16
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2d

    .line 240
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/safetycenter/SafetySourceIssue;

    .line 242
    new-instance v2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    invoke-direct {v2, v1, p2, p3, p4}, Lcom/android/safetycenter/SafetySourceIssueInfo;-><init>(Landroid/safetycenter/SafetySourceIssue;Landroid/safetycenter/config/SafetySource;Landroid/safetycenter/config/SafetySourcesGroup;I)V

    .line 245
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_2d
    :goto_2d
    return-void
.end method

.method private addSafetySourceIssuesInfo(Ljava/util/List;Landroid/safetycenter/config/SafetySourcesGroup;II)V
    .registers 9

    .line 211
    invoke-virtual {p2}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 212
    :goto_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 213
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/config/SafetySource;

    .line 215
    invoke-static {v2}, Lcom/android/safetycenter/SafetySources;->isExternal(Landroid/safetycenter/config/SafetySource;)Z

    move-result v3

    if-nez v3, :cond_18

    goto :goto_22

    .line 218
    :cond_18
    invoke-static {v2, p4}, Lcom/android/safetycenter/SafetySources;->supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_22

    .line 222
    :cond_1f
    invoke-direct {p0, p1, v2, p2, p3}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->addSafetySourceIssuesInfo(Ljava/util/List;Landroid/safetycenter/config/SafetySource;Landroid/safetycenter/config/SafetySourcesGroup;I)V

    :goto_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_25
    return-void
.end method

.method private filterOutHiddenIssues(Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 181
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 182
    :goto_6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_24

    .line 183
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 184
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetyCenterIssueDismissalRepository:Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;

    .line 185
    invoke-virtual {v2}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v4

    .line 184
    invoke-virtual {v3, v4}, Lcom/android/safetycenter/data/SafetyCenterIssueDismissalRepository;->isIssueHidden(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Z

    move-result v3

    if-nez v3, :cond_21

    .line 186
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_24
    return-object v0
.end method

.method private getAllStoredIssuesFromRawSourceData(II)Ljava/util/List;
    .registers 7

    .line 194
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 196
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 197
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getSafetySourcesGroups()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    .line 198
    :goto_c
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1e

    .line 200
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/safetycenter/config/SafetySourcesGroup;

    .line 199
    invoke-direct {p0, v0, v3, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->addSafetySourceIssuesInfo(Ljava/util/List;Landroid/safetycenter/config/SafetySourcesGroup;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_1e
    return-object v0
.end method

.method private getIssuesFor(Lcom/android/safetycenter/UserProfileGroup;)Ljava/util/List;
    .registers 5

    .line 254
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 256
    invoke-virtual {p1}, Lcom/android/safetycenter/UserProfileGroup;->getAllRunningProfilesUserIds()[I

    move-result-object p1

    const/4 v1, 0x0

    .line 257
    :goto_a
    array-length v2, p1

    if-ge v1, v2, :cond_19

    .line 258
    aget v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getIssuesForUser(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_19
    return-object v0
.end method

.method private produceDedupInfo(Ljava/util/List;)Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;
    .registers 4

    .line 104
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 105
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mSafetyCenterIssueDeduplicator:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;

    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator;->deduplicateIssues(Ljava/util/List;)Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    move-result-object p0

    return-object p0

    .line 107
    :cond_d
    new-instance p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-direct {p0, p1, v0, v1, v1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;)V

    return-object p0
.end method

.method private updateIssues(II)V
    .registers 4

    .line 96
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getAllStoredIssuesFromRawSourceData(II)Ljava/util/List;

    move-result-object p2

    .line 98
    sget-object v0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->SAFETY_SOURCE_ISSUES_INFO_BY_SEVERITY_DESCENDING:Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;

    invoke-interface {p2, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 100
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    invoke-direct {p0, p2}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->produceDedupInfo(Ljava/util/List;)Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method clear()V
    .registers 1

    .line 291
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method clearForUser(I)V
    .registers 2

    .line 296
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->delete(I)V

    return-void
.end method

.method countLoggableIssuesFor(Lcom/android/safetycenter/UserProfileGroup;)I
    .registers 4

    .line 133
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getIssuesFor(Lcom/android/safetycenter/UserProfileGroup;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    move v0, p1

    .line 135
    :goto_6
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_21

    .line 136
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/safetycenter/SafetySourceIssueInfo;

    .line 137
    invoke-virtual {v1}, Lcom/android/safetycenter/SafetySourceIssueInfo;->getSafetySource()Landroid/safetycenter/config/SafetySource;

    move-result-object v1

    invoke-static {v1}, Lcom/android/safetycenter/SafetySources;->isLoggable(Landroid/safetycenter/config/SafetySource;)Z

    move-result v1

    if-eqz v1, :cond_1e

    add-int/lit8 v0, v0, 0x1

    :cond_1e
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_21
    return v0
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 280
    const-string v0, "ISSUE REPOSITORY"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 281
    :goto_6
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_42

    .line 282
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 283
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\tUSER ID="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 284
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\tDEDUPLICATION INFO="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 286
    :cond_42
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method getGroupMappingFor(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;
    .registers 4

    .line 155
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    .line 156
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v0

    sget-object v1, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->EMPTY_DEDUP_INFO:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    .line 157
    invoke-virtual {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->getIssueToGroupMapping()Ljava/util/Map;

    move-result-object p0

    .line 158
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method getIssuesDedupedSortedDescFor(Lcom/android/safetycenter/UserProfileGroup;)Ljava/util/List;
    .registers 2

    .line 120
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->getIssuesFor(Lcom/android/safetycenter/UserProfileGroup;)Ljava/util/List;

    move-result-object p0

    .line 121
    sget-object p1, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->SAFETY_SOURCE_ISSUES_INFO_BY_SEVERITY_DESCENDING:Lcom/android/safetycenter/data/SafetyCenterIssueRepository$SafetySourceIssuesInfoBySeverityDescending;

    invoke-interface {p0, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p0
.end method

.method getIssuesForUser(I)Ljava/util/List;
    .registers 4

    .line 146
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    sget-object v1, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->EMPTY_DEDUP_INFO:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    .line 147
    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    invoke-virtual {p1}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->getDeduplicatedIssues()Ljava/util/List;

    move-result-object p1

    .line 146
    invoke-direct {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->filterOutHiddenIssues(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method getLatestDuplicates(I)Ljava/util/List;
    .registers 3

    .line 170
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    sget-object v0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->EMPTY_DEDUP_INFO:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    invoke-virtual {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->getFilteredOutDuplicateIssues()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method getSafetySourceIdsForIssue(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;)Ljava/util/Set;
    .registers 4

    .line 174
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mUserIdToDedupInfo:Landroid/util/SparseArray;

    .line 175
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v0

    sget-object v1, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->EMPTY_DEDUP_INFO:Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;

    .line 176
    invoke-virtual {p0}, Lcom/android/safetycenter/data/SafetyCenterIssueDeduplicator$DeduplicationInfo;->getIssueToSafetySourceIdsMapping()Ljava/util/Map;

    move-result-object p0

    .line 177
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method updateIssues(I)V
    .registers 3

    .line 91
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/safetycenter/data/SafetyCenterIssueRepository;->updateIssues(II)V

    return-void
.end method
