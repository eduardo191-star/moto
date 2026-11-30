.class final Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;
.super Ljava/lang/Object;
.source "SafetyCenterBroadcastDispatcher.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

.field private final mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

.field private final mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/safetycenter/SafetyCenterConfigReader;Lcom/android/safetycenter/SafetyCenterRefreshTracker;Lcom/android/safetycenter/data/SafetyCenterDataManager;)V
    .registers 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mContext:Landroid/content/Context;

    .line 83
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    .line 84
    iput-object p3, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    .line 85
    iput-object p4, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    return-void
.end method

.method private static createBroadcastIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 2

    .line 303
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 p0, 0x10000000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static createBroadcastOptions()Landroid/app/BroadcastOptions;
    .registers 8

    .line 307
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v0

    .line 308
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getFgsAllowlistDuration()Ljava/time/Duration;

    move-result-object v1

    .line 310
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 313
    :try_start_c
    invoke-virtual {v1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    const-string v5, "Safety Center is requesting data from safety sources"

    const/4 v3, 0x0

    const/16 v4, 0xd0

    .line 312
    invoke-virtual/range {v0 .. v5}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_1c

    .line 318
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object v0

    :catchall_1c
    move-exception v0

    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 319
    throw v0
.end method

.method private static createExplicitEnabledChangedIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 2

    .line 275
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createImplicitEnabledChangedIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static createImplicitEnabledChangedIntent()Landroid/content/Intent;
    .registers 1

    .line 279
    const-string v0, "android.safetycenter.action.SAFETY_CENTER_ENABLED_CHANGED"

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createBroadcastIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private static createRefreshIntent(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;)Landroid/content/Intent;
    .registers 7

    const/4 v0, 0x0

    .line 287
    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 288
    invoke-static {p0}, Lcom/android/safetycenter/RefreshReasons;->toRefreshRequestType(I)I

    move-result v0

    .line 289
    const-string v1, "android.safetycenter.action.REFRESH_SAFETY_SOURCES"

    .line 290
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createBroadcastIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.safetycenter.extra.REFRESH_SAFETY_SOURCES_REQUEST_TYPE"

    .line 291
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.safetycenter.extra.REFRESH_SAFETY_SOURCE_IDS"

    .line 292
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "android.safetycenter.extra.REFRESH_SAFETY_SOURCES_BROADCAST_ID"

    .line 293
    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 294
    invoke-virtual {p2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 295
    invoke-static {p0}, Lcom/android/safetycenter/RefreshReasons;->isBackgroundRefresh(I)Z

    move-result p0

    if-nez p0, :cond_36

    const/16 p0, 0x20

    .line 297
    invoke-virtual {p1, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :cond_36
    return-object p1
.end method

.method private doesBroadcastResolve(Landroid/content/Intent;Landroid/os/UserHandle;)Z
    .registers 4

    .line 270
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p2

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    .line 269
    invoke-static {p1, v0, p2, p0}, Lcom/android/permission/util/PackageUtils;->queryUnfilteredBroadcastReceiversAsUser(Landroid/content/Intent;IILandroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 271
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static getRefreshDeniedSourceIds(I)Ljava/util/Set;
    .registers 1

    .line 325
    invoke-static {p0}, Lcom/android/safetycenter/RefreshReasons;->isBackgroundRefresh(I)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 326
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getBackgroundRefreshDeniedSourceIds()Landroid/util/ArraySet;

    move-result-object p0

    return-object p0

    .line 328
    :cond_b
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method private getSourceIdsForRefreshReason(ILjava/util/List;Ljava/util/List;I)Ljava/util/List;
    .registers 10

    const/16 v0, 0x64

    if-eq p1, v0, :cond_5

    return-object p2

    .line 390
    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 393
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getOverrideRefreshOnPageOpenSourceIds()Landroid/util/ArraySet;

    move-result-object v0

    const/4 v1, 0x0

    .line 395
    :goto_f
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_39

    .line 396
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 397
    invoke-interface {p3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_33

    .line 398
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_33

    iget-object v3, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterDataManager:Lcom/android/safetycenter/data/SafetyCenterDataManager;

    .line 400
    invoke-static {v2, p4}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v4

    .line 399
    invoke-virtual {v3, v4}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getSafetySourceDataInternal(Lcom/android/safetycenter/SafetySourceKey;)Landroid/safetycenter/SafetySourceData;

    move-result-object v3

    if-nez v3, :cond_36

    .line 402
    :cond_33
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 406
    :cond_39
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getUserIdsToSourceIds(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;Lcom/android/safetycenter/UserProfileGroup;I)Landroid/util/SparseArray;
    .registers 13

    .line 349
    new-instance v0, Landroid/util/SparseArray;

    .line 350
    invoke-virtual {p2}, Lcom/android/safetycenter/UserProfileGroup;->getNumRunningProfiles()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 352
    :goto_b
    sget-object v3, Lcom/android/safetycenter/UserProfileGroup$ProfileType;->ALL_PROFILE_TYPES:[I

    array-length v4, v3

    if-ge v2, v4, :cond_39

    .line 354
    aget v3, v3, v2

    .line 355
    invoke-virtual {p2, v3}, Lcom/android/safetycenter/UserProfileGroup;->getRunningProfilesOfType(I)[I

    move-result-object v4

    move v5, v1

    .line 356
    :goto_17
    array-length v6, v4

    if-ge v5, v6, :cond_36

    .line 360
    invoke-virtual {p1, v3}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->getSourceIdsForProfileType(I)Ljava/util/List;

    move-result-object v6

    .line 361
    invoke-virtual {p1, v3}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->getSourceIdsOnPageOpenForProfileType(I)Ljava/util/List;

    move-result-object v7

    aget v8, v4, v5

    .line 358
    invoke-direct {p0, p3, v6, v7, v8}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->getSourceIdsForRefreshReason(ILjava/util/List;Ljava/util/List;I)Ljava/util/List;

    move-result-object v6

    .line 364
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_33

    .line 365
    aget v7, v4, v5

    invoke-virtual {v0, v7, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_33
    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_39
    return-object v0
.end method

.method private sendBroadcast(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/BroadcastOptions;)V
    .registers 7

    .line 256
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 258
    :try_start_4
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mContext:Landroid/content/Context;

    if-nez p4, :cond_a

    const/4 p4, 0x0

    goto :goto_e

    .line 262
    :cond_a
    invoke-virtual {p4}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p4

    .line 258
    :goto_e
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_15

    .line 264
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_15
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 265
    throw p0
.end method

.method private sendBroadcastIfResolves(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/app/BroadcastOptions;)Z
    .registers 8

    .line 231
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->doesBroadcastResolve(Landroid/content/Intent;Landroid/os/UserHandle;)Z

    move-result v0

    const-string v1, ", and user id: "

    const-string v2, "SafetyCenterBroadcastDi"

    if-nez v0, :cond_2b

    .line 232
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "No receiver for intent targeting: "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 235
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 232
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 240
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Found receiver for intent targeting: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 243
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 240
    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    const-string v0, "android.permission.SEND_SAFETY_CENTER_UPDATE"

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendBroadcast(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/BroadcastOptions;)V

    const/4 p0, 0x1

    return p0
.end method

.method private sendEnabledChangedBroadcast(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;Landroid/app/BroadcastOptions;Ljava/util/List;)V
    .registers 10

    .line 208
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createExplicitEnabledChangedIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 210
    :goto_a
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_34

    .line 211
    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/safetycenter/UserProfileGroup;

    const/16 v4, 0x1f4

    .line 213
    invoke-direct {p0, p1, v3, v4}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->getUserIdsToSourceIds(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;Lcom/android/safetycenter/UserProfileGroup;I)Landroid/util/SparseArray;

    move-result-object v3

    move v4, v1

    .line 221
    :goto_1d
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_31

    .line 222
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    .line 224
    invoke-static {v5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    invoke-direct {p0, v0, v5, p2}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendBroadcastIfResolves(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/app/BroadcastOptions;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_34
    return-void
.end method

.method private sendRefreshSafetySourcesBroadcast(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;Landroid/app/BroadcastOptions;ILcom/android/safetycenter/UserProfileGroup;Ljava/lang/String;Ljava/util/List;)Z
    .registers 14

    .line 139
    invoke-virtual {p1}, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-static {p3}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->getRefreshDeniedSourceIds(I)Ljava/util/Set;

    move-result-object v1

    .line 142
    invoke-direct {p0, p1, p4, p3}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->getUserIdsToSourceIds(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;Lcom/android/safetycenter/UserProfileGroup;I)Landroid/util/SparseArray;

    move-result-object p1

    const/4 p4, 0x0

    move v2, p4

    .line 144
    :goto_e
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge p4, v3, :cond_56

    .line 145
    invoke-virtual {p1, p4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    .line 146
    invoke-virtual {p1, p4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 148
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2d

    .line 149
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 150
    invoke-interface {v5, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    move-object v4, v5

    :cond_2d
    if-eqz p6, :cond_38

    .line 154
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 155
    invoke-interface {v5, p6}, Ljava/util/List;->retainAll(Ljava/util/Collection;)Z

    move-object v4, v5

    .line 158
    :cond_38
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3f

    goto :goto_53

    .line 162
    :cond_3f
    invoke-static {p3, v0, v4, p5}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createRefreshIntent(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 164
    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v6

    invoke-direct {p0, v5, v6, p2}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendBroadcastIfResolves(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/app/BroadcastOptions;)Z

    move-result v5

    if-eqz v5, :cond_52

    .line 166
    iget-object v6, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-virtual {v6, p5, v4, v3}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->reportSourceRefreshesInFlight(Ljava/lang/String;Ljava/util/List;I)V

    :cond_52
    or-int/2addr v2, v5

    :goto_53
    add-int/lit8 p4, p4, 0x1

    goto :goto_e

    :cond_56
    return v2
.end method


# virtual methods
.method sendEnabledChanged()V
    .registers 6

    .line 185
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getBroadcasts()Ljava/util/List;

    move-result-object v0

    .line 186
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createBroadcastOptions()Landroid/app/BroadcastOptions;

    move-result-object v1

    .line 187
    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mContext:Landroid/content/Context;

    .line 188
    invoke-static {v2}, Lcom/android/safetycenter/UserProfileGroup;->getAllUserProfileGroups(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    .line 190
    :goto_11
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_23

    .line 191
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;

    .line 193
    invoke-direct {p0, v4, v1, v2}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendEnabledChangedBroadcast(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;Landroid/app/BroadcastOptions;Ljava/util/List;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 196
    :cond_23
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createImplicitEnabledChangedIntent()Landroid/content/Intent;

    move-result-object v0

    .line 197
    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    const-string v2, "android.permission.READ_SAFETY_CENTER_STATUS"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendBroadcast(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/BroadcastOptions;)V

    return-void
.end method

.method sendRefreshSafetySources(ILcom/android/safetycenter/UserProfileGroup;Ljava/util/List;)Ljava/lang/String;
    .registers 14

    .line 102
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterConfigReader:Lcom/android/safetycenter/SafetyCenterConfigReader;

    invoke-virtual {v0}, Lcom/android/safetycenter/SafetyCenterConfigReader;->getBroadcasts()Ljava/util/List;

    move-result-object v0

    .line 103
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->createBroadcastOptions()Landroid/app/BroadcastOptions;

    move-result-object v3

    .line 105
    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    .line 106
    invoke-virtual {v1, p1, p2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->reportRefreshInProgress(ILcom/android/safetycenter/UserProfileGroup;)Ljava/lang/String;

    move-result-object v6

    const/4 v1, 0x0

    move v8, v1

    move v9, v8

    .line 110
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v8, v1, :cond_2d

    .line 111
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    move-object v7, p3

    .line 114
    invoke-direct/range {v1 .. v7}, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->sendRefreshSafetySourcesBroadcast(Lcom/android/safetycenter/SafetyCenterConfigReader$Broadcast;Landroid/app/BroadcastOptions;ILcom/android/safetycenter/UserProfileGroup;Ljava/lang/String;Ljava/util/List;)Z

    move-result p0

    or-int/2addr v9, p0

    add-int/lit8 v8, v8, 0x1

    move-object p0, v1

    goto :goto_13

    :cond_2d
    move-object v1, p0

    if-nez v9, :cond_37

    .line 124
    iget-object p0, v1, Lcom/android/safetycenter/SafetyCenterBroadcastDispatcher;->mSafetyCenterRefreshTracker:Lcom/android/safetycenter/SafetyCenterRefreshTracker;

    invoke-virtual {p0, v6}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->clearRefresh(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :cond_37
    return-object v6
.end method
