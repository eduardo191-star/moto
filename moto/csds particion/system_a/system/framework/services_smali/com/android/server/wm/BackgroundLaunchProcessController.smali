.class Lcom/android/server/wm/BackgroundLaunchProcessController;
.super Ljava/lang/Object;
.source "BackgroundLaunchProcessController.java"


# static fields
.field private static final DEFAULT_RESCIND_BAL_FG_PRIVILEGES_BOUND_SERVICE:J = 0xf8fa52eL

.field private static final TAG:Ljava/lang/String; = "ActivityTaskManager"


# instance fields
.field private final mBackgroundActivityStartCallback:Lcom/android/server/wm/BackgroundActivityStartCallback;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mBackgroundStartPrivileges:Landroid/util/ArrayMap;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/Binder;",
            "Landroid/app/BackgroundStartPrivileges;",
            ">;"
        }
    .end annotation
.end field

.field private mBalOptInBoundClientUids:Landroid/util/IntArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation
.end field

.field private final mUidHasActiveVisibleNotPinnedWindowPredicate:Ljava/util/function/IntPredicate;

.field private final mUidHasActiveVisibleWindowPredicate:Ljava/util/function/IntPredicate;


# direct methods
.method constructor <init>(Ljava/util/function/IntPredicate;Ljava/util/function/IntPredicate;Lcom/android/server/wm/BackgroundActivityStartCallback;)V
    .registers 4
    .param p1, "uidHasActiveVisibleWindowPredicate"    # Ljava/util/function/IntPredicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uidHasActiveVisibleNotPinnedWindowPredicate"    # Ljava/util/function/IntPredicate;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "callback"    # Lcom/android/server/wm/BackgroundActivityStartCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mUidHasActiveVisibleWindowPredicate:Ljava/util/function/IntPredicate;

    .line 100
    iput-object p2, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mUidHasActiveVisibleNotPinnedWindowPredicate:Ljava/util/function/IntPredicate;

    .line 101
    iput-object p3, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundActivityStartCallback:Lcom/android/server/wm/BackgroundActivityStartCallback;

    .line 102
    return-void
.end method

.method private getOriginatingTokensThatAllowBal()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 210
    .local v0, "originatingTokens":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    iget-object v1, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .local v1, "i":I
    :goto_b
    add-int/lit8 v2, v1, -0x1

    .end local v1    # "i":I
    .local v2, "i":I
    if-lez v1, :cond_26

    .line 211
    iget-object v1, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    .line 212
    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/BackgroundStartPrivileges;

    .line 213
    .local v1, "privilege":Landroid/app/BackgroundStartPrivileges;
    invoke-virtual {v1}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundActivityStarts()Z

    move-result v3

    if-eqz v3, :cond_24

    .line 214
    invoke-virtual {v1}, Landroid/app/BackgroundStartPrivileges;->getOriginatingToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    .end local v1    # "privilege":Landroid/app/BackgroundStartPrivileges;
    :cond_24
    move v1, v2

    goto :goto_b

    .line 210
    :cond_26
    nop

    .line 217
    .end local v2    # "i":I
    return-object v0
.end method

