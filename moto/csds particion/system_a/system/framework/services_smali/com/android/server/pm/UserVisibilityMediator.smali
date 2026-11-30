.class public final Lcom/android/server/pm/UserVisibilityMediator;
.super Ljava/lang/Object;
.source "UserVisibilityMediator.java"

# interfaces
.implements Landroid/util/Dumpable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/pm/UserVisibilityMediator$SecondaryDisplayMappingStatus;
    }
.end annotation


# static fields
.field public static final ALWAYS_VISIBLE_PROFILE_GROUP_ID:I = -0x1

.field private static final DBG:Z

.field static final INITIAL_CURRENT_USER_ID:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final PREFIX_SECONDARY_DISPLAY_MAPPING:Ljava/lang/String; = "SECONDARY_DISPLAY_MAPPING_"

.field public static final SECONDARY_DISPLAY_MAPPING_FAILED:I = -0x1

.field public static final SECONDARY_DISPLAY_MAPPING_NEEDED:I = 0x1

.field public static final SECONDARY_DISPLAY_MAPPING_NOT_NEEDED:I = 0x2

.field private static final TAG:Ljava/lang/String;

.field private static final VERBOSE:Z = false


# instance fields
.field private mCurrentUserId:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field final mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mStartedInvisibleProfileUserIds:Ljava/util/List;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

.field private final mVisibleBackgroundUsersEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$RwzqKlQYDyxdAxTJhHVafFhaCRE(Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;IZ)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->lambda$dispatchVisibilityChanged$0(Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;IZ)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 103
    const-class v0, Lcom/android/server/pm/UserVisibilityMediator;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 105
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    return-void
.end method

.method constructor <init>(Landroid/os/Handler;)V
    .registers 4
    .param p1, "handler"    # Landroid/os/Handler;

    .line 197
    invoke-static {}, Landroid/os/UserManager;->isVisibleBackgroundUsersEnabled()Z

    move-result v0

    .line 198
    invoke-static {}, Landroid/os/UserManager;->isVisibleBackgroundUsersOnDefaultDisplayEnabled()Z

    move-result v1

    .line 197
    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/pm/UserVisibilityMediator;-><init>(ZZLandroid/os/Handler;)V

    .line 199
    return-void
.end method

.method constructor <init>(ZZLandroid/os/Handler;)V
    .registers 7
    .param p1, "visibleBackgroundUsersOnDisplaysEnabled"    # Z
    .param p2, "visibleBackgroundUserOnDefaultDisplayEnabled"    # Z
    .param p3, "handler"    # Landroid/os/Handler;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    .line 140
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    .line 174
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    .line 193
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 204
    iput-boolean p1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    .line 205
    if-eqz p2, :cond_21

    if-eqz p1, :cond_22

    :cond_21
    goto :goto_2a

    .line 207
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot have visibleBackgroundUserOnDefaultDisplayEnabled without visibleBackgroundUsersOnDisplaysEnabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 211
    :goto_2a
    iput-boolean p2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    .line 213
    iget-boolean v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_40

    .line 214
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    .line 215
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    goto :goto_44

    .line 217
    :cond_40
    iput-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    .line 218
    iput-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    .line 220
    :goto_44
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_4e

    new-instance v2, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    :cond_4e
    iput-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedInvisibleProfileUserIds:Ljava/util/List;

    .line 221
    iput-object p3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mHandler:Landroid/os/Handler;

    .line 223
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 225
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_62

    .line 226
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v1, "UserVisibilityMediator created with DBG on"

    invoke-static {v0, v1}, Lcom/android/server/utils/Slogf;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    :cond_62
    return-void
.end method

