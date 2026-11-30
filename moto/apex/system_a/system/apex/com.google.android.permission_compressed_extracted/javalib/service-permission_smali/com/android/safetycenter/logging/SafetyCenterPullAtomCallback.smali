.class public final Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;
.super Ljava/lang/Object;
.source "SafetyCenterPullAtomCallback.java"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# instance fields
.field private final mApiLock:Lcom/android/safetycenter/ApiLock;

.field private final mContext:Landroid/content/Context;

.field private final mDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

.field private final mDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/ApiLock;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterDataFactory;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V
    .registers 6

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mContext:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mApiLock:Lcom/android/safetycenter/ApiLock;

    .line 80
    iput-object p3, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 81
    iput-object p4, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

    .line 82
    iput-object p5, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    return-void
.end method

.method private createOverallSafetyStateAtomLocked(Lcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)Landroid/util/StatsEvent;
    .registers 5

    .line 121
    iget-object v0, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mDataFactory:Lcom/android/safetycenter/SafetyCenterDataFactory;

    const-string v1, "android"

    .line 122
    invoke-virtual {v0, v1, p1, p2}, Lcom/android/safetycenter/SafetyCenterDataFactory;->assembleSafetyCenterData(Ljava/lang/String;Lcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)Landroid/safetycenter/SafetyCenterData;

    move-result-object p2

    .line 123
    invoke-virtual {p2}, Landroid/safetycenter/SafetyCenterData;->getIssues()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    .line 124
    invoke-direct {p0, p2, p1}, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->getDismissedIssuesCountLocked(Landroid/safetycenter/SafetyCenterData;Lcom/android/safetycenter/UserProfileGroup;)J

    move-result-wide p0

    .line 127
    invoke-virtual {p2}, Landroid/safetycenter/SafetyCenterData;->getStatus()Landroid/safetycenter/SafetyCenterStatus;

    move-result-object p2

    invoke-virtual {p2}, Landroid/safetycenter/SafetyCenterStatus;->getSeverityLevel()I

    move-result p2

    .line 126
    invoke-static {p2, v0, v1, p0, p1}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->createSafetyStateEvent(IJJ)Landroid/util/StatsEvent;

    move-result-object p0

    return-object p0
.end method

.method private getDismissedIssuesCountLocked(Landroid/safetycenter/SafetyCenterData;Lcom/android/safetycenter/UserProfileGroup;)J
    .registers 5

    .line 133
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 134
    invoke-virtual {p1}, Landroid/safetycenter/SafetyCenterData;->getDismissedIssues()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    int-to-long p0, p0

    return-wide p0

    .line 136
    :cond_10
    invoke-virtual {p1}, Landroid/safetycenter/SafetyCenterData;->getIssues()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    int-to-long v0, p1

    .line 137
    iget-object p0, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p0, p2}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->countLoggableIssuesFor(Lcom/android/safetycenter/UserProfileGroup;)I

    move-result p0

    int-to-long p0, p0

    sub-long/2addr p0, v0

    return-wide p0
.end method

.method private writeSafetySourceStateCollectedAtomLocked(Landroid/safetycenter/config/SafetySource;II)V
    .registers 4

    .line 174
    invoke-virtual {p1}, Landroid/safetycenter/config/SafetySource;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object p1

    .line 175
    iget-object p0, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    invoke-virtual {p0, p1, p3}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->logSafetySourceStateCollectedAutomatic(Lcom/android/safetycenter/SafetySourceKey;I)V

    return-void
.end method

