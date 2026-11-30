.class public Lcom/android/server/adservices/UserInstanceManager;
.super Ljava/lang/Object;
.source "UserInstanceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;
    }
.end annotation


# instance fields
.field private final mAdServicesBaseDir:Ljava/lang/String;

.field private final mAppConsentManagerMapLocked:Landroid/util/SparseArray;

.field private final mBlockedTopicsManagerMapLocked:Landroid/util/SparseArray;

.field private final mConsentManagerMapLocked:Landroid/util/SparseArray;

.field private final mLock:Ljava/lang/Object;

.field private final mRollbackHandlingManagerMapLocked:Landroid/util/SparseArray;

.field private final mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;


# direct methods
.method constructor <init>(Lcom/android/server/adservices/data/topics/TopicsDao;Ljava/lang/String;)V
    .registers 5

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mLock:Ljava/lang/Object;

    .line 47
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    .line 50
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mAppConsentManagerMapLocked:Landroid/util/SparseArray;

    .line 53
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mBlockedTopicsManagerMapLocked:Landroid/util/SparseArray;

    .line 58
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mRollbackHandlingManagerMapLocked:Landroid/util/SparseArray;

    .line 67
    iput-object p1, p0, Lcom/android/server/adservices/UserInstanceManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    .line 68
    iput-object p2, p0, Lcom/android/server/adservices/UserInstanceManager;->mAdServicesBaseDir:Ljava/lang/String;

    return-void
.end method