.method private isBackgroundStartAllowedByToken(ILjava/lang/String;Z)Z
    .registers 8
    .param p1, "uid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "isCheckingForFgsStart"    # Z

    .line 171
    monitor-enter p0

    .line 172
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    .line 173
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_6a

    .line 177
    :cond_f
    const/4 v0, 0x1

    if-eqz p3, :cond_33

    .line 179
    iget-object v2, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    .local v2, "i":I
    :goto_18
    add-int/lit8 v3, v2, -0x1

    .end local v2    # "i":I
    .local v3, "i":I
    if-lez v2, :cond_30

    .line 180
    iget-object v2, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/BackgroundStartPrivileges;

    invoke-virtual {v2}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundFgsStarts()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 181
    monitor-exit p0

    return v0

    .line 205
    .end local v3    # "i":I
    :catchall_2c
    move-exception v0

    goto :goto_6c

    .line 180
    .restart local v3    # "i":I
    :cond_2e
    move v2, v3

    goto :goto_18

    .line 179
    :cond_30
    nop

    .line 184
    .end local v3    # "i":I
    monitor-exit p0

    return v1

    .line 186
    :cond_33
    iget-object v2, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundActivityStartCallback:Lcom/android/server/wm/BackgroundActivityStartCallback;

    if-nez v2, :cond_56

    .line 188
    iget-object v2, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    .restart local v2    # "i":I
    :goto_3d
    add-int/lit8 v3, v2, -0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    if-lez v2, :cond_53

    .line 189
    iget-object v2, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/BackgroundStartPrivileges;

    .line 190
    invoke-virtual {v2}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundActivityStarts()Z

    move-result v2

    if-eqz v2, :cond_51

    .line 191
    monitor-exit p0

    return v0

    .line 190
    :cond_51
    move v2, v3

    goto :goto_3d

    .line 188
    :cond_53
    nop

    .line 194
    .end local v3    # "i":I
    monitor-exit p0

    return v1

    .line 196
    :cond_56
    invoke-direct {p0}, Lcom/android/server/wm/BackgroundLaunchProcessController;->getOriginatingTokensThatAllowBal()Ljava/util/List;

    move-result-object v0

    .line 197
    .local v0, "binderTokens":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_62

    .line 199
    monitor-exit p0

    return v1

    .line 203
    :cond_62
    iget-object v1, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundActivityStartCallback:Lcom/android/server/wm/BackgroundActivityStartCallback;

    invoke-interface {v1, v0, p1, p2}, Lcom/android/server/wm/BackgroundActivityStartCallback;->isActivityStartAllowed(Ljava/util/Collection;ILjava/lang/String;)Z

    move-result v1

    monitor-exit p0

    return v1

    .line 175
    .end local v0    # "binderTokens":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    :cond_6a
    :goto_6a
    monitor-exit p0

    return v1

    .line 205
    :goto_6c
    monitor-exit p0
    :try_end_6d
    .catchall {:try_start_1 .. :try_end_6d} :catchall_2c

    throw v0
.end method

.method private isBoundByForegroundUid(Ljava/util/function/IntPredicate;)Z
    .registers 5
    .param p1, "uidVisibilityPredicate"    # Ljava/util/function/IntPredicate;

    .line 221
    monitor-enter p0

    .line 222
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    if-eqz v0, :cond_22

    .line 223
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_d
    if-ltz v0, :cond_22

    .line 224
    iget-object v2, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    invoke-virtual {v2, v0}, Landroid/util/IntArray;->get(I)I

    move-result v2

    invoke-interface {p1, v2}, Ljava/util/function/IntPredicate;->test(I)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 225
    monitor-exit p0

    return v1

    .line 229
    .end local v0    # "i":I
    :catchall_1d
    move-exception v0

    goto :goto_25

    .line 223
    .restart local v0    # "i":I
    :cond_1f
    add-int/lit8 v0, v0, -0x1

    goto :goto_d

    .line 229
    .end local v0    # "i":I
    :cond_22
    monitor-exit p0

    .line 230
    const/4 v0, 0x0

    return v0

    .line 229
    :goto_25
    monitor-exit p0
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_1d

    throw v0
.end method


# virtual methods
.method addBoundClientUid(ILjava/lang/String;J)V
    .registers 9
    .param p1, "clientUid"    # I
    .param p2, "clientPackageName"    # Ljava/lang/String;
    .param p3, "bindFlags"    # J

    .line 244
    nop

    .line 247
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 244
    const-wide/32 v1, 0xf8fa52e

    invoke-static {v1, v2, p2, v0}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-wide/16 v0, 0x200

    and-long/2addr v0, p3

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_30

    .line 249
    :cond_17
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    if-nez v0, :cond_22

    .line 250
    new-instance v0, Landroid/util/IntArray;

    invoke-direct {v0}, Landroid/util/IntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    .line 252
    :cond_22
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    invoke-virtual {v0, p1}, Landroid/util/IntArray;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_30

    .line 253
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    invoke-virtual {v0, p1}, Landroid/util/IntArray;->add(I)V

    .line 256
    :cond_30
    return-void
.end method