.method private writeSafetySourceStateCollectedAtomsLocked(Lcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)V
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    .line 143
    :goto_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4e

    .line 144
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/config/SafetySourcesGroup;

    invoke-virtual {v2}, Landroid/safetycenter/config/SafetySourcesGroup;->getSafetySources()Ljava/util/List;

    move-result-object v2

    move v3, v0

    .line 146
    :goto_13
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_4b

    .line 147
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/safetycenter/config/SafetySource;

    .line 149
    invoke-static {v4}, Lcom/android/safetycenter/SafetySources;->isExternal(Landroid/safetycenter/config/SafetySource;)Z

    move-result v5

    if-nez v5, :cond_26

    goto :goto_48

    :cond_26
    move v5, v0

    .line 154
    :goto_27
    sget-object v6, Lcom/android/safetycenter/UserProfileGroup$ProfileType;->ALL_PROFILE_TYPES:[I

    array-length v7, v6

    if-ge v5, v7, :cond_48

    .line 156
    aget v6, v6, v5

    .line 157
    invoke-static {v4, v6}, Lcom/android/safetycenter/SafetySources;->supportsProfileType(Landroid/safetycenter/config/SafetySource;I)Z

    move-result v7

    if-nez v7, :cond_35

    goto :goto_45

    .line 161
    :cond_35
    invoke-virtual {p1, v6}, Lcom/android/safetycenter/UserProfileGroup;->getProfilesOfType(I)[I

    move-result-object v7

    move v8, v0

    .line 162
    :goto_3a
    array-length v9, v7

    if-ge v8, v9, :cond_45

    .line 163
    aget v9, v7, v8

    invoke-direct {p0, v4, v9, v6}, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->writeSafetySourceStateCollectedAtomLocked(Landroid/safetycenter/config/SafetySource;II)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_3a

    :cond_45
    :goto_45
    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_48
    :goto_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4e
    return-void
.end method


# virtual methods
.method public onPullAtom(ILjava/util/List;)I
    .registers 9

    const/16 v0, 0x27ac

    const/4 v1, 0x1

    if-eq p1, v0, :cond_1e

    .line 88
    const-string p0, "SafetyCenterPullAtom"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Attempt to pull atom: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", but only SAFETY_STATE is supported"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 91
    :cond_1e
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getSafetyCenterEnabled()Z

    move-result p1

    if-nez p1, :cond_2c

    .line 92
    const-string p0, "SafetyCenterPullAtom"

    const-string p1, "Attempt to pull SAFETY_STATE, but Safety Center is disabled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 95
    :cond_2c
    iget-object p1, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mContext:Landroid/content/Context;

    .line 96
    invoke-static {p1}, Lcom/android/safetycenter/UserProfileGroup;->getAllUserProfileGroups(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 97
    iget-object v0, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mApiLock:Lcom/android/safetycenter/ApiLock;

    monitor-enter v0

    .line 98
    :try_start_35
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getAllowStatsdLogging()Z

    move-result v2

    if-nez v2, :cond_46

    .line 99
    const-string p0, "SafetyCenterPullAtom"

    const-string p1, "Skipping pulling and writing atoms due to logging being disabled"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    monitor-exit v0

    return v1

    :catchall_44
    move-exception p0

    goto :goto_70

    .line 102
    :cond_46
    const-string v1, "SafetyCenterPullAtom"

    const-string v2, "Pulling and writing atoms\u2026"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    move v2, v1

    .line 103
    :goto_4f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_6e

    .line 104
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/safetycenter/UserProfileGroup;

    .line 105
    iget-object v4, p0, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 106
    invoke-virtual {v4}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getLoggableSafetySourcesGroups()Ljava/util/List;

    move-result-object v4

    .line 108
    invoke-direct {p0, v3, v4}, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->createOverallSafetyStateAtomLocked(Lcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)Landroid/util/StatsEvent;

    move-result-object v5

    .line 107
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    invoke-direct {p0, v3, v4}, Lcom/android/safetycenter/logging/SafetyCenterPullAtomCallback;->writeSafetySourceStateCollectedAtomsLocked(Lcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4f

    .line 114
    :cond_6e
    monitor-exit v0

    return v1

    :goto_70
    monitor-exit v0
    :try_end_71
    .catchall {:try_start_35 .. :try_end_71} :catchall_44

    throw p0
.end method
