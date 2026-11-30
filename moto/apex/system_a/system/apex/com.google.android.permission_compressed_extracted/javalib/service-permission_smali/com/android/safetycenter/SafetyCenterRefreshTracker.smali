.class public final Lcom/android/safetycenter/SafetyCenterRefreshTracker;
.super Ljava/lang/Object;
.source "SafetyCenterRefreshTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mRefreshCounter:I

.field private mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshCounter:I

    .line 67
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mContext:Landroid/content/Context;

    return-void
.end method

.method private checkRefreshInProgress(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 347
    invoke-direct {p0, p1, p2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->getRefreshInProgressWithId(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method private clearRefreshInternal()Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;
    .registers 6

    .line 320
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    const/4 v1, 0x0

    .line 321
    const-string v2, "SafetyCenterRefreshTrac"

    if-nez v0, :cond_d

    .line 322
    const-string p0, "Clear refresh called but no refresh in progress"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 326
    :cond_d
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Clearing refresh with id: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetId(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    iput-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    return-object v0
.end method

.method private getRefreshInProgressWithId(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;
    .registers 4

    .line 338
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    if-eqz p0, :cond_10

    .line 339
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetId(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_10

    :cond_f
    return-object p0

    .line 340
    :cond_10
    :goto_10
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " called with invalid refresh id: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SafetyCenterRefreshTrac"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method clearRefresh()V
    .registers 1

    .line 209
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->clearRefreshInternal()Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    return-void
.end method

.method clearRefresh(Ljava/lang/String;)V
    .registers 3

    .line 220
    const-string v0, "clearRefresh"

    invoke-direct {p0, v0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->checkRefreshInProgress(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    .line 223
    :cond_9
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->clearRefreshInternal()Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    return-void
.end method

.method clearRefreshForUser(I)V
    .registers 3

    .line 234
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    if-nez v0, :cond_c

    .line 235
    const-string p0, "SafetyCenterRefreshTrac"

    const-string p1, "Clear refresh for user called but no refresh in progress"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 238
    :cond_c
    invoke-static {v0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mclearForUser(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;I)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 239
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->clearRefreshInternal()Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    :cond_15
    return-void
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 352
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "REFRESH IN PROGRESS ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    if-eqz v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", counter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 358
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    if-eqz v0, :cond_3e

    .line 359
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\t"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 361
    :cond_3e
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public getRefreshReason()Ljava/lang/Integer;
    .registers 1

    .line 118
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    if-eqz p0, :cond_d

    .line 119
    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetReason(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method getRefreshStatus()I
    .registers 2

    .line 101
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    if-eqz v0, :cond_1b

    invoke-static {v0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$misComplete(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_1b

    .line 105
    :cond_b
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    invoke-static {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetReason(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)I

    move-result p0

    const/16 v0, 0xc8

    if-ne p0, v0, :cond_18

    const/16 p0, 0x27d8

    return p0

    :cond_18
    const/16 p0, 0x2774

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x0

    return p0
.end method

.method reportRefreshInProgress(ILcom/android/safetycenter/UserProfileGroup;)Ljava/lang/String;
    .registers 7

    .line 76
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    const-string v1, "SafetyCenterRefreshTrac"

    if-eqz v0, :cond_1d

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Replacing ongoing refresh with id: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    invoke-static {v2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetId(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshCounter:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshCounter:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 81
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Starting a new refresh with reason: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", and id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    new-instance v1, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    .line 93
    invoke-static {}, Lcom/android/safetycenter/SafetyCenterFlags;->getUntrackedSourceIds()Landroid/util/ArraySet;

    move-result-object v2

    invoke-direct {v1, v0, p1, p2, v2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;-><init>(Ljava/lang/String;ILcom/android/safetycenter/UserProfileGroup;Landroid/util/ArraySet;)V

    iput-object v1, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    return-object v0
.end method

.method public reportSourceRefreshCompleted(Ljava/lang/String;Lcom/android/safetycenter/SafetySourceKey;ZZ)Z
    .registers 23

    move-object/from16 v0, p0

    .line 160
    const-string v1, "reportSourceRefreshCompleted"

    move-object/from16 v2, p1

    .line 161
    invoke-direct {v0, v1, v2}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->getRefreshInProgressWithId(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    return v2

    :cond_e
    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v10, p4

    .line 167
    invoke-static {v1, v3, v4, v10}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mmarkSourceRefreshComplete(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;Lcom/android/safetycenter/SafetySourceKey;ZZ)Ljava/time/Duration;

    move-result-object v6

    .line 169
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetReason(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)I

    move-result v11

    .line 170
    invoke-static {v11}, Lcom/android/safetycenter/RefreshReasons;->toRefreshRequestType(I)I

    move-result v12

    if-eqz v6, :cond_39

    .line 173
    invoke-static {v4}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSystemEventResult(Z)I

    move-result v7

    .line 176
    invoke-virtual {v3}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v4

    .line 177
    invoke-virtual {v3}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v3

    iget-object v5, v0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mContext:Landroid/content/Context;

    invoke-static {v3, v5}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result v5

    int-to-long v8, v11

    move v3, v12

    .line 174
    invoke-static/range {v3 .. v10}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeSourceRefreshSystemEvent(ILjava/lang/String;ILjava/time/Duration;IJZ)V

    .line 184
    :cond_39
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$misComplete(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z

    move-result v3

    if-nez v3, :cond_40

    return v2

    .line 188
    :cond_40
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Refresh with id: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetId(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " completed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SafetyCenterRefreshTrac"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mhasAnyTrackedSourceErrors(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-static {v2}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->toSystemEventResult(Z)I

    move-result v14

    .line 193
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetDurationSinceStart(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/time/Duration;

    move-result-object v13

    int-to-long v4, v11

    .line 196
    invoke-static {v1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mhasAnyTrackedSourceDataChanged(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z

    move-result v17

    move-wide v15, v4

    .line 191
    invoke-static/range {v12 .. v17}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeWholeRefreshSystemEvent(ILjava/time/Duration;IJZ)V

    const/4 v1, 0x0

    .line 197
    iput-object v1, v0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mRefreshInProgress:Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    return v3
.end method

.method reportSourceRefreshesInFlight(Ljava/lang/String;Ljava/util/List;I)V
    .registers 5

    .line 133
    const-string v0, "reportSourceRefreshesInFlight"

    .line 134
    invoke-direct {p0, v0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->getRefreshInProgressWithId(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    move-result-object p0

    if-nez p0, :cond_9

    goto :goto_20

    :cond_9
    const/4 p1, 0x0

    .line 138
    :goto_a
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_20

    .line 139
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, p3}, Lcom/android/safetycenter/SafetySourceKey;->of(Ljava/lang/String;I)Lcom/android/safetycenter/SafetySourceKey;

    move-result-object v0

    .line 140
    invoke-static {p0, v0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mmarkSourceRefreshInFlight(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;Lcom/android/safetycenter/SafetySourceKey;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    :cond_20
    :goto_20
    return-void
.end method

.method timeoutRefresh(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 15

    .line 256
    const-string v0, "timeoutRefresh"

    invoke-direct {p0, v0, p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->checkRefreshInProgress(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return-object v0

    .line 260
    :cond_a
    invoke-direct {p0}, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->clearRefreshInternal()Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;

    move-result-object p1

    if-eqz p1, :cond_b5

    .line 262
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$misComplete(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto/16 :goto_b5

    .line 266
    :cond_18
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetSourceRefreshesInFlight(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Landroid/util/ArraySet;

    move-result-object v0

    .line 267
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetReason(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)I

    move-result v1

    .line 268
    invoke-static {v1}, Lcom/android/safetycenter/RefreshReasons;->toRefreshRequestType(I)I

    move-result v2

    .line 270
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Timeout after "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 273
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetDurationSinceStart(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/time/Duration;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " for refresh with reason: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", and id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetId(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 270
    const-string v10, "SafetyCenterRefreshTrac"

    invoke-static {v10, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    move v11, v3

    .line 279
    :goto_51
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v3

    if-ge v11, v3, :cond_a8

    .line 280
    invoke-virtual {v0, v11}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/android/safetycenter/SafetySourceKey;

    .line 281
    invoke-static {p1, v12}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetDurationSinceSourceStart(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;Lcom/android/safetycenter/SafetySourceKey;)Ljava/time/Duration;

    move-result-object v5

    if-eqz v5, :cond_78

    .line 285
    invoke-virtual {v12}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v3

    .line 286
    invoke-virtual {v12}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v4

    iget-object v6, p0, Lcom/android/safetycenter/SafetyCenterRefreshTracker;->mContext:Landroid/content/Context;

    invoke-static {v4, v6}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result v4

    int-to-long v7, v1

    const/4 v9, 0x0

    const/4 v6, 0x2

    .line 283
    invoke-static/range {v2 .. v9}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeSourceRefreshSystemEvent(ILjava/lang/String;ILjava/time/Duration;IJZ)V

    .line 293
    :cond_78
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Refresh with id: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 296
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetId(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " timed out for tracked source id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    invoke-virtual {v12}, Lcom/android/safetycenter/SafetySourceKey;->getSourceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", and user id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 300
    invoke-virtual {v12}, Lcom/android/safetycenter/SafetySourceKey;->getUserId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 293
    invoke-static {v10, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v11, v11, 0x1

    goto :goto_51

    .line 305
    :cond_a8
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mgetDurationSinceStart(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Ljava/time/Duration;

    move-result-object v3

    int-to-long v5, v1

    .line 308
    invoke-static {p1}, Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;->-$$Nest$mhasAnyTrackedSourceDataChanged(Lcom/android/safetycenter/SafetyCenterRefreshTracker$RefreshInProgress;)Z

    move-result v7

    const/4 v4, 0x2

    .line 303
    invoke-static/range {v2 .. v7}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeWholeRefreshSystemEvent(ILjava/time/Duration;IJZ)V

    :cond_b5
    :goto_b5
    return-object v0
.end method