.method addOrUpdateAllowBackgroundStartPrivileges(Landroid/os/Binder;Landroid/app/BackgroundStartPrivileges;)V
    .registers 5
    .param p1, "entity"    # Landroid/os/Binder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "backgroundStartPrivileges"    # Landroid/app/BackgroundStartPrivileges;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 268
    const-string v0, "entity"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 269
    const-string v0, "backgroundStartPrivileges"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 270
    invoke-virtual {p2}, Landroid/app/BackgroundStartPrivileges;->allowsAny()Z

    move-result v0

    const-string v1, "backgroundStartPrivileges does not allow anything"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 272
    monitor-enter p0

    .line 273
    :try_start_14
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    if-nez v0, :cond_22

    .line 274
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    goto :goto_22

    .line 277
    :catchall_20
    move-exception v0

    goto :goto_29

    .line 276
    :cond_22
    :goto_22
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    monitor-exit p0

    .line 278
    return-void

    .line 277
    :goto_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_14 .. :try_end_2a} :catchall_20

    throw v0
.end method

.method areBackgroundActivityStartsAllowed(IILjava/lang/String;IZZZZJJJ)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 28
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "appSwitchState"    # I
    .param p5, "isCheckingForFgsStart"    # Z
    .param p6, "hasActivityInVisibleTask"    # Z
    .param p7, "inPinnedWindow"    # Z
    .param p8, "hasBackgroundActivityStartPrivileges"    # Z
    .param p9, "lastStopAppSwitchesTime"    # J
    .param p11, "lastActivityLaunchTime"    # J
    .param p13, "lastActivityFinishTime"    # J

    .line 112
    move-object v0, p0

    move/from16 v1, p4

    move/from16 v2, p5

    const/4 v3, 0x6

    const/4 v4, 0x1

    if-eqz p8, :cond_11

    .line 113
    new-instance v5, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v6, "process instrumenting with background activity starts privileges"

    invoke-direct {v5, v3, v4, v6}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v5

    .line 117
    :cond_11
    move v5, p2

    move-object/from16 v6, p3

    invoke-direct {p0, p2, v6, v2}, Lcom/android/server/wm/BackgroundLaunchProcessController;->isBackgroundStartAllowedByToken(ILjava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_22

    .line 118
    new-instance v7, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v8, "process allowed by token"

    invoke-direct {v7, v3, v4, v8}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v7

    .line 123
    :cond_22
    if-eqz v1, :cond_3b

    .line 124
    if-eqz v2, :cond_29

    .line 125
    iget-object v3, v0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mUidHasActiveVisibleWindowPredicate:Ljava/util/function/IntPredicate;

    goto :goto_2b

    .line 126
    :cond_29
    iget-object v3, v0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mUidHasActiveVisibleNotPinnedWindowPredicate:Ljava/util/function/IntPredicate;

    .line 124
    :goto_2b
    invoke-direct {p0, v3}, Lcom/android/server/wm/BackgroundLaunchProcessController;->isBoundByForegroundUid(Ljava/util/function/IntPredicate;)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 127
    new-instance v3, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/4 v4, 0x0

    const-string v7, "process bound by foreground uid"

    const/4 v8, 0x4

    invoke-direct {v3, v8, v4, v7}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v3

    .line 132
    :cond_3b
    if-nez v2, :cond_3f

    if-nez p7, :cond_4d

    :cond_3f
    if-eqz p6, :cond_4d

    if-eqz v1, :cond_4d

    .line 134
    new-instance v3, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/16 v4, 0x9

    const-string v7, "process has activity in foreground task"

    invoke-direct {v3, v4, v7}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(ILjava/lang/String;)V

    return-object v3

    .line 140
    :cond_4d
    const/4 v3, 0x2

    if-ne v1, v3, :cond_a5

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 144
    .local v7, "now":J
    sub-long v9, v7, p11

    const-wide/16 v11, 0x2710

    cmp-long v3, v9, v11

    if-ltz v3, :cond_62

    sub-long v9, v7, p13

    cmp-long v3, v9, v11

    if-gez v3, :cond_63

    :cond_62
    goto :goto_65

    :cond_63
    move v9, p1

    goto :goto_a6

    .line 148
    :goto_65
    cmp-long v3, p11, p9

    if-gtz v3, :cond_9a

    cmp-long v3, p13, p9

    if-lez v3, :cond_6f

    move v9, p1

    goto :goto_9b

    .line 153
    :cond_6f
    sget-boolean v3, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ACTIVITY_STARTS:Z

    if-eqz v3, :cond_98

    .line 154
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[Process("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v9, p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")] Activity start within "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms grace period but also within stop app switch window"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ActivityTaskManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a6

    .line 153
    :cond_98
    move v9, p1

    goto :goto_a6

    .line 148
    :cond_9a
    move v9, p1

    .line 150
    :goto_9b
    new-instance v3, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/16 v10, 0x8

    const-string v11, "within 10000ms grace period"

    invoke-direct {v3, v10, v4, v11}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v3

    .line 140
    .end local v7    # "now":J
    :cond_a5
    move v9, p1

    .line 161
    :goto_a6
    sget-object v3, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->BLOCK:Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    return-object v3
.end method

.method canCloseSystemDialogsByToken(I)Z
    .registers 4
    .param p1, "uid"    # I

    .line 298
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundActivityStartCallback:Lcom/android/server/wm/BackgroundActivityStartCallback;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 299
    return v1

    .line 301
    :cond_6
    monitor-enter p0

    .line 302
    :try_start_7
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    .line 303
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_22

    .line 306
    :cond_14
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundActivityStartCallback:Lcom/android/server/wm/BackgroundActivityStartCallback;

    .line 307
    invoke-direct {p0}, Lcom/android/server/wm/BackgroundLaunchProcessController;->getOriginatingTokensThatAllowBal()Ljava/util/List;

    move-result-object v1

    .line 306
    invoke-interface {v0, v1, p1}, Lcom/android/server/wm/BackgroundActivityStartCallback;->canCloseSystemDialogs(Ljava/util/Collection;I)Z

    move-result v0

    monitor-exit p0

    return v0

    .line 308
    :catchall_20
    move-exception v0

    goto :goto_24

    .line 304
    :cond_22
    :goto_22
    monitor-exit p0

    return v1

    .line 308
    :goto_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_7 .. :try_end_25} :catchall_20

    throw v0