.method private dumpPerUserManagers(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 9

    .line 160
    iget-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 161
    :try_start_3
    new-instance v1, Landroid/util/SparseArray;

    iget-object v2, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/SparseArray;-><init>(I)V

    const/4 v2, 0x0

    move v3, v2

    .line 162
    :goto_10
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_32

    .line 163
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-direct {p0, v1, v4}, Lcom/android/server/adservices/UserInstanceManager;->getPerUserDumpHelperForUser(Landroid/util/SparseArray;I)Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    .line 165
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/adservices/consent/ConsentManager;

    iput-object v5, v4, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->consentMgr:Lcom/android/server/adservices/consent/ConsentManager;

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :catchall_2f
    move-exception p0

    goto/16 :goto_dc

    :cond_32
    move v3, v2

    .line 167
    :goto_33
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mAppConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_52

    .line 168
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mAppConsentManagerMapLocked:Landroid/util/SparseArray;

    .line 169
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 168
    invoke-direct {p0, v1, v4}, Lcom/android/server/adservices/UserInstanceManager;->getPerUserDumpHelperForUser(Landroid/util/SparseArray;I)Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/adservices/UserInstanceManager;->mAppConsentManagerMapLocked:Landroid/util/SparseArray;

    .line 171
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/adservices/consent/AppConsentManager;

    iput-object v5, v4, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->appConsentMgr:Lcom/android/server/adservices/consent/AppConsentManager;

    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_52
    move v3, v2

    .line 173
    :goto_53
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mRollbackHandlingManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_72

    .line 174
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mRollbackHandlingManagerMapLocked:Landroid/util/SparseArray;

    .line 176
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 174
    invoke-direct {p0, v1, v4}, Lcom/android/server/adservices/UserInstanceManager;->getPerUserDumpHelperForUser(Landroid/util/SparseArray;I)Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/adservices/UserInstanceManager;->mRollbackHandlingManagerMapLocked:Landroid/util/SparseArray;

    .line 178
    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    iput-object v5, v4, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->rollbackHandlingMgr:Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    add-int/lit8 v3, v3, 0x1

    goto :goto_53

    .line 180
    :cond_72
    monitor-exit v0
    :try_end_73
    .catchall {:try_start_3 .. :try_end_73} :catchall_2f

    .line 181
    const-class v3, Lcom/android/server/adservices/UserInstanceManager;

    monitor-enter v3

    move v0, v2

    .line 182
    :goto_77
    :try_start_77
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mBlockedTopicsManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v0, v4, :cond_98

    .line 183
    iget-object v4, p0, Lcom/android/server/adservices/UserInstanceManager;->mBlockedTopicsManagerMapLocked:Landroid/util/SparseArray;

    .line 184
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 183
    invoke-direct {p0, v1, v4}, Lcom/android/server/adservices/UserInstanceManager;->getPerUserDumpHelperForUser(Landroid/util/SparseArray;I)Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/adservices/UserInstanceManager;->mBlockedTopicsManagerMapLocked:Landroid/util/SparseArray;

    .line 186
    invoke-virtual {v5, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/adservices/BlockedTopicsManager;

    iput-object v5, v4, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->blockedTopicsMgr:Lcom/android/server/adservices/BlockedTopicsManager;

    add-int/lit8 v0, v0, 0x1

    goto :goto_77

    :catchall_96
    move-exception p0

    goto :goto_da

    .line 188
    :cond_98
    monitor-exit v3
    :try_end_99
    .catchall {:try_start_77 .. :try_end_99} :catchall_96

    .line 190
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result p0

    if-nez p0, :cond_a9

    .line 192
    const-string p0, "%sno per-user data yet\n"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    return-void

    .line 194
    :cond_a9
    const-string v0, "%s%d users:\n"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_c7
    if-ge v2, p0, :cond_d9

    .line 197
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-virtual {v0, p1, p2, v2, v3}, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;->dump(Ljava/io/PrintWriter;Ljava/lang/String;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c7

    :cond_d9
    return-void

    .line 188
    :goto_da
    :try_start_da
    monitor-exit v3
    :try_end_db
    .catchall {:try_start_da .. :try_end_db} :catchall_96

    throw p0

    .line 180
    :goto_dc
    :try_start_dc
    monitor-exit v0
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_2f

    throw p0
.end method

.method private getPerUserDumpHelperForUser(Landroid/util/SparseArray;I)Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;
    .registers 4

    .line 204
    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;

    if-nez p0, :cond_11

    .line 206
    new-instance p0, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/adservices/UserInstanceManager$PerUserDumpHelper;-><init>(Lcom/android/server/adservices/UserInstanceManager-IA;)V

    .line 207
    invoke-virtual {p1, p2, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_11
    return-object p0
.end method


# virtual methods
.method deleteUserInstance(I)V
    .registers 7

    .line 131
    iget-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_3
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/adservices/consent/ConsentManager;

    if-eqz v1, :cond_59

    .line 134
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/android/server/adservices/UserInstanceManager;->mAdServicesBaseDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 135
    new-array v4, v3, [Ljava/lang/String;

    invoke-static {v2, v4}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v4

    .line 136
    new-array v3, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v4, v3}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v3

    if-eqz v3, :cond_54

    .line 137
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/android/server/adservices/consent/ConsentManager;->deleteUserDirectory(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_54

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to delete "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/adservices/LogUtil;->e(Ljava/lang/String;)I

    goto :goto_54

    :catchall_52
    move-exception p0

    goto :goto_60

    .line 141
    :cond_54
    :goto_54
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 145
    :cond_59
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    invoke-virtual {p0, p1}, Lcom/android/server/adservices/data/topics/TopicsDao;->clearAllBlockedTopicsOfUser(I)V

    .line 146
    monitor-exit v0

    return-void

    :goto_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_3 .. :try_end_61} :catchall_52

    throw p0
.end method

.method dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 150
    const-string v0, "UserInstanceManager"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mAdServicesBaseDir:Ljava/lang/String;

    const-string v1, "  "

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%smAdServicesBaseDir: %s\n"

    invoke-virtual {p1, v2, v0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 153
    invoke-direct {p0, p1, v1}, Lcom/android/server/adservices/UserInstanceManager;->dumpPerUserManagers(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 154
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    invoke-virtual {p0, p1, v1, p2}, Lcom/android/server/adservices/data/topics/TopicsDao;->dump(Ljava/io/PrintWriter;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method getOrCreateUserAppConsentManagerInstance(I)Lcom/android/server/adservices/consent/AppConsentManager;
    .registers 4

    .line 84
    iget-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 85
    :try_start_3
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mAppConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/adservices/consent/AppConsentManager;

    if-nez v1, :cond_1b

    .line 87
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mAdServicesBaseDir:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/android/server/adservices/consent/AppConsentManager;->createAppConsentManager(Ljava/lang/String;I)Lcom/android/server/adservices/consent/AppConsentManager;

    move-result-object v1

    .line 88
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager;->mAppConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1b

    :catchall_19
    move-exception p0

    goto :goto_1d

    .line 90
    :cond_1b
    :goto_1b
    monitor-exit v0

    return-object v1

    .line 91
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p0
.end method

.method getOrCreateUserBlockedTopicsManagerInstance(I)Lcom/android/server/adservices/BlockedTopicsManager;
    .registers 5

    .line 95
    const-class v0, Lcom/android/server/adservices/UserInstanceManager;

    monitor-enter v0

    .line 96
    :try_start_3
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mBlockedTopicsManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/adservices/BlockedTopicsManager;

    if-nez v1, :cond_1c

    .line 98
    new-instance v1, Lcom/android/server/adservices/BlockedTopicsManager;

    iget-object v2, p0, Lcom/android/server/adservices/UserInstanceManager;->mTopicsDao:Lcom/android/server/adservices/data/topics/TopicsDao;

    invoke-direct {v1, v2, p1}, Lcom/android/server/adservices/BlockedTopicsManager;-><init>(Lcom/android/server/adservices/data/topics/TopicsDao;I)V

    .line 99
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager;->mBlockedTopicsManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1c

    :catchall_1a
    move-exception p0

    goto :goto_1e

    .line 101
    :cond_1c
    :goto_1c
    monitor-exit v0

    return-object v1

    .line 102
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1a

    throw p0
.end method

.method getOrCreateUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;
    .registers 4

    .line 72
    iget-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 73
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/adservices/UserInstanceManager;->getUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object v1

    if-nez v1, :cond_17

    .line 75
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mAdServicesBaseDir:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/android/server/adservices/consent/ConsentManager;->createConsentManager(Ljava/lang/String;I)Lcom/android/server/adservices/consent/ConsentManager;

    move-result-object v1

    .line 76
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_17

    :catchall_15
    move-exception p0

    goto :goto_19

    .line 78
    :cond_17
    :goto_17
    monitor-exit v0

    return-object v1

    .line 79
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_15

    throw p0
.end method

.method getOrCreateUserRollbackHandlingManagerInstance(II)Lcom/android/server/adservices/rollback/RollbackHandlingManager;
    .registers 5

    .line 107
    iget-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 108
    :try_start_3
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mRollbackHandlingManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    if-nez v1, :cond_1b

    .line 110
    iget-object v1, p0, Lcom/android/server/adservices/UserInstanceManager;->mAdServicesBaseDir:Ljava/lang/String;

    .line 111
    invoke-static {v1, p1, p2}, Lcom/android/server/adservices/rollback/RollbackHandlingManager;->createRollbackHandlingManager(Ljava/lang/String;II)Lcom/android/server/adservices/rollback/RollbackHandlingManager;

    move-result-object v1

    .line 113
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager;->mRollbackHandlingManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1b

    :catchall_19
    move-exception p0

    goto :goto_1d

    .line 115
    :cond_1b
    :goto_1b
    monitor-exit v0

    return-object v1

    .line 116
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_19

    throw p0
.end method

.method getUserConsentManagerInstance(I)Lcom/android/server/adservices/consent/ConsentManager;
    .registers 3

    .line 121
    iget-object v0, p0, Lcom/android/server/adservices/UserInstanceManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_3
    iget-object p0, p0, Lcom/android/server/adservices/UserInstanceManager;->mConsentManagerMapLocked:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/adservices/consent/ConsentManager;

    monitor-exit v0

    return-object p0

    :catchall_d
    move-exception p0

    .line 123
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method