.method private canAssignUserToDisplayLocked(IIII)I
    .registers 13
    .param p1, "userId"    # I
    .param p2, "profileGroupId"    # I
    .param p3, "userStartMode"    # I
        .annotation build Lcom/android/server/pm/UserManagerInternal$UserStartMode;
        .end annotation
    .end param
    .param p4, "displayId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation build Lcom/android/server/pm/UserVisibilityMediator$SecondaryDisplayMappingStatus;
    .end annotation

    .line 442
    const/4 v0, 0x2

    const/4 v1, -0x1

    if-nez p4, :cond_53

    .line 443
    const/4 v2, 0x0

    .line 444
    .local v2, "mappingNeeded":Z
    iget-boolean v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    if-eqz v3, :cond_2c

    const/4 v3, 0x3

    if-ne p3, v3, :cond_2c

    .line 446
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/android/server/pm/UserVisibilityMediator;->getUserStartedOnDisplay(I)I

    move-result v3

    .line 447
    .local v3, "userStartedOnDefaultDisplay":I
    const/16 v4, -0x2710

    if-eq v3, v4, :cond_2b

    if-eq v3, p2, :cond_2b

    .line 449
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 450
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 451
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 449
    const-string v5, "canAssignUserToDisplayLocked(): cannot start user %d visible on default display because user %d already did so"

    invoke-static {v0, v5, v4}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 452
    return v1

    .line 454
    :cond_2b
    const/4 v2, 0x1

    .line 456
    .end local v3    # "userStartedOnDefaultDisplay":I
    :cond_2c
    if-nez v2, :cond_39

    iget-boolean v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-eqz v3, :cond_39

    .line 457
    invoke-static {p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 458
    const/4 v2, 0x1

    .line 461
    :cond_39
    if-nez v2, :cond_53

    .line 469
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_52

    .line 470
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 471
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p3}, Lcom/android/server/pm/UserManagerInternal;->userStartModeToString(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 470
    const-string v4, "Ignoring mapping for default display for user %d starting as %s"

    invoke-static {v1, v4, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 473
    :cond_52
    return v0

    .line 477
    .end local v2    # "mappingNeeded":Z
    :cond_53
    if-nez p1, :cond_65

    .line 478
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Cannot assign system user to secondary display (%d)"

    invoke-static {v0, v3, v2}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 479
    return v1

    .line 481
    :cond_65
    if-ne p4, v1, :cond_77

    .line 482
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Cannot assign to INVALID_DISPLAY (%d)"

    invoke-static {v0, v3, v2}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 483
    return v1

    .line 485
    :cond_77
    iget v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    if-ne p1, v2, :cond_8b

    .line 486
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Cannot assign current user (%d) to other displays"

    invoke-static {v0, v3, v2}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 487
    return v1

    .line 490
    :cond_8b
    invoke-static {p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v2

    if-eqz v2, :cond_af

    .line 493
    if-eqz p4, :cond_9b

    .line 494
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v2, "Profile user can only be started in the default display"

    invoke-static {v0, v2}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    return v1

    .line 498
    :cond_9b
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_ae

    .line 499
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Don\'t need to map profile user %d to default display"

    invoke-static {v1, v3, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 501
    :cond_ae
    return v0

    .line 504
    :cond_af
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    if-nez v0, :cond_cf

    .line 506
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 508
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 506
    const-string v3, "canAssignUserToDisplayLocked(%d, %d, %d, %d) is trying to check mUsersAssignedToDisplayOnStart when it\'s not set"

    invoke-static {v0, v3, v2}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 509
    return v1

    .line 513
    :cond_cf
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_d0
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_137

    .line 514
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    .line 515
    .local v2, "assignedUserId":I
    iget-object v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    .line 516
    .local v3, "assignedDisplayId":I
    sget-boolean v4, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v4, :cond_ff

    .line 517
    sget-object v4, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 518
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 517
    const-string v6, "%d: assignedUserId=%d, assignedDisplayId=%d"

    invoke-static {v4, v6, v5}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 520
    :cond_ff
    if-ne p4, v3, :cond_119

    .line 521
    sget-object v4, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 522
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 521
    const-string v6, "Cannot assign user %d to display %d because such display is already assigned to user %d"

    invoke-static {v4, v6, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 523
    return v1

    .line 525
    :cond_119
    if-ne p1, v2, :cond_133

    .line 526
    sget-object v4, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 527
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 526
    const-string v6, "Cannot assign user %d to display %d because such user is as already assigned to display %d"

    invoke-static {v4, v6, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 528
    return v1

    .line 525
    :cond_133
    nop

    .line 513
    .end local v2    # "assignedUserId":I
    .end local v3    # "assignedDisplayId":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_d0

    :cond_137
    nop

    .line 531
    .end local v0    # "i":I
    const/4 v0, 0x1

    return v0
.end method

.method private dispatchVisibilityChanged(Landroid/util/IntArray;Landroid/util/IntArray;)V
    .registers 8
    .param p1, "visibleUsersBefore"    # Landroid/util/IntArray;
    .param p2, "visibleUsersAfter"    # Landroid/util/IntArray;

    .line 998
    if-nez p1, :cond_e

    .line 1000
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_d

    .line 1001
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v1, "dispatchVisibilityChanged(): ignoring, no listeners"

    invoke-static {v0, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    :cond_d
    return-void

    .line 1005
    :cond_e
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1006
    .local v0, "listeners":Ljava/util/concurrent/CopyOnWriteArrayList;, "Ljava/util/concurrent/CopyOnWriteArrayList<Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;>;"
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_27

    .line 1007
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 1009
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, p2, v2, v0}, [Ljava/lang/Object;

    move-result-object v2

    .line 1007
    const-string v3, "dispatchVisibilityChanged(): visibleUsersBefore=%s, visibleUsersAfter=%s, %d listeners (%s)"

    invoke-static {v1, v3, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1012
    :cond_27
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_28
    invoke-virtual {p1}, Landroid/util/IntArray;->size()I

    move-result v2

    const/4 v3, -0x1

    if-ge v1, v2, :cond_40

    .line 1013
    invoke-virtual {p1, v1}, Landroid/util/IntArray;->get(I)I

    move-result v2

    .line 1014
    .local v2, "userId":I
    invoke-virtual {p2, v2}, Landroid/util/IntArray;->indexOf(I)I

    move-result v4

    if-ne v4, v3, :cond_3d

    .line 1015
    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v3}, Lcom/android/server/pm/UserVisibilityMediator;->dispatchVisibilityChanged(Ljava/util/concurrent/CopyOnWriteArrayList;IZ)V

    .line 1012
    .end local v2    # "userId":I
    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    :cond_40
    nop

    .line 1018
    .end local v1    # "i":I
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_42
    invoke-virtual {p2}, Landroid/util/IntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_59

    .line 1019
    invoke-virtual {p2, v1}, Landroid/util/IntArray;->get(I)I

    move-result v2

    .line 1020
    .restart local v2    # "userId":I
    invoke-virtual {p1, v2}, Landroid/util/IntArray;->indexOf(I)I

    move-result v4

    if-ne v4, v3, :cond_56

    .line 1021
    const/4 v4, 0x1

    invoke-direct {p0, v0, v2, v4}, Lcom/android/server/pm/UserVisibilityMediator;->dispatchVisibilityChanged(Ljava/util/concurrent/CopyOnWriteArrayList;IZ)V

    .line 1018
    .end local v2    # "userId":I
    :cond_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    :cond_59
    nop

    .line 1024
    .end local v1    # "i":I
    return-void
.end method

.method private dispatchVisibilityChanged(Ljava/util/concurrent/CopyOnWriteArrayList;IZ)V
    .registers 8
    .param p2, "userId"    # I
    .param p3, "visible"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;",
            ">;IZ)V"
        }
    .end annotation

    .line 1028
    .local p1, "listeners":Ljava/util/concurrent/CopyOnWriteArrayList;, "Ljava/util/concurrent/CopyOnWriteArrayList<Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;>;"
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const/16 v1, 0x758b

    invoke-static {v1, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 1029
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_30

    .line 1030
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 1031
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 1030
    const-string v2, "dispatchVisibilityChanged(%d -> %b): sending to %d listeners"

    invoke-static {v0, v2, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1033
    :cond_30
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_31
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_4e

    .line 1034
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;

    .line 1039
    .local v1, "listener":Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/pm/UserVisibilityMediator$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p2, p3}, Lcom/android/server/pm/UserVisibilityMediator$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;IZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1033
    .end local v1    # "listener":Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;
    add-int/lit8 v0, v0, 0x1

    goto :goto_31

    :cond_4e
    nop

    .line 1041
    .end local v0    # "i":I
    return-void
.end method

.method private dump(Landroid/util/IndentingPrintWriter;)V
    .registers 7
    .param p1, "ipw"    # Landroid/util/IndentingPrintWriter;

    .line 1044
    const-string v0, "UserVisibilityMediator"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1045
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1047
    const-string v0, "DBG: "

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1048
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Z)V

    .line 1050
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1051
    :try_start_15
    const-string v1, "Current user id: "

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1052
    iget v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(I)V

    .line 1054
    const-string v1, "Visible users: "

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1055
    invoke-virtual {p0}, Lcom/android/server/pm/UserVisibilityMediator;->getVisibleUsers()Landroid/util/IntArray;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/Object;)V

    .line 1057
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    const-string/jumbo v2, "started visible user / profile group"

    const-string/jumbo v3, "u"

    const-string/jumbo v4, "pg"

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/pm/UserVisibilityMediator;->dumpSparseIntArray(Landroid/util/IndentingPrintWriter;Landroid/util/SparseIntArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1059
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedInvisibleProfileUserIds:Ljava/util/List;

    if-eqz v1, :cond_4a

    .line 1060
    const-string v1, "Profiles started invisible: "

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1061
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedInvisibleProfileUserIds:Ljava/util/List;

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_4a

    .line 1086
    :catchall_48
    move-exception v1

    goto :goto_aa

    .line 1064
    :cond_4a
    :goto_4a
    const-string v1, "Supports visible background users on displays: "

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1065
    iget-boolean v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Z)V

    .line 1067
    const-string v1, "Supports visible background users on default display: "

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1068
    iget-boolean v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Z)V

    .line 1070
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    const-string/jumbo v2, "user / display"

    const-string/jumbo v3, "u"

    const-string v4, "d"

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/pm/UserVisibilityMediator;->dumpSparseIntArray(Landroid/util/IndentingPrintWriter;Landroid/util/SparseIntArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1071
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    const-string v2, "extra display / user"

    const-string v3, "d"

    const-string/jumbo v4, "u"

    invoke-static {p1, v1, v2, v3, v4}, Lcom/android/server/pm/UserVisibilityMediator;->dumpSparseIntArray(Landroid/util/IndentingPrintWriter;Landroid/util/SparseIntArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1074
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    .line 1075
    .local v1, "numberListeners":I
    const-string v2, "Number of listeners: "

    invoke-virtual {p1, v2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1076
    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(I)V

    .line 1077
    if-lez v1, :cond_a5

    .line 1078
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1079
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8b
    if-ge v2, v1, :cond_a1

    .line 1080
    invoke-virtual {p1, v2}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1081
    const-string v3, ": "

    invoke-virtual {p1, v3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1082
    iget-object v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/Object;)V

    .line 1079
    add-int/lit8 v2, v2, 0x1

    goto :goto_8b

    :cond_a1
    nop

    .line 1084
    .end local v2    # "i":I
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1086
    .end local v1    # "numberListeners":I
    :cond_a5
    monitor-exit v0
    :try_end_a6
    .catchall {:try_start_15 .. :try_end_a6} :catchall_48

    .line 1088
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1089
    return-void

    .line 1086
    :goto_aa
    :try_start_aa
    monitor-exit v0
    :try_end_ab
    .catchall {:try_start_aa .. :try_end_ab} :catchall_48

    throw v1
.end method

.method private static dumpSparseIntArray(Landroid/util/IndentingPrintWriter;Landroid/util/SparseIntArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p0, "ipw"    # Landroid/util/IndentingPrintWriter;
    .param p1, "array"    # Landroid/util/SparseIntArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "arrayDescription"    # Ljava/lang/String;
    .param p3, "keyName"    # Ljava/lang/String;
    .param p4, "valueName"    # Ljava/lang/String;

    .line 1093
    if-nez p1, :cond_10

    .line 1094
    const-string v0, "No "

    invoke-virtual {p0, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1095
    invoke-virtual {p0, p2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1096
    const-string v0, " mappings"

    invoke-virtual {p0, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1097
    return-void

    .line 1099
    :cond_10
    const-string v0, "Number of "

    invoke-virtual {p0, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1100
    invoke-virtual {p0, p2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1101
    const-string v0, " mappings: "

    invoke-virtual {p0, v0}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1102
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/util/IndentingPrintWriter;->println(I)V

    .line 1103
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-gtz v0, :cond_2b

    .line 1104
    return-void

    .line 1106
    :cond_2b
    invoke-virtual {p0}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1107
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2f
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_59

    .line 1108
    invoke-virtual {p0, p3}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Landroid/util/IndentingPrintWriter;->print(C)V

    .line 1109
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/util/IndentingPrintWriter;->print(I)V

    .line 1110
    const-string v2, " -> "

    invoke-virtual {p0, v2}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    .line 1111
    invoke-virtual {p0, p4}, Landroid/util/IndentingPrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/util/IndentingPrintWriter;->print(C)V

    .line 1112
    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/util/IndentingPrintWriter;->println(I)V

    .line 1107
    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    :cond_59
    nop

    .line 1114
    .end local v0    # "i":I
    invoke-virtual {p0}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 1115
    return-void
.end method

.method private getCurrentUserId()I
    .registers 3

    .line 1147
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1148
    :try_start_3
    iget v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    monitor-exit v0

    return v1

    .line 1149
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private getUserAssignedToDisplay(IZ)I
    .registers 10
    .param p1, "displayId"    # I
    .param p2, "returnCurrentUserByDefault"    # Z

    .line 906
    if-eqz p2, :cond_11

    if-nez p1, :cond_8

    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    if-eqz v0, :cond_c

    :cond_8
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-nez v0, :cond_11

    .line 909
    :cond_c
    invoke-direct {p0}, Lcom/android/server/pm/UserVisibilityMediator;->getCurrentUserId()I

    move-result v0

    return v0

    .line 912
    :cond_11
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 913
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_15
    :try_start_15
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_51

    .line 914
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    if-eq v2, p1, :cond_26

    .line 915
    goto :goto_4e

    .line 917
    :cond_26
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    .line 918
    .local v2, "userId":I
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserVisibilityMediator;->isStartedVisibleProfileLocked(I)Z

    move-result v3

    if-nez v3, :cond_36

    .line 919
    monitor-exit v0

    return v2

    .line 925
    .end local v1    # "i":I
    .end local v2    # "userId":I
    :catchall_34
    move-exception v1

    goto :goto_89

    .line 920
    .restart local v1    # "i":I
    .restart local v2    # "userId":I
    :cond_36
    sget-boolean v3, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v3, :cond_4e

    .line 921
    sget-object v3, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "getUserAssignedToDisplay(%d): skipping user %d because it\'s a profile"

    .line 922
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    .line 921
    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 913
    .end local v2    # "userId":I
    :cond_4e
    :goto_4e
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_51
    nop

    .line 925
    .end local v1    # "i":I
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_15 .. :try_end_53} :catchall_34

    .line 926
    if-nez p2, :cond_6c

    .line 927
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_69

    .line 928
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "getUserAssignedToDisplay(%d): no user assigned to display, returning USER_NULL instead"

    .line 929
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 928
    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 931
    :cond_69
    const/16 v0, -0x2710

    return v0

    .line 934
    :cond_6c
    invoke-direct {p0}, Lcom/android/server/pm/UserVisibilityMediator;->getCurrentUserId()I

    move-result v0

    .line 935
    .local v0, "currentUserId":I
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_88

    .line 936
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "getUserAssignedToDisplay(%d): no user assigned to display, returning current user (%d) instead"

    .line 937
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 936
    invoke-static {v1, v2, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 939
    :cond_88
    return v0

    .line 925
    .end local v0    # "currentUserId":I
    :goto_89
    :try_start_89
    monitor-exit v0
    :try_end_8a
    .catchall {:try_start_89 .. :try_end_8a} :catchall_34

    throw v1
.end method

.method private getUserStartedOnDisplay(I)I
    .registers 3
    .param p1, "displayId"    # I

    .line 897
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserVisibilityMediator;->getUserAssignedToDisplay(IZ)I

    move-result v0

    return v0
.end method

.method private getUserVisibilityOnStartLocked(IIII)I
    .registers 13
    .param p1, "userId"    # I
    .param p2, "profileGroupId"    # I
    .param p3, "userStartMode"    # I
        .annotation build Lcom/android/server/pm/UserManagerInternal$UserStartMode;
        .end annotation
    .end param
    .param p4, "displayId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation build Lcom/android/server/pm/UserManagerInternal$UserAssignmentResult;
    .end annotation

    .line 361
    const/4 v0, -0x1

    const/4 v1, 0x2

    if-ne p3, v1, :cond_1a

    if-eqz p4, :cond_1a

    .line 362
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 363
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 362
    const-string v3, "cannot start user (%d) as BACKGROUND_USER on secondary display (%d) (it should be BACKGROUND_USER_VISIBLE"

    invoke-static {v1, v3, v2}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 364
    return v0

    .line 367
    :cond_1a
    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ne p3, v3, :cond_21

    move v5, v4

    goto :goto_22

    :cond_21
    move v5, v2

    .line 368
    .local v5, "visibleBackground":Z
    :goto_22
    if-nez p4, :cond_5b

    if-eqz v5, :cond_5b

    .line 369
    iget-boolean v6, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    if-eqz v6, :cond_41

    invoke-direct {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isCurrentUserLocked(I)Z

    move-result v6

    if-eqz v6, :cond_41

    .line 371
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 372
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 371
    const-string/jumbo v2, "trying to start current user (%d) visible in background on default display"

    invoke-static {v0, v2, v1}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 373
    return v3

    .line 376
    :cond_41
    iget-boolean v6, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    if-nez v6, :cond_5b

    .line 377
    invoke-static {p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v6

    if-nez v6, :cond_5b

    .line 378
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "cannot start full user (%d) visible on default display"

    invoke-static {v1, v3, v2}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 379
    return v0

    .line 383
    :cond_5b
    if-ne p3, v4, :cond_5e

    move v2, v4

    .line 384
    .local v2, "foreground":Z
    :cond_5e
    if-eqz p4, :cond_a0

    .line 385
    if-eqz v2, :cond_7f

    .line 386
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 387
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 388
    invoke-static {p3}, Lcom/android/server/pm/UserManagerInternal;->userStartModeToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v3, v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v3

    .line 386
    const-string/jumbo v4, "getUserVisibilityOnStartLocked(%d, %d, %s, %d) failed: cannot start foreground user on secondary display"

    invoke-static {v1, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 389
    return v0

    .line 391
    :cond_7f
    iget-boolean v6, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-nez v6, :cond_a0

    .line 392
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 394
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p3}, Lcom/android/server/pm/UserManagerInternal;->userStartModeToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v3, v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v3

    .line 392
    const-string/jumbo v4, "getUserVisibilityOnStartLocked(%d, %d, %s, %d) failed: called on device that doesn\'t support multiple users on multiple displays"

    invoke-static {v1, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 395
    return v0

    .line 399
    :cond_a0
    invoke-static {p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v6

    if-eqz v6, :cond_10a

    .line 400
    if-eqz p4, :cond_c4

    .line 401
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 402
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 403
    invoke-static {p3}, Lcom/android/server/pm/UserManagerInternal;->userStartModeToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v3, v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v3

    .line 401
    const-string v4, "canStartUserLocked(%d, %d, %s, %d) failed: cannot start profile user on secondary display"

    invoke-static {v1, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 404
    return v0

    .line 406
    :cond_c4
    packed-switch p3, :pswitch_data_13a

    .line 422
    goto :goto_12c

    .line 413
    :pswitch_c8
    invoke-direct {p0, p2, p4}, Lcom/android/server/pm/UserVisibilityMediator;->isParentVisibleOnDisplay(II)Z

    move-result v1

    if-nez v1, :cond_eb

    .line 414
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 416
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 417
    invoke-static {p3}, Lcom/android/server/pm/UserManagerInternal;->userStartModeToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v3, v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v3

    .line 414
    const-string/jumbo v4, "getUserVisibilityOnStartLocked(%d, %d, %s, %d) failed: cannot start profile user visible when its parent is not visible in that display"

    invoke-static {v1, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 418
    return v0

    .line 420
    :cond_eb
    return v4

    .line 422
    :pswitch_ec
    return v1

    .line 408
    :pswitch_ed
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 409
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 410
    invoke-static {p3}, Lcom/android/server/pm/UserManagerInternal;->userStartModeToString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v3, v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v3

    .line 408
    const-string/jumbo v4, "startUser(%d, %d, %s, %d) failed: cannot start profile user in foreground"

    invoke-static {v1, v4, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 411
    return v0

    .line 424
    :cond_10a
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    if-eqz v0, :cond_12c

    .line 425
    invoke-direct {p0, p1, p4}, Lcom/android/server/pm/UserVisibilityMediator;->isUserAssignedToDisplayOnStartLocked(II)Z

    move-result v0

    if-eqz v0, :cond_12c

    .line 426
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_12b

    .line 427
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    const-string v4, "full user %d is already visible on display %d"

    invoke-static {v0, v4, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 429
    :cond_12b
    return v3

    .line 433
    :cond_12c
    :goto_12c
    if-nez v2, :cond_136

    if-nez p4, :cond_136

    if-eqz v5, :cond_137

    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    if-eqz v0, :cond_137

    :cond_136
    goto :goto_138

    .line 435
    :cond_137
    goto :goto_139

    .line 434
    :goto_138
    move v1, v4

    .line 432
    :goto_139
    return v1

    :pswitch_data_13a
    .packed-switch 0x1
        :pswitch_ed
        :pswitch_ec
        :pswitch_c8
    .end packed-switch
.end method

.method private isCurrentUserLocked(I)Z
    .registers 5
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1155
    const/4 v0, 0x0

    const/16 v1, -0x2710

    if-eq p1, v1, :cond_9

    iget v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    if-ne v2, v1, :cond_a

    :cond_9
    goto :goto_10

    .line 1158
    :cond_a
    iget v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    if-ne v1, p1, :cond_f

    const/4 v0, 0x1

    :cond_f
    return v0

    .line 1156
    :goto_10
    return v0
.end method

.method private isCurrentUserOrRunningProfileOfCurrentUser(I)Z
    .registers 7
    .param p1, "userId"    # I

    .line 1162
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1164
    const/4 v1, 0x0

    const/16 v2, -0x2710

    if-eq p1, v2, :cond_c

    :try_start_8
    iget v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    if-ne v3, v2, :cond_d

    :cond_c
    goto :goto_26

    .line 1167
    :cond_d
    iget v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    const/4 v4, 0x1

    if-ne v3, p1, :cond_16

    .line 1168
    monitor-exit v0

    return v4

    .line 1173
    :catchall_14
    move-exception v1

    goto :goto_28

    .line 1170
    :cond_16
    iget-object v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    invoke-virtual {v3, p1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 1171
    .local v2, "profileGroupId":I
    iget v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    if-eq v2, v3, :cond_23

    const/4 v3, -0x1

    if-ne v2, v3, :cond_24

    :cond_23
    move v1, v4

    :cond_24
    monitor-exit v0

    return v1

    .line 1165
    .end local v2    # "profileGroupId":I
    :goto_26
    monitor-exit v0

    return v1

    .line 1173
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_14

    throw v1
.end method

.method private isFullUserVisibleOnBackgroundLocked(II)Z
    .registers 6
    .param p1, "userId"    # I
    .param p2, "displayId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 802
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p2, :cond_b

    .line 804
    return v1

    .line 807
    :cond_b
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    const/16 v2, -0x2710

    invoke-virtual {v0, p2, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    if-ne v0, p1, :cond_16

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    return v1
.end method

.method private isParentVisibleOnDisplay(II)Z
    .registers 4
    .param p1, "profileGroupId"    # I
    .param p2, "displayId"    # I

    .line 749
    const/4 v0, -0x1

    if-ne p1, v0, :cond_5

    .line 750
    const/4 v0, 0x1

    return v0

    .line 754
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isUserVisible(II)Z

    move-result v0

    return v0
.end method

.method private static isProfile(II)Z
    .registers 3
    .param p0, "userId"    # I
    .param p1, "profileGroupId"    # I

    .line 1139
    const/16 v0, -0x2710

    if-eq p1, v0, :cond_8

    if-eq p1, p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static isSpecialUserId(I)Z
    .registers 2
    .param p0, "userId"    # I

    .line 1127
    sparse-switch p0, :sswitch_data_8

    .line 1134
    const/4 v0, 0x0

    return v0

    .line 1132
    :sswitch_5
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_8
    .sparse-switch
        -0x2710 -> :sswitch_5
        -0x3 -> :sswitch_5
        -0x2 -> :sswitch_5
        -0x1 -> :sswitch_5
    .end sparse-switch
.end method

.method private isStartedVisibleProfileLocked(I)Z
    .registers 4
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 1178
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    const/16 v1, -0x2710

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 1179
    .local v0, "profileGroupId":I
    invoke-static {p1, v0}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v1

    return v1
.end method

.method private isUserAssignedToDisplayOnStartLocked(I)Z
    .registers 3
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 720
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 724
    .local v0, "visible":Z
    :goto_b
    return v0
.end method

.method private isUserAssignedToDisplayOnStartLocked(II)Z
    .registers 7
    .param p1, "userId"    # I
    .param p2, "displayId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 729
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    if-nez v0, :cond_1a

    .line 731
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    .line 732
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 731
    const-string/jumbo v3, "isUserAssignedToDisplayOnStartLocked(%d, %d): called when mUsersAssignedToDisplayOnStart is null"

    invoke-static {v0, v3, v2}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 733
    return v1

    .line 735
    :cond_1a
    const/4 v0, -0x1

    nop

    if-eq p2, v0, :cond_28

    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    .line 736
    invoke-virtual {v2, p1, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    if-ne v0, p2, :cond_28

    const/4 v1, 0x1

    goto :goto_29

    :cond_28
    nop

    :goto_29
    move v0, v1

    .line 741
    .local v0, "isIt":Z
    return v0
.end method

.method private static synthetic lambda$dispatchVisibilityChanged$0(Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;IZ)V
    .registers 3
    .param p0, "listener"    # Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;
    .param p1, "userId"    # I
    .param p2, "visible"    # Z

    .line 1039
    invoke-interface {p0, p1, p2}, Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;->onUserVisibilityChanged(IZ)V

    return-void
.end method

.method private resolveProfileGroupId(IIZ)I
    .registers 5
    .param p1, "userId"    # I
    .param p2, "unResolvedProfileGroupId"    # I
    .param p3, "isAlwaysVisible"    # Z

    .line 347
    if-eqz p3, :cond_4

    .line 348
    const/4 v0, -0x1

    return v0

    .line 350
    :cond_4
    const/16 v0, -0x2710

    if-ne p2, v0, :cond_a

    .line 351
    move v0, p1

    goto :goto_b

    .line 352
    :cond_a
    move v0, p2

    .line 350
    :goto_b
    return v0
.end method

.method private static secondaryDisplayMappingStatusToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "status"    # I
        .annotation build Lcom/android/server/pm/UserVisibilityMediator$SecondaryDisplayMappingStatus;
        .end annotation
    .end param

    .line 1194
    const-class v0, Lcom/android/server/pm/UserVisibilityMediator;

    const-string v1, "SECONDARY_DISPLAY_MAPPING_"

    invoke-static {v0, v1, p0}, Landroid/util/DebugUtils;->constantToString(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private unassignUserFromAllDisplaysOnStopLocked(I)V
    .registers 6
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 650
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_15

    .line 651
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Removing %d from mStartedVisibleProfileGroupIds (%s)"

    invoke-static {v0, v2, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 654
    :cond_15
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 655
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedInvisibleProfileUserIds:Ljava/util/List;

    if-eqz v0, :cond_36

    .line 656
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Removing %d from list of invisible profiles"

    invoke-static {v0, v2, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 657
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedInvisibleProfileUserIds:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 660
    :cond_36
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-nez v0, :cond_3b

    .line 664
    return-void

    .line 666
    :cond_3b
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_50

    .line 667
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Removing user %d from mUsersOnDisplaysMap (%s)"

    invoke-static {v0, v2, v1}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 670
    :cond_50
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 673
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_5d
    if-ltz v0, :cond_8a

    .line 674
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    if-ne v1, p1, :cond_87

    .line 675
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_82

    .line 676
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    .line 677
    invoke-virtual {v2, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 676
    const-string v3, "Removing display %d from mExtraDisplaysAssignedToUsers (%s)"

    invoke-static {v1, v3, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 679
    :cond_82
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->removeAt(I)V

    .line 673
    :cond_87
    add-int/lit8 v0, v0, -0x1

    goto :goto_5d

    :cond_8a
    nop

    .line 682
    .end local v0    # "i":I
    return-void
.end method

.method private validateUserStartMode(I)V
    .registers 5
    .param p1, "userStartMode"    # I
        .annotation build Lcom/android/server/pm/UserManagerInternal$UserStartMode;
        .end annotation
    .end param

    .line 1183
    packed-switch p1, :pswitch_data_1c

    .line 1189
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid user start mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1187
    :pswitch_1a
    return-void

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
    .end packed-switch
.end method


# virtual methods
.method public addListener(Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;)V
    .registers 5
    .param p1, "listener"    # Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;

    .line 965
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_f

    .line 966
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v1, "adding listener %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 968
    :cond_f
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 969
    :try_start_12
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 970
    monitor-exit v0

    .line 971
    return-void

    .line 970
    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_19

    throw v1
.end method

.method public assignUserToDisplayOnStart(IIIIZ)I
    .registers 15
    .param p1, "userId"    # I
    .param p2, "unResolvedProfileGroupId"    # I
    .param p3, "userStartMode"    # I
        .annotation build Lcom/android/server/pm/UserManagerInternal$UserStartMode;
        .end annotation
    .end param
    .param p4, "displayId"    # I
    .param p5, "isAlwaysVisible"    # Z
    .annotation build Lcom/android/server/pm/UserManagerInternal$UserAssignmentResult;
    .end annotation

    .line 236
    invoke-static {p1}, Lcom/android/server/pm/UserVisibilityMediator;->isSpecialUserId(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string/jumbo v1, "user id cannot be generic: %d"

    .line 237
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 236
    invoke-static {v0, v1, v2}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 238
    invoke-direct {p0, p3}, Lcom/android/server/pm/UserVisibilityMediator;->validateUserStartMode(I)V

    .line 252
    nop

    .line 253
    invoke-direct {p0, p1, p2, p5}, Lcom/android/server/pm/UserVisibilityMediator;->resolveProfileGroupId(IIZ)I

    move-result v0

    .line 254
    .local v0, "profileGroupId":I
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_3f

    .line 255
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v2, "assignUserToDisplayOnStart(%d, %d, %s, %d): actualProfileGroupId=%d"

    .line 256
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p3}, Lcom/android/server/pm/UserManagerInternal;->userStartModeToString(I)Ljava/lang/String;

    move-result-object v5

    .line 257
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v3, v4, v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v3

    .line 255
    invoke-static {v1, v2, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 262
    :cond_3f
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 263
    :try_start_42
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/android/server/pm/UserVisibilityMediator;->getUserVisibilityOnStartLocked(IIII)I

    move-result v2

    .line 265
    .local v2, "result":I
    sget-boolean v3, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v3, :cond_5e

    .line 266
    sget-object v3, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "result of getUserVisibilityOnStartLocked(%s)"

    .line 267
    invoke-static {v2}, Lcom/android/server/pm/UserManagerInternal;->userAssignmentResultToString(I)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 266
    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5e

    .line 332
    .end local v2    # "result":I
    :catchall_5b
    move-exception v2

    goto/16 :goto_139

    .line 269
    .restart local v2    # "result":I
    :cond_5e
    :goto_5e
    const/4 v3, -0x1

    if-eq v2, v3, :cond_64

    const/4 v4, 0x3

    if-ne v2, v4, :cond_66

    :cond_64
    goto/16 :goto_137

    .line 274
    :cond_66
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/android/server/pm/UserVisibilityMediator;->canAssignUserToDisplayLocked(IIII)I

    move-result v4

    .line 276
    .local v4, "mappingResult":I
    sget-boolean v5, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v5, :cond_7e

    .line 277
    sget-object v5, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "mapping result: %s"

    .line 278
    invoke-static {v4}, Lcom/android/server/pm/UserVisibilityMediator;->secondaryDisplayMappingStatusToString(I)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 277
    invoke-static {v5, v6, v7}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 280
    :cond_7e
    if-ne v4, v3, :cond_82

    .line 281
    monitor-exit v1

    return v3

    .line 284
    :cond_82
    invoke-virtual {p0}, Lcom/android/server/pm/UserVisibilityMediator;->getVisibleUsers()Landroid/util/IntArray;

    move-result-object v3

    .line 287
    .local v3, "visibleUsersBefore":Landroid/util/IntArray;
    packed-switch p3, :pswitch_data_13c

    .line 306
    sget-object v5, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "invalid userStartMode passed to assignUserToDisplayOnStart: %d"

    .line 307
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 306
    invoke-static {v5, v6, v7}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_dc

    .line 299
    :pswitch_9a
    iget-object v5, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedInvisibleProfileUserIds:Ljava/util/List;

    if-eqz v5, :cond_dc

    .line 300
    invoke-static {p1, v0}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v5

    if-eqz v5, :cond_dc

    .line 301
    sget-object v5, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v6, "adding user %d to list of invisible profiles"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 302
    iget-object v5, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedInvisibleProfileUserIds:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_dc

    .line 289
    :pswitch_bd
    iput p1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mCurrentUserId:I

    .line 292
    :pswitch_bf
    sget-boolean v5, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v5, :cond_d6

    .line 293
    sget-object v5, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v6, "adding visible user / profile group id mapping (%d -> %d)"

    .line 294
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    .line 293
    invoke-static {v5, v6, v7}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 296
    :cond_d6
    iget-object v5, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    invoke-virtual {v5, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 297
    nop

    .line 311
    :cond_dc
    :goto_dc
    packed-switch v4, :pswitch_data_146

    .line 327
    sget-object v5, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "invalid resut from canAssignUserToDisplayLocked: %d"

    .line 328
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 327
    invoke-static {v5, v6, v7}, Lcom/android/server/utils/Slogf;->wtf(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_119

    .line 319
    :pswitch_f0
    sget-boolean v5, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v5, :cond_119

    .line 323
    sget-object v5, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v6, "don\'t need to update mUsersOnSecondaryDisplays"

    invoke-static {v5, v6}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_119

    .line 313
    :pswitch_fc
    sget-boolean v5, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v5, :cond_113

    .line 314
    sget-object v5, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v6, "adding user / display mapping (%d -> %d)"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 316
    :cond_113
    iget-object v5, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v5, p1, p4}, Landroid/util/SparseIntArray;->put(II)V

    .line 317
    nop

    .line 331
    :cond_119
    :goto_119
    invoke-virtual {p0}, Lcom/android/server/pm/UserVisibilityMediator;->getVisibleUsers()Landroid/util/IntArray;

    move-result-object v5

    move-object v4, v5

    .line 332
    .local v4, "visibleUsersAfter":Landroid/util/IntArray;
    monitor-exit v1
    :try_end_11f
    .catchall {:try_start_42 .. :try_end_11f} :catchall_5b

    .line 334
    invoke-direct {p0, v3, v4}, Lcom/android/server/pm/UserVisibilityMediator;->dispatchVisibilityChanged(Landroid/util/IntArray;Landroid/util/IntArray;)V

    .line 336
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_136

    .line 337
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "returning %s"

    invoke-static {v2}, Lcom/android/server/pm/UserManagerInternal;->userAssignmentResultToString(I)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v1, v5, v6}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 340
    :cond_136
    return v2

    .line 271
    .end local v3    # "visibleUsersBefore":Landroid/util/IntArray;
    .end local v4    # "visibleUsersAfter":Landroid/util/IntArray;
    :goto_137
    :try_start_137
    monitor-exit v1

    return v2

    .line 332
    .end local v2    # "result":I
    :goto_139
    monitor-exit v1
    :try_end_13a
    .catchall {:try_start_137 .. :try_end_13a} :catchall_5b

    throw v2

    nop

    :pswitch_data_13c
    .packed-switch 0x1
        :pswitch_bd
        :pswitch_9a
        :pswitch_bf
    .end packed-switch

    :pswitch_data_146
    .packed-switch 0x1
        :pswitch_fc
        :pswitch_f0
    .end packed-switch
.end method

.method public assignUserToExtraDisplay(II)Z
    .registers 11
    .param p1, "userId"    # I
    .param p2, "displayId"    # I

    .line 538
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_17

    .line 539
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v1, "assignUserToExtraDisplay(%d, %d)"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 541
    :cond_17
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_30

    .line 542
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v2, "assignUserToExtraDisplay(%d, %d): called when not supported"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 543
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 542
    invoke-static {v0, v2, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 544
    return v1

    .line 546
    :cond_30
    const/4 v0, -0x1

    if-ne p2, v0, :cond_47

    .line 547
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v2, "assignUserToExtraDisplay(%d, %d): called with INVALID_DISPLAY"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 548
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 547
    invoke-static {v0, v2, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 549
    return v1

    .line 551
    :cond_47
    if-nez p2, :cond_5d

    .line 552
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v2, "assignUserToExtraDisplay(%d, %d): DEFAULT_DISPLAY is automatically assigned to current user"

    .line 553
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 552
    invoke-static {v0, v2, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 554
    return v1

    .line 557
    :cond_5d
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 558
    :try_start_60
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isUserVisible(I)Z

    move-result v2

    if-nez v2, :cond_7e

    .line 559
    sget-object v2, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v3, "assignUserToExtraDisplay(%d, %d): failed because user is not visible"

    .line 560
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 559
    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 561
    monitor-exit v0

    return v1

    .line 594
    :catchall_7b
    move-exception v1

    goto/16 :goto_118

    .line 563
    :cond_7e
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isStartedVisibleProfileLocked(I)Z

    move-result v2

    if-eqz v2, :cond_99

    .line 564
    sget-object v2, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v3, "assignUserToExtraDisplay(%d, %d): failed because user is a profile"

    .line 565
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 564
    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 566
    monitor-exit v0

    return v1

    .line 569
    :cond_99
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    const/16 v3, -0x2710

    invoke-virtual {v2, p2, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    if-ne v2, p1, :cond_b8

    .line 570
    sget-object v2, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v3, "assignUserToExtraDisplay(%d, %d): failed because user is already assigned to that display"

    .line 571
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 570
    invoke-static {v2, v3, v4}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 572
    monitor-exit v0

    return v1

    .line 576
    :cond_b8
    invoke-direct {p0, p2}, Lcom/android/server/pm/UserVisibilityMediator;->getUserStartedOnDisplay(I)I

    move-result v2

    .line 577
    .local v2, "userAssignedToDisplay":I
    if-eq v2, v3, :cond_d7

    .line 578
    sget-object v3, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v4, "assignUserToExtraDisplay(%d, %d): failed because display was assigned to user %d on start"

    .line 579
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 578
    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 580
    monitor-exit v0

    return v1

    .line 583
    :cond_d7
    iget-object v4, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v4, p1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    move v2, v4

    .line 584
    if-eq v2, v3, :cond_f9

    .line 585
    sget-object v3, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v4, "assignUserToExtraDisplay(%d, %d): failed because user %d was already assigned that extra display"

    .line 586
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 585
    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 587
    monitor-exit v0

    return v1

    .line 589
    :cond_f9
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_110

    .line 590
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v3, "addding %d -> %d to mExtraDisplaysAssignedToUsers"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 591
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 590
    invoke-static {v1, v3, v4}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 593
    :cond_110
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p2, p1}, Landroid/util/SparseIntArray;->put(II)V

    .line 594
    .end local v2    # "userAssignedToDisplay":I
    monitor-exit v0

    .line 595
    const/4 v0, 0x1

    return v0

    .line 594
    :goto_118
    monitor-exit v0
    :try_end_119
    .catchall {:try_start_60 .. :try_end_119} :catchall_7b

    throw v1
.end method

.method public dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;

    .line 1119
    instance-of v0, p1, Landroid/util/IndentingPrintWriter;

    if-eqz v0, :cond_b

    .line 1120
    move-object v0, p1

    check-cast v0, Landroid/util/IndentingPrintWriter;

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserVisibilityMediator;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 1121
    return-void

    .line 1123
    :cond_b
    new-instance v0, Landroid/util/IndentingPrintWriter;

    invoke-direct {v0, p1}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {p0, v0}, Lcom/android/server/pm/UserVisibilityMediator;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 1124
    return-void
.end method

.method public getDisplaysAssignedToUser(I)[I
    .registers 9
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 846
    invoke-virtual {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->getMainDisplayAssignedToUser(I)I

    move-result v0

    .line 847
    .local v0, "mainDisplayId":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1c

    .line 850
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_1a

    .line 851
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v2, "getDisplaysAssignedToUser(): returning null because there is no display assigned to user %d"

    .line 852
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 851
    invoke-static {v1, v2, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 854
    :cond_1a
    const/4 v1, 0x0

    return-object v1

    .line 857
    :cond_1c
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 858
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    if-eqz v2, :cond_6b

    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    .line 859
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-nez v2, :cond_2c

    goto :goto_6b

    .line 863
    :cond_2c
    const/4 v2, 0x0

    .line 864
    .local v2, "count":I
    iget-object v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    new-array v3, v3, [I

    .line 865
    .local v3, "displayIds":[I
    add-int/lit8 v4, v2, 0x1

    .end local v2    # "count":I
    .local v4, "count":I
    aput v0, v3, v2

    .line 866
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3c
    iget-object v5, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    if-ge v2, v5, :cond_5d

    .line 867
    iget-object v5, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    if-ne v5, p1, :cond_5a

    .line 868
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "count":I
    .local v5, "count":I
    iget-object v6, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v6

    aput v6, v3, v4

    move v4, v5

    goto :goto_5a

    .line 883
    .end local v2    # "i":I
    .end local v3    # "displayIds":[I
    .end local v5    # "count":I
    :catchall_58
    move-exception v2

    goto :goto_71

    .line 866
    .restart local v2    # "i":I
    .restart local v3    # "displayIds":[I
    .restart local v4    # "count":I
    :cond_5a
    :goto_5a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    :cond_5d
    nop

    .line 872
    .end local v2    # "i":I
    array-length v2, v3

    if-ne v2, v4, :cond_63

    .line 873
    monitor-exit v1

    return-object v3

    .line 880
    :cond_63
    new-array v2, v4, [I

    .line 881
    .local v2, "results":[I
    const/4 v5, 0x0

    invoke-static {v3, v5, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 882
    monitor-exit v1

    return-object v2

    .line 860
    .end local v2    # "results":[I
    .end local v3    # "displayIds":[I
    .end local v4    # "count":I
    :cond_6b
    :goto_6b
    filled-new-array {v0}, [I

    move-result-object v2

    monitor-exit v1

    return-object v2

    .line 883
    :goto_71
    monitor-exit v1
    :try_end_72
    .catchall {:try_start_1f .. :try_end_72} :catchall_58

    throw v2
.end method

.method public getMainDisplayAssignedToUser(I)I
    .registers 8
    .param p1, "userId"    # I

    .line 814
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isCurrentUserOrRunningProfileOfCurrentUser(I)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_34

    .line 815
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUserOnDefaultDisplayEnabled:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_33

    .line 819
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 820
    :try_start_f
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserVisibilityMediator;->getUserStartedOnDisplay(I)I

    move-result v3

    .line 821
    .local v3, "userStartedOnDefaultDisplay":I
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_30

    .line 822
    const/16 v0, -0x2710

    if-eq v3, v0, :cond_33

    .line 823
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_2f

    .line 824
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string v2, "getMainDisplayAssignedToUser(%d): returning INVALID_DISPLAY for current user user %d was started on DEFAULT_DISPLAY"

    .line 826
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 824
    invoke-static {v0, v2, v4}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 828
    :cond_2f
    return v1

    .line 821
    .end local v3    # "userStartedOnDefaultDisplay":I
    :catchall_30
    move-exception v1

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw v1

    .line 831
    :cond_33
    return v2

    .line 834
    :cond_34
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-nez v0, :cond_39

    .line 835
    return v1

    .line 838
    :cond_39
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 839
    :try_start_3c
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mUsersAssignedToDisplayOnStart:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    monitor-exit v0

    return v1

    .line 840
    :catchall_44
    move-exception v1

    monitor-exit v0
    :try_end_46
    .catchall {:try_start_3c .. :try_end_46} :catchall_44

    throw v1
.end method

.method public getUserAssignedToDisplay(I)I
    .registers 3
    .param p1, "displayId"    # I

    .line 890
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/UserVisibilityMediator;->getUserAssignedToDisplay(IZ)I

    move-result v0

    return v0
.end method

.method public getVisibleUsers()Landroid/util/IntArray;
    .registers 6

    .line 949
    new-instance v0, Landroid/util/IntArray;

    invoke-direct {v0}, Landroid/util/IntArray;-><init>()V

    .line 950
    .local v0, "visibleUsers":Landroid/util/IntArray;
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 951
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    :try_start_9
    iget-object v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_26

    .line 952
    iget-object v3, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    .line 953
    .local v3, "userId":I
    invoke-virtual {p0, v3}, Lcom/android/server/pm/UserVisibilityMediator;->isUserVisible(I)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 954
    invoke-virtual {v0, v3}, Landroid/util/IntArray;->add(I)V

    goto :goto_23

    .line 957
    .end local v2    # "i":I
    .end local v3    # "userId":I
    :catchall_21
    move-exception v2

    goto :goto_29

    .line 951
    .restart local v2    # "i":I
    :cond_23
    :goto_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_26
    nop

    .line 957
    .end local v2    # "i":I
    monitor-exit v1

    .line 958
    return-object v0

    .line 957
    :goto_29
    monitor-exit v1
    :try_end_2a
    .catchall {:try_start_9 .. :try_end_2a} :catchall_21

    throw v2
.end method

.method public isUserVisible(I)Z
    .registers 6
    .param p1, "userId"    # I

    .line 690
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isCurrentUserOrRunningProfileOfCurrentUser(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 694
    const/4 v0, 0x1

    return v0

    .line 697
    :cond_8
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-nez v0, :cond_e

    .line 702
    const/4 v0, 0x0

    return v0

    .line 706
    :cond_e
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 708
    :try_start_11
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_29

    .line 709
    :try_start_14
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    const/16 v3, -0x2710

    invoke-virtual {v2, p1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 710
    .local v2, "profileGroupId":I
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_31

    .line 711
    :try_start_1d
    invoke-static {p1, v2}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 712
    invoke-direct {p0, v2}, Lcom/android/server/pm/UserVisibilityMediator;->isUserAssignedToDisplayOnStartLocked(I)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 715
    .end local v2    # "profileGroupId":I
    :catchall_29
    move-exception v1

    goto :goto_34

    .line 714
    .restart local v2    # "profileGroupId":I
    :cond_2b
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isUserAssignedToDisplayOnStartLocked(I)Z

    move-result v1

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_1d .. :try_end_30} :catchall_29

    return v1

    .line 710
    .end local v2    # "profileGroupId":I
    :catchall_31
    move-exception v2

    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    .end local p0    # "this":Lcom/android/server/pm/UserVisibilityMediator;
    .end local p1    # "userId":I
    :try_start_33
    throw v2

    .line 715
    .restart local p0    # "this":Lcom/android/server/pm/UserVisibilityMediator;
    .restart local p1    # "userId":I
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_33 .. :try_end_35} :catchall_29

    throw v1
.end method

.method public isUserVisible(II)Z
    .registers 8
    .param p1, "userId"    # I
    .param p2, "displayId"    # I

    .line 761
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_5

    .line 762
    return v1

    .line 770
    :cond_5
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->isCurrentUserOrRunningProfileOfCurrentUser(I)Z

    move-result v0

    if-eqz v0, :cond_13

    if-eqz p2, :cond_11

    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-nez v0, :cond_13

    .line 776
    :cond_11
    const/4 v0, 0x1

    return v0

    .line 779
    :cond_13
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    if-nez v0, :cond_30

    .line 780
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_2f

    .line 781
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "isUserVisible(%d, %d): returning false as device does not support visible background users"

    .line 782
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 781
    invoke-static {v0, v2, v3}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 784
    :cond_2f
    return v1

    .line 787
    :cond_30
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 789
    :try_start_33
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_4b

    .line 790
    :try_start_36
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mStartedVisibleProfileGroupIds:Landroid/util/SparseIntArray;

    const/16 v3, -0x2710

    invoke-virtual {v2, p1, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 791
    .local v2, "profileGroupId":I
    monitor-exit v1
    :try_end_3f
    .catchall {:try_start_36 .. :try_end_3f} :catchall_53

    .line 792
    :try_start_3f
    invoke-static {p1, v2}, Lcom/android/server/pm/UserVisibilityMediator;->isProfile(II)Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 793
    invoke-direct {p0, v2, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isFullUserVisibleOnBackgroundLocked(II)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 796
    .end local v2    # "profileGroupId":I
    :catchall_4b
    move-exception v1

    goto :goto_56

    .line 795
    .restart local v2    # "profileGroupId":I
    :cond_4d
    invoke-direct {p0, p1, p2}, Lcom/android/server/pm/UserVisibilityMediator;->isFullUserVisibleOnBackgroundLocked(II)Z

    move-result v1

    monitor-exit v0
    :try_end_52
    .catchall {:try_start_3f .. :try_end_52} :catchall_4b

    return v1

    .line 791
    .end local v2    # "profileGroupId":I
    :catchall_53
    move-exception v2

    :try_start_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    .end local p0    # "this":Lcom/android/server/pm/UserVisibilityMediator;
    .end local p1    # "userId":I
    .end local p2    # "displayId":I
    :try_start_55
    throw v2

    .line 796
    .restart local p0    # "this":Lcom/android/server/pm/UserVisibilityMediator;
    .restart local p1    # "userId":I
    .restart local p2    # "displayId":I
    :goto_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_55 .. :try_end_57} :catchall_4b

    throw v1
.end method

.method onSystemUserVisibilityChanged(Z)V
    .registers 4
    .param p1, "visible"    # Z

    .line 990
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/pm/UserVisibilityMediator;->dispatchVisibilityChanged(Ljava/util/concurrent/CopyOnWriteArrayList;IZ)V

    .line 991
    return-void
.end method

.method public removeListener(Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;)V
    .registers 5
    .param p1, "listener"    # Lcom/android/server/pm/UserManagerInternal$UserVisibilityListener;

    .line 977
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_10

    .line 978
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "removing listener %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 980
    :cond_10
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 981
    :try_start_13
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 982
    monitor-exit v0

    .line 983
    return-void

    .line 982
    :catchall_1a
    move-exception v1

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public unassignUserFromDisplayOnStop(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 634
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_14

    .line 635
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "unassignUserFromDisplayOnStop(%d)"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 638
    :cond_14
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 639
    :try_start_17
    invoke-virtual {p0}, Lcom/android/server/pm/UserVisibilityMediator;->getVisibleUsers()Landroid/util/IntArray;

    move-result-object v1

    .line 641
    .local v1, "visibleUsersBefore":Landroid/util/IntArray;
    invoke-direct {p0, p1}, Lcom/android/server/pm/UserVisibilityMediator;->unassignUserFromAllDisplaysOnStopLocked(I)V

    .line 643
    invoke-virtual {p0}, Lcom/android/server/pm/UserVisibilityMediator;->getVisibleUsers()Landroid/util/IntArray;

    move-result-object v2

    .line 644
    .local v2, "visibleUsersAfter":Landroid/util/IntArray;
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_27

    .line 645
    invoke-direct {p0, v1, v2}, Lcom/android/server/pm/UserVisibilityMediator;->dispatchVisibilityChanged(Landroid/util/IntArray;Landroid/util/IntArray;)V

    .line 646
    return-void

    .line 644
    .end local v1    # "visibleUsersBefore":Landroid/util/IntArray;
    .end local v2    # "visibleUsersAfter":Landroid/util/IntArray;
    :catchall_27
    move-exception v1

    :try_start_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw v1
.end method

.method public unassignUserFromExtraDisplay(II)Z
    .registers 11
    .param p1, "userId"    # I
    .param p2, "displayId"    # I

    .line 602
    sget-boolean v0, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v0, :cond_18

    .line 603
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "unassignUserFromExtraDisplay(%d, %d)"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 605
    :cond_18
    iget-boolean v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mVisibleBackgroundUsersEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_32

    .line 606
    sget-object v0, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "unassignUserFromExtraDisplay(%d, %d): called when not supported"

    .line 607
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 606
    invoke-static {v0, v2, v3}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 608
    return v1

    .line 610
    :cond_32
    iget-object v0, p0, Lcom/android/server/pm/UserVisibilityMediator;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 611
    :try_start_35
    iget-object v2, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    const/16 v3, -0x2710

    invoke-virtual {v2, p2, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 612
    .local v2, "assignedUserId":I
    if-ne v2, v3, :cond_57

    .line 613
    sget-object v3, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "unassignUserFromExtraDisplay(%d, %d): not assigned to any user"

    .line 614
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    .line 613
    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 615
    monitor-exit v0

    return v1

    .line 626
    .end local v2    # "assignedUserId":I
    :catchall_55
    move-exception v1

    goto :goto_8f

    .line 617
    .restart local v2    # "assignedUserId":I
    :cond_57
    if-eq v2, p1, :cond_73

    .line 618
    sget-object v3, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "unassignUserFromExtraDisplay(%d, %d): was assigned to user %d"

    .line 619
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 618
    invoke-static {v3, v4, v5}, Lcom/android/server/utils/Slogf;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 620
    monitor-exit v0

    return v1

    .line 622
    :cond_73
    sget-boolean v1, Lcom/android/server/pm/UserVisibilityMediator;->DBG:Z

    if-eqz v1, :cond_87

    .line 623
    sget-object v1, Lcom/android/server/pm/UserVisibilityMediator;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "removing %d from map"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/android/server/utils/Slogf;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 625
    :cond_87
    iget-object v1, p0, Lcom/android/server/pm/UserVisibilityMediator;->mExtraDisplaysAssignedToUsers:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseIntArray;->delete(I)V

    .line 626
    .end local v2    # "assignedUserId":I
    monitor-exit v0

    .line 627
    const/4 v0, 0x1

    return v0

    .line 626
    :goto_8f
    monitor-exit v0
    :try_end_90
    .catchall {:try_start_35 .. :try_end_90} :catchall_55

    throw v1
.end method