.end method

.method clearBalOptInBoundClientUids()V
    .registers 2

    .line 234
    monitor-enter p0

    .line 235
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    if-nez v0, :cond_f

    .line 236
    new-instance v0, Landroid/util/IntArray;

    invoke-direct {v0}, Landroid/util/IntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    goto :goto_14

    .line 240
    :catchall_d
    move-exception v0

    goto :goto_16

    .line 238
    :cond_f
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->clear()V

    .line 240
    :goto_14
    monitor-exit p0

    .line 241
    return-void

    .line 240
    :goto_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_d

    throw v0
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 312
    monitor-enter p0

    .line 313
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    .line 314
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_43

    .line 315
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 316
    const-string v0, "Background activity start tokens (token: originating token):"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 317
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_1d
    if-ltz v0, :cond_43

    .line 318
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 319
    const-string v1, "  - "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 320
    iget-object v1, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 321
    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 322
    iget-object v1, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 317
    add-int/lit8 v0, v0, -0x1

    goto :goto_1d

    .line 330
    .end local v0    # "i":I
    :catchall_41
    move-exception v0

    goto :goto_66

    .line 325
    :cond_43
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    if-eqz v0, :cond_64

    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    if-lez v0, :cond_64

    .line 326
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 327
    const-string v0, "BoundClientUids:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 328
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBalOptInBoundClientUids:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->toArray()[I

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 330
    :cond_64
    monitor-exit p0

    .line 331
    return-void

    .line 330
    :goto_66
    monitor-exit p0
    :try_end_67
    .catchall {:try_start_1 .. :try_end_67} :catchall_41

    throw v0
.end method

.method removeAllowBackgroundStartPrivileges(Landroid/os/Binder;)V
    .registers 3
    .param p1, "entity"    # Landroid/os/Binder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 285
    const-string v0, "entity"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 286
    monitor-enter p0

    .line 287
    :try_start_6
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    if-eqz v0, :cond_12

    .line 288
    iget-object v0, p0, Lcom/android/server/wm/BackgroundLaunchProcessController;->mBackgroundStartPrivileges:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    .line 290
    :catchall_10
    move-exception v0

    goto :goto_14

    :cond_12
    :goto_12
    monitor-exit p0

    .line 291
    return-void

    .line 290
    :goto_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_6 .. :try_end_15} :catchall_10

    throw v0
.end method
