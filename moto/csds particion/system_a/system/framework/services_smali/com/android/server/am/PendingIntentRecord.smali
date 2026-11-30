.class public final Lcom/android/server/am/PendingIntentRecord;
.super Landroid/content/IIntentSender$Stub;
.source "PendingIntentRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/PendingIntentRecord$Key;,
        Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;,
        Lcom/android/server/am/PendingIntentRecord$CancellationReason;
    }
.end annotation


# static fields
.field public static final CANCEL_REASON_HOSTING_ACTIVITY_DESTROYED:I = 0x10

.field public static final CANCEL_REASON_NULL:I = 0x0

.field public static final CANCEL_REASON_ONE_SHOT_SENT:I = 0x40

.field public static final CANCEL_REASON_OWNER_CANCELED:I = 0x8

.field public static final CANCEL_REASON_OWNER_FORCE_STOPPED:I = 0x4

.field public static final CANCEL_REASON_OWNER_UNINSTALLED:I = 0x2

.field public static final CANCEL_REASON_SUPERSEDED:I = 0x20

.field public static final CANCEL_REASON_USER_STOPPED:I = 0x1

.field private static final DEFAULT_RESCIND_BAL_PRIVILEGES_FROM_PENDING_INTENT_SENDER:J = 0xe94e127L

.field public static final FLAG_ACTIVITY_SENDER:I = 0x1

.field public static final FLAG_BROADCAST_SENDER:I = 0x2

.field public static final FLAG_SERVICE_SENDER:I = 0x4

.field private static final TAG:Ljava/lang/String; = "ActivityManager"


# instance fields
.field cancelReason:I

.field canceled:Z

.field final controller:Lcom/android/server/am/PendingIntentController;

.field final key:Lcom/android/server/am/PendingIntentRecord$Key;

.field lastTag:Ljava/lang/String;

.field lastTagPrefix:Ljava/lang/String;

.field private mAllowBgActivityStartsForActivitySender:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private mAllowBgActivityStartsForBroadcastSender:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private mAllowBgActivityStartsForServiceSender:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private mAllowlistDuration:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;",
            ">;"
        }
    .end annotation
.end field

.field private mCancelCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/android/internal/os/IResultReceiver;",
            ">;"
        }
    .end annotation
.end field

.field public final ref:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/android/server/am/PendingIntentRecord;",
            ">;"
        }
    .end annotation
.end field

.field sent:Z

.field stringName:Ljava/lang/String;

.field final uid:I


# direct methods
.method public static synthetic $r8$lambda$n7a96RwVvewtpifhQ2aQt1qSbXo(Lcom/android/server/am/PendingIntentRecord;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/am/PendingIntentRecord;->completeFinalize()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/am/PendingIntentController;Lcom/android/server/am/PendingIntentRecord$Key;I)V
    .registers 5
    .param p1, "_controller"    # Lcom/android/server/am/PendingIntentController;
    .param p2, "_k"    # Lcom/android/server/am/PendingIntentRecord$Key;
    .param p3, "_u"    # I

    .line 284
    invoke-direct {p0}, Landroid/content/IIntentSender$Stub;-><init>()V

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/am/PendingIntentRecord;->sent:Z

    .line 115
    iput-boolean v0, p0, Lcom/android/server/am/PendingIntentRecord;->canceled:Z

    .line 116
    iput v0, p0, Lcom/android/server/am/PendingIntentRecord;->cancelReason:I

    .line 124
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForActivitySender:Landroid/util/ArraySet;

    .line 125
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForBroadcastSender:Landroid/util/ArraySet;

    .line 126
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForServiceSender:Landroid/util/ArraySet;

    .line 285
    iput-object p1, p0, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    .line 286
    iput-object p2, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    .line 287
    iput p3, p0, Lcom/android/server/am/PendingIntentRecord;->uid:I

    .line 288
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->ref:Ljava/lang/ref/WeakReference;

    .line 289
    return-void
.end method

.method static cancelReasonToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "cancelReason"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 761
    sparse-switch p0, :sswitch_data_1e

    .line 770
    const-string v0, "UNKNOWN"

    goto :goto_1d

    .line 769
    :sswitch_6
    const-string v0, "ONE_SHOT_SENT"

    goto :goto_1d

    .line 768
    :sswitch_9
    const-string v0, "SUPERSEDED"

    goto :goto_1d

    .line 767
    :sswitch_c
    const-string v0, "HOSTING_ACTIVITY_DESTROYED"

    goto :goto_1d

    .line 766
    :sswitch_f
    const-string v0, "OWNER_CANCELED"

    goto :goto_1d

    .line 765
    :sswitch_12
    const-string v0, "OWNER_FORCE_STOPPED"

    goto :goto_1d

    .line 764
    :sswitch_15
    const-string v0, "OWNER_UNINSTALLED"

    goto :goto_1d

    .line 763
    :sswitch_18
    const-string v0, "USER_STOPPED"

    goto :goto_1d

    .line 762
    :sswitch_1b
    const-string v0, "NULL"

    .line 761
    :goto_1d
    return-object v0

    :sswitch_data_1e
    .sparse-switch
        0x0 -> :sswitch_1b
        0x1 -> :sswitch_18
        0x2 -> :sswitch_15
        0x4 -> :sswitch_12
        0x8 -> :sswitch_f
        0x10 -> :sswitch_c
        0x20 -> :sswitch_9
        0x40 -> :sswitch_6
    .end sparse-switch
.end method

.method private completeFinalize()V
    .registers 5

    .line 750
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 751
    :try_start_5
    iget-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentController;->mIntentSenderRecords:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 752
    .local v1, "current":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/android/server/am/PendingIntentRecord;>;"
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->ref:Ljava/lang/ref/WeakReference;

    if-ne v1, v2, :cond_26

    .line 753
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v2, v2, Lcom/android/server/am/PendingIntentController;->mIntentSenderRecords:Ljava/util/HashMap;

    iget-object v3, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 754
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    invoke-virtual {v2, p0}, Lcom/android/server/am/PendingIntentController;->decrementUidStatLocked(Lcom/android/server/am/PendingIntentRecord;)V

    goto :goto_26

    .line 756
    .end local v1    # "current":Ljava/lang/ref/WeakReference;, "Ljava/lang/ref/WeakReference<Lcom/android/server/am/PendingIntentRecord;>;"
    :catchall_24
    move-exception v1

    goto :goto_28

    :cond_26
    :goto_26
    monitor-exit v0

    .line 757
    return-void

    .line 756
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_24

    throw v1
.end method

.method public static getBackgroundStartPrivilegesAllowedByCaller(Landroid/app/ActivityOptions;ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;
    .registers 4
    .param p0, "activityOptions"    # Landroid/app/ActivityOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "callingUid"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 400
    if-nez p0, :cond_7

    .line 403
    invoke-static {p1, p2}, Lcom/android/server/am/PendingIntentRecord;->getDefaultBackgroundStartPrivileges(ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0

    return-object v0

    .line 405
    :cond_7
    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/android/server/am/PendingIntentRecord;->getBackgroundStartPrivilegesAllowedByCaller(Landroid/os/Bundle;ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0

    return-object v0
.end method

.method private static getBackgroundStartPrivilegesAllowedByCaller(Landroid/os/Bundle;ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;
    .registers 5
    .param p0, "options"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "callingUid"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 411
    if-nez p0, :cond_7

    .line 412
    invoke-static {p1, p2}, Lcom/android/server/am/PendingIntentRecord;->getDefaultBackgroundStartPrivileges(ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0

    return-object v0

    .line 414
    :cond_7
    const-string v0, "android.pendingIntent.backgroundActivityAllowed"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    packed-switch v0, :pswitch_data_1c

    .line 423
    :pswitch_11
    sget-object v0, Landroid/app/BackgroundStartPrivileges;->ALLOW_BAL:Landroid/app/BackgroundStartPrivileges;

    return-object v0

    .line 417
    :pswitch_14
    sget-object v0, Landroid/app/BackgroundStartPrivileges;->NONE:Landroid/app/BackgroundStartPrivileges;

    return-object v0

    .line 419
    :pswitch_17
    invoke-static {p1, p2}, Lcom/android/server/am/PendingIntentRecord;->getDefaultBackgroundStartPrivileges(ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0

    return-object v0

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_17
        :pswitch_11
        :pswitch_14
    .end packed-switch
.end method

.method private getBackgroundStartPrivilegesForActivitySender(Landroid/os/IBinder;)Landroid/app/BackgroundStartPrivileges;
    .registers 3
    .param p1, "allowlistToken"    # Landroid/os/IBinder;

    .line 718
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForActivitySender:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 719
    invoke-static {p1}, Landroid/app/BackgroundStartPrivileges;->allowBackgroundActivityStarts(Landroid/os/IBinder;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0

    goto :goto_f

    .line 720
    :cond_d
    sget-object v0, Landroid/app/BackgroundStartPrivileges;->NONE:Landroid/app/BackgroundStartPrivileges;

    .line 718
    :goto_f
    return-object v0
.end method

.method private getBackgroundStartPrivilegesForActivitySender(Landroid/util/ArraySet;Landroid/os/IBinder;Landroid/os/Bundle;I)Landroid/app/BackgroundStartPrivileges;
    .registers 6
    .param p2, "allowlistToken"    # Landroid/os/IBinder;
    .param p3, "options"    # Landroid/os/Bundle;
    .param p4, "callingUid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Landroid/os/IBinder;",
            ">;",
            "Landroid/os/IBinder;",
            "Landroid/os/Bundle;",
            "I)",
            "Landroid/app/BackgroundStartPrivileges;"
        }
    .end annotation

    .line 726
    .local p1, "allowedTokenSet":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/os/IBinder;>;"
    invoke-virtual {p1, p2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 727
    invoke-static {p2}, Landroid/app/BackgroundStartPrivileges;->allowBackgroundActivityStarts(Landroid/os/IBinder;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0

    return-object v0

    .line 731
    :cond_b
    iget v0, p0, Lcom/android/server/am/PendingIntentRecord;->uid:I

    if-eq v0, p4, :cond_1f

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentController;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v0, p4}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isUidForeground(I)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 732
    const/4 v0, 0x0

    invoke-static {p3, p4, v0}, Lcom/android/server/am/PendingIntentRecord;->getBackgroundStartPrivilegesAllowedByCaller(Landroid/os/Bundle;ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0

    return-object v0

    .line 734
    :cond_1f
    sget-object v0, Landroid/app/BackgroundStartPrivileges;->NONE:Landroid/app/BackgroundStartPrivileges;

    return-object v0
.end method

.method public static getDefaultBackgroundStartPrivileges(ILjava/lang/String;)Landroid/app/BackgroundStartPrivileges;
    .registers 5
    .param p0, "callingUid"    # I
    .param p1, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.READ_COMPAT_CHANGE_CONFIG",
            "android.permission.LOG_COMPAT_CHANGE"
        }
    .end annotation

    .line 440
    if-eqz p0, :cond_6

    const/16 v0, 0x3e8

    if-ne p0, v0, :cond_7

    :cond_6
    goto :goto_22

    .line 444
    :cond_7
    const-wide/32 v0, 0xe94e127

    if-eqz p1, :cond_15

    .line 446
    invoke-static {p0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 444
    invoke-static {v0, v1, p1, v2}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    goto :goto_19

    .line 446
    :cond_15
    invoke-static {v0, v1, p0}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result v0

    :goto_19
    nop

    .line 448
    .local v0, "isChangeEnabledForApp":Z
    if-eqz v0, :cond_1f

    .line 449
    sget-object v1, Landroid/app/BackgroundStartPrivileges;->ALLOW_FGS:Landroid/app/BackgroundStartPrivileges;

    return-object v1

    .line 451
    :cond_1f
    sget-object v1, Landroid/app/BackgroundStartPrivileges;->ALLOW_BAL:Landroid/app/BackgroundStartPrivileges;

    return-object v1

    .line 442
    .end local v0    # "isChangeEnabledForApp":Z
    :goto_22
    sget-object v0, Landroid/app/BackgroundStartPrivileges;->ALLOW_FGS:Landroid/app/BackgroundStartPrivileges;

    return-object v0
.end method

.method public static isPendingIntentBalAllowedByPermission(Landroid/app/ActivityOptions;)Z
    .registers 2
    .param p0, "activityOptions"    # Landroid/app/ActivityOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 387
    if-nez p0, :cond_4

    .line 388
    const/4 v0, 0x0

    return v0

    .line 390
    :cond_4
    invoke-virtual {p0}, Landroid/app/ActivityOptions;->isPendingIntentBackgroundActivityLaunchAllowedByPermission()Z

    move-result v0

    return v0
.end method


# virtual methods
.method clearAllowBgActivityStarts(Landroid/os/IBinder;)V
    .registers 4
    .param p1, "token"    # Landroid/os/IBinder;

    .line 326
    if-nez p1, :cond_3

    return-void

    .line 327
    :cond_3
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForActivitySender:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 328
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForBroadcastSender:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 329
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForServiceSender:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 330
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    if-eqz v0, :cond_27

    .line 331
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;

    .line 332
    .local v0, "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    if-eqz v0, :cond_27

    iget v1, v0, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->type:I

    if-nez v1, :cond_27

    .line 334
    const/4 v1, 0x1

    iput v1, v0, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->type:I

    .line 337
    .end local v0    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    :cond_27
    return-void
.end method

.method public detachCancelListenersLocked()Landroid/os/RemoteCallbackList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/android/internal/os/IResultReceiver;",
            ">;"
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    .line 358
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/android/internal/os/IResultReceiver;>;"
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    .line 359
    return-object v0
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 775
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "uid="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/PendingIntentRecord;->uid:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 776
    const-string v0, " packageName="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 777
    const-string v0, " featureId="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->featureId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 778
    const-string v0, " type="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    invoke-virtual {v0}, Lcom/android/server/am/PendingIntentRecord$Key;->typeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 779
    const-string v0, " flags=0x"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->flags:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 780
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->activity:Landroid/os/IBinder;

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->who:Ljava/lang/String;

    if-eqz v0, :cond_6b

    .line 781
    :cond_50
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "activity="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->activity:Landroid/os/IBinder;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 782
    const-string v0, " who="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->who:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 784
    :cond_6b
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestCode:I

    if-nez v0, :cond_77

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestResolvedType:Ljava/lang/String;

    if-eqz v0, :cond_93

    .line 785
    :cond_77
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "requestCode="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestCode:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 786
    const-string v0, " requestResolvedType="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestResolvedType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 788
    :cond_93
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestIntent:Landroid/content/Intent;

    if-eqz v0, :cond_af

    .line 789
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "requestIntent="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 790
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestIntent:Landroid/content/Intent;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v2, v1}, Landroid/content/Intent;->toShortString(ZZZZ)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 792
    :cond_af
    iget-boolean v0, p0, Lcom/android/server/am/PendingIntentRecord;->sent:Z

    if-nez v0, :cond_b7

    iget-boolean v0, p0, Lcom/android/server/am/PendingIntentRecord;->canceled:Z

    if-eqz v0, :cond_dd

    .line 793
    :cond_b7
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "sent="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/am/PendingIntentRecord;->sent:Z

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 794
    const-string v0, " canceled="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/am/PendingIntentRecord;->canceled:Z

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 795
    const-string v0, " cancelReason="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/am/PendingIntentRecord;->cancelReason:I

    invoke-static {v0}, Lcom/android/server/am/PendingIntentRecord;->cancelReasonToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 797
    :cond_dd
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    if-eqz v0, :cond_141

    .line 798
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 799
    const-string v0, "allowlistDuration="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 800
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_ea
    iget-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_13d

    .line 801
    if-eqz v0, :cond_f9

    .line 802
    const-string v1, ", "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 804
    :cond_f9
    iget-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;

    .line 805
    .local v1, "entry":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 806
    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 807
    iget-wide v2, v1, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->duration:J

    invoke-static {v2, v3, p1}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 808
    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 809
    iget v3, v1, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->type:I

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->print(I)V

    .line 810
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 811
    iget v3, v1, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->reasonCode:I

    invoke-static {v3}, Landroid/os/PowerWhitelistManager;->reasonCodeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 812
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 813
    iget-object v2, v1, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->reason:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 800
    .end local v1    # "entry":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    add-int/lit8 v0, v0, 0x1

    goto :goto_ea

    :cond_13d
    nop

    .line 815
    .end local v0    # "i":I
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 817
    :cond_141
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    if-eqz v0, :cond_173

    .line 818
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "mCancelCallbacks:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 819
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_14f
    iget-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    if-ge v0, v1, :cond_173

    .line 820
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "  #"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(I)V

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 821
    iget-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackItem(I)Landroid/os/IInterface;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 819
    add-int/lit8 v0, v0, 0x1

    goto :goto_14f

    .line 824
    .end local v0    # "i":I
    :cond_173
    return-void
.end method

.method protected finalize()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 740
    :try_start_0
    iget-boolean v0, p0, Lcom/android/server/am/PendingIntentRecord;->canceled:Z

    if-nez v0, :cond_17

    .line 741
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentController;->mH:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/am/PendingIntentRecord$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/am/PendingIntentRecord$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, p0}, Lcom/android/internal/util/function/pooled/PooledLambda;->obtainMessage(Ljava/util/function/Consumer;Ljava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    goto :goto_17

    .line 745
    :catchall_15
    move-exception v0

    goto :goto_1c

    :cond_17
    :goto_17
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 746
    nop

    .line 747
    return-void

    .line 745
    :goto_1c
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 746
    throw v0
.end method

.method getAllowlistDurationLocked(Landroid/os/IBinder;)Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .registers 3
    .param p1, "allowlistToken"    # Landroid/os/IBinder;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 309
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;

    return-object v0
.end method

.method public registerCancelListenerLocked(Lcom/android/internal/os/IResultReceiver;)V
    .registers 3
    .param p1, "receiver"    # Lcom/android/internal/os/IResultReceiver;

    .line 340
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_b

    .line 341
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    .line 343
    :cond_b
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 344
    return-void
.end method

.method public send(ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 22
    .param p1, "code"    # I
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "allowlistToken"    # Landroid/os/IBinder;
    .param p5, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p6, "requiredPermission"    # Ljava/lang/String;
    .param p7, "options"    # Landroid/os/Bundle;

    .line 364
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v1, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v13, p7

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/PendingIntentRecord;->sendInner(Landroid/app/IApplicationThread;ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)I

    .line 366
    return-void
.end method

.method public send(Landroid/app/IApplicationThread;ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 23
    .param p1, "caller"    # Landroid/app/IApplicationThread;
    .param p2, "code"    # I
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "resolvedType"    # Ljava/lang/String;
    .param p5, "allowlistToken"    # Landroid/os/IBinder;
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p7, "requiredPermission"    # Ljava/lang/String;
    .param p8, "options"    # Landroid/os/Bundle;

    .line 371
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v13, p8

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/PendingIntentRecord;->sendInner(Landroid/app/IApplicationThread;ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)I

    .line 373
    return-void
.end method

.method public sendInner(ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)I
    .registers 27
    .param p1, "code"    # I
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resolvedType"    # Ljava/lang/String;
    .param p4, "allowlistToken"    # Landroid/os/IBinder;
    .param p5, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p6, "requiredPermission"    # Ljava/lang/String;
    .param p7, "resultTo"    # Landroid/os/IBinder;
    .param p8, "resultWho"    # Ljava/lang/String;
    .param p9, "requestCode"    # I
    .param p10, "flagsMask"    # I
    .param p11, "flagsValues"    # I
    .param p12, "options"    # Landroid/os/Bundle;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 459
    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/PendingIntentRecord;->sendInner(Landroid/app/IApplicationThread;ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method public sendInner(Landroid/app/IApplicationThread;ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)I
    .registers 58
    .param p1, "caller"    # Landroid/app/IApplicationThread;
    .param p2, "code"    # I
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "resolvedType"    # Ljava/lang/String;
    .param p5, "allowlistToken"    # Landroid/os/IBinder;
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p7, "requiredPermission"    # Ljava/lang/String;
    .param p8, "resultTo"    # Landroid/os/IBinder;
    .param p9, "resultWho"    # Ljava/lang/String;
    .param p10, "requestCode"    # I
    .param p11, "flagsMask"    # I
    .param p12, "flagsValues"    # I
    .param p13, "options"    # Landroid/os/Bundle;

    .line 468
    move-object/from16 v15, p0

    move-object/from16 v14, p3

    move-object/from16 v13, p5

    move-object/from16 v12, p13

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    .line 469
    .local v11, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v21

    .line 471
    .local v21, "callingPid":I
    const/4 v0, 0x1

    if-eqz v14, :cond_16

    invoke-virtual {v14, v0}, Landroid/content/Intent;->setDefusable(Z)V

    .line 472
    :cond_16
    if-eqz v12, :cond_1b

    invoke-virtual {v12, v0}, Landroid/os/Bundle;->setDefusable(Z)V

    .line 474
    :cond_1b
    const/4 v1, 0x0

    .line 475
    .local v1, "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    const/4 v2, 0x0

    .line 476
    .local v2, "finalIntent":Landroid/content/Intent;
    const/4 v3, 0x0

    .line 477
    .local v3, "allIntents":[Landroid/content/Intent;
    const/4 v4, 0x0

    .line 478
    .local v4, "allResolvedTypes":[Ljava/lang/String;
    const/4 v5, 0x0

    .line 479
    .local v5, "mergedOptions":Lcom/android/server/wm/SafeActivityOptions;
    iget-object v6, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v6, v6, Lcom/android/server/am/PendingIntentController;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 480
    :try_start_25
    iget-boolean v7, v15, Lcom/android/server/am/PendingIntentRecord;->canceled:Z
    :try_end_27
    .catchall {:try_start_25 .. :try_end_27} :catchall_55f

    const/16 v10, -0x60

    const/4 v8, 0x2

    if-eqz v7, :cond_56

    .line 481
    :try_start_2c
    iget v0, v15, Lcom/android/server/am/PendingIntentRecord;->cancelReason:I

    const/4 v7, 0x4

    if-ne v0, v7, :cond_54

    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentController;->mAmInternal:Landroid/app/ActivityManagerInternal;

    .line 482
    invoke-virtual {v0, v11}, Landroid/app/ActivityManagerInternal;->getUidProcessState(I)I

    move-result v0

    if-ne v0, v8, :cond_54

    .line 484
    const-string v0, "app.value_force_stop_cancelled_pi_sent_from_top_per_caller"

    invoke-static {v0, v11}, Lcom/android/modules/expresslog/Counter;->logIncrementWithUid(Ljava/lang/String;I)V

    .line 487
    const-string v0, "app.value_force_stop_cancelled_pi_sent_from_top_per_owner"

    iget v7, v15, Lcom/android/server/am/PendingIntentRecord;->uid:I

    invoke-static {v0, v7}, Lcom/android/modules/expresslog/Counter;->logIncrementWithUid(Ljava/lang/String;I)V

    goto :goto_54

    .line 572
    :catchall_48
    move-exception v0

    move-object/from16 v31, p4

    move/from16 v32, p11

    move/from16 v33, p12

    move/from16 v22, v11

    move-object v11, v15

    goto/16 :goto_56b

    .line 491
    :cond_54
    :goto_54
    monitor-exit v6
    :try_end_55
    .catchall {:try_start_2c .. :try_end_55} :catchall_48

    return v10

    .line 494
    :cond_56
    :try_start_56
    iput-boolean v0, v15, Lcom/android/server/am/PendingIntentRecord;->sent:Z

    .line 495
    iget-object v7, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v7, v7, Lcom/android/server/am/PendingIntentRecord$Key;->flags:I
    :try_end_5c
    .catchall {:try_start_56 .. :try_end_5c} :catchall_55f

    const/high16 v9, 0x40000000    # 2.0f

    and-int/2addr v7, v9

    const/16 v9, 0x40

    if-eqz v7, :cond_68

    .line 496
    :try_start_63
    iget-object v7, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    invoke-virtual {v7, v15, v0, v9}, Lcom/android/server/am/PendingIntentController;->cancelIntentSender(Lcom/android/server/am/PendingIntentRecord;ZI)V
    :try_end_68
    .catchall {:try_start_63 .. :try_end_68} :catchall_48

    .line 499
    :cond_68
    :try_start_68
    iget-object v7, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v7, v7, Lcom/android/server/am/PendingIntentRecord$Key;->requestIntent:Landroid/content/Intent;
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_55f

    if-eqz v7, :cond_78

    :try_start_6e
    new-instance v7, Landroid/content/Intent;

    iget-object v10, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v10, v10, Lcom/android/server/am/PendingIntentRecord$Key;->requestIntent:Landroid/content/Intent;

    invoke-direct {v7, v10}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V
    :try_end_77
    .catchall {:try_start_6e .. :try_end_77} :catchall_48

    goto :goto_7d

    :cond_78
    :try_start_78
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V
    :try_end_7d
    .catchall {:try_start_78 .. :try_end_7d} :catchall_55f

    :goto_7d
    move-object v10, v7

    .line 501
    .end local v2    # "finalIntent":Landroid/content/Intent;
    .local v10, "finalIntent":Landroid/content/Intent;
    :try_start_7e
    iget-object v2, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v2, v2, Lcom/android/server/am/PendingIntentRecord$Key;->flags:I
    :try_end_82
    .catchall {:try_start_7e .. :try_end_82} :catchall_551

    const/high16 v7, 0x4000000

    and-int/2addr v2, v7

    if-eqz v2, :cond_89

    move v2, v0

    goto :goto_8a

    :cond_89
    const/4 v2, 0x0

    .line 502
    .local v2, "immutable":Z
    :goto_8a
    if-nez v2, :cond_ea

    .line 503
    if-eqz v14, :cond_b0

    .line 504
    :try_start_8e
    iget-object v9, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v9, v9, Lcom/android/server/am/PendingIntentRecord$Key;->flags:I

    invoke-virtual {v10, v14, v9}, Landroid/content/Intent;->fillIn(Landroid/content/Intent;I)I

    move-result v9

    .line 505
    .local v9, "changes":I
    and-int/lit8 v18, v9, 0x2

    if-nez v18, :cond_ac

    .line 506
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestResolvedType:Ljava/lang/String;
    :try_end_9e
    .catchall {:try_start_8e .. :try_end_9e} :catchall_9f

    .end local p4    # "resolvedType":Ljava/lang/String;
    .local v0, "resolvedType":Ljava/lang/String;
    goto :goto_ae

    .line 572
    .end local v0    # "resolvedType":Ljava/lang/String;
    .end local v2    # "immutable":Z
    .end local v9    # "changes":I
    .restart local p4    # "resolvedType":Ljava/lang/String;
    :catchall_9f
    move-exception v0

    move-object/from16 v31, p4

    move/from16 v32, p11

    move/from16 v33, p12

    move-object v2, v10

    move/from16 v22, v11

    move-object v11, v15

    goto/16 :goto_56b

    .line 505
    .restart local v2    # "immutable":Z
    .restart local v9    # "changes":I
    :cond_ac
    move-object/from16 v0, p4

    .line 508
    .end local v9    # "changes":I
    .end local p4    # "resolvedType":Ljava/lang/String;
    .restart local v0    # "resolvedType":Ljava/lang/String;
    :goto_ae
    move-object v9, v0

    goto :goto_b5

    .line 509
    .end local v0    # "resolvedType":Ljava/lang/String;
    .restart local p4    # "resolvedType":Ljava/lang/String;
    :cond_b0
    :try_start_b0
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestResolvedType:Ljava/lang/String;
    :try_end_b4
    .catchall {:try_start_b0 .. :try_end_b4} :catchall_db

    .end local p4    # "resolvedType":Ljava/lang/String;
    .restart local v0    # "resolvedType":Ljava/lang/String;
    move-object v9, v0

    .line 511
    .end local v0    # "resolvedType":Ljava/lang/String;
    .local v9, "resolvedType":Ljava/lang/String;
    :goto_b5
    move/from16 v8, p11

    and-int/lit16 v8, v8, -0xc4

    .line 512
    .end local p11    # "flagsMask":I
    .local v8, "flagsMask":I
    and-int v19, p12, v8

    .line 513
    .end local p12    # "flagsValues":I
    .local v19, "flagsValues":I
    :try_start_bb
    invoke-virtual {v10}, Landroid/content/Intent;->getFlags()I

    move-result v20

    not-int v0, v8

    and-int v0, v20, v0

    or-int v0, v0, v19

    invoke-virtual {v10, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
    :try_end_c7
    .catchall {:try_start_bb .. :try_end_c7} :catchall_ce

    move/from16 v32, v8

    move-object/from16 v31, v9

    move/from16 v33, v19

    goto :goto_f6

    .line 572
    .end local v2    # "immutable":Z
    :catchall_ce
    move-exception v0

    move/from16 v32, v8

    move-object/from16 v31, v9

    move-object v2, v10

    move/from16 v22, v11

    move-object v11, v15

    move/from16 v33, v19

    goto/16 :goto_56b

    .end local v8    # "flagsMask":I
    .end local v9    # "resolvedType":Ljava/lang/String;
    .end local v19    # "flagsValues":I
    .restart local p4    # "resolvedType":Ljava/lang/String;
    .restart local p11    # "flagsMask":I
    .restart local p12    # "flagsValues":I
    :catchall_db
    move-exception v0

    move/from16 v8, p11

    move-object/from16 v31, p4

    move/from16 v33, p12

    move/from16 v32, v8

    move-object v2, v10

    move/from16 v22, v11

    move-object v11, v15

    goto/16 :goto_56b

    .line 515
    .restart local v2    # "immutable":Z
    :cond_ea
    move/from16 v8, p11

    :try_start_ec
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->requestResolvedType:Ljava/lang/String;
    :try_end_f0
    .catchall {:try_start_ec .. :try_end_f0} :catchall_545

    .end local p4    # "resolvedType":Ljava/lang/String;
    .restart local v0    # "resolvedType":Ljava/lang/String;
    move/from16 v33, p12

    move-object/from16 v31, v0

    move/from16 v32, v8

    .line 520
    .end local v0    # "resolvedType":Ljava/lang/String;
    .end local p11    # "flagsMask":I
    .end local p12    # "flagsValues":I
    .local v31, "resolvedType":Ljava/lang/String;
    .local v32, "flagsMask":I
    .local v33, "flagsValues":I
    :goto_f6
    :try_start_f6
    invoke-static/range {p13 .. p13}, Landroid/app/ActivityOptions;->fromBundle(Landroid/os/Bundle;)Landroid/app/ActivityOptions;

    move-result-object v0
    :try_end_fa
    .catchall {:try_start_f6 .. :try_end_fa} :catchall_53f

    .line 521
    .local v0, "opts":Landroid/app/ActivityOptions;
    if-eqz v0, :cond_152

    .line 522
    :try_start_fc
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->getPendingIntentCreatorBackgroundActivityStartMode()I

    move-result v8

    if-eqz v8, :cond_14b

    .line 524
    const-string v8, "ActivityManager"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Resetting option setPendingIntentCreatorBackgroundActivityStartMode("

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 527
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->getPendingIntentCreatorBackgroundActivityStartMode()I

    move-result v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ") to SYSTEM_DEFINED from the options provided by the pending intent sender ("

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v7, v7, Lcom/android/server/am/PendingIntentRecord$Key;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ") because this option is meant for the pending intent creator"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 524
    invoke-static {v8, v7}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    const-wide/32 v7, 0x131cf49a

    invoke-static {v7, v8, v11}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result v7

    if-nez v7, :cond_142

    .line 539
    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Landroid/app/ActivityOptions;->setPendingIntentCreatorBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    goto :goto_14b

    .line 572
    .end local v0    # "opts":Landroid/app/ActivityOptions;
    .end local v2    # "immutable":Z
    :catchall_13b
    move-exception v0

    move-object v2, v10

    move/from16 v22, v11

    move-object v11, v15

    goto/16 :goto_56b

    .line 535
    .restart local v0    # "opts":Landroid/app/ActivityOptions;
    .restart local v2    # "immutable":Z
    :cond_142
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v8, "pendingIntentCreatorBackgroundActivityStartMode must not be set when sending a PendingIntent"

    invoke-direct {v7, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .end local v3    # "allIntents":[Landroid/content/Intent;
    .end local v4    # "allResolvedTypes":[Ljava/lang/String;
    .end local v5    # "mergedOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v11    # "callingUid":I
    .end local v21    # "callingPid":I
    .end local v31    # "resolvedType":Ljava/lang/String;
    .end local v32    # "flagsMask":I
    .end local v33    # "flagsValues":I
    .end local p0    # "this":Lcom/android/server/am/PendingIntentRecord;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p2    # "code":I
    .end local p3    # "intent":Landroid/content/Intent;
    .end local p5    # "allowlistToken":Landroid/os/IBinder;
    .end local p6    # "finishedReceiver":Landroid/content/IIntentReceiver;
    .end local p7    # "requiredPermission":Ljava/lang/String;
    .end local p8    # "resultTo":Landroid/os/IBinder;
    .end local p9    # "resultWho":Ljava/lang/String;
    .end local p10    # "requestCode":I
    .end local p13    # "options":Landroid/os/Bundle;
    throw v7

    .line 542
    .restart local v1    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v3    # "allIntents":[Landroid/content/Intent;
    .restart local v4    # "allResolvedTypes":[Ljava/lang/String;
    .restart local v5    # "mergedOptions":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    .restart local v21    # "callingPid":I
    .restart local v31    # "resolvedType":Ljava/lang/String;
    .restart local v32    # "flagsMask":I
    .restart local v33    # "flagsValues":I
    .restart local p0    # "this":Lcom/android/server/am/PendingIntentRecord;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p2    # "code":I
    .restart local p3    # "intent":Landroid/content/Intent;
    .restart local p5    # "allowlistToken":Landroid/os/IBinder;
    .restart local p6    # "finishedReceiver":Landroid/content/IIntentReceiver;
    .restart local p7    # "requiredPermission":Ljava/lang/String;
    .restart local p8    # "resultTo":Landroid/os/IBinder;
    .restart local p9    # "resultWho":Ljava/lang/String;
    .restart local p10    # "requestCode":I
    .restart local p13    # "options":Landroid/os/Bundle;
    :cond_14b
    :goto_14b
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->getPendingIntentLaunchFlags()I

    move-result v7

    invoke-virtual {v10, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_152
    .catchall {:try_start_fc .. :try_end_152} :catchall_13b

    .line 546
    :cond_152
    :try_start_152
    iget-object v7, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v7, v7, Lcom/android/server/am/PendingIntentRecord$Key;->options:Lcom/android/server/wm/SafeActivityOptions;
    :try_end_156
    .catchall {:try_start_152 .. :try_end_156} :catchall_53f

    move-object v5, v7

    .line 547
    if-nez v5, :cond_162

    .line 548
    :try_start_159
    new-instance v7, Lcom/android/server/wm/SafeActivityOptions;

    invoke-direct {v7, v0}, Lcom/android/server/wm/SafeActivityOptions;-><init>(Landroid/app/ActivityOptions;)V
    :try_end_15e
    .catchall {:try_start_159 .. :try_end_15e} :catchall_13b

    move-object v5, v7

    move-object/from16 v34, v5

    goto :goto_167

    .line 550
    :cond_162
    :try_start_162
    invoke-virtual {v5, v0}, Lcom/android/server/wm/SafeActivityOptions;->setCallerOptions(Landroid/app/ActivityOptions;)V
    :try_end_165
    .catchall {:try_start_162 .. :try_end_165} :catchall_53f

    move-object/from16 v34, v5

    .line 553
    .end local v5    # "mergedOptions":Lcom/android/server/wm/SafeActivityOptions;
    .local v34, "mergedOptions":Lcom/android/server/wm/SafeActivityOptions;
    :goto_167
    :try_start_167
    iget-object v5, v15, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;
    :try_end_169
    .catchall {:try_start_167 .. :try_end_169} :catchall_537

    if-eqz v5, :cond_17f

    .line 554
    :try_start_16b
    iget-object v5, v15, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v5, v13}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    :try_end_173
    .catchall {:try_start_16b .. :try_end_173} :catchall_176

    move-object v1, v5

    move-object v9, v1

    goto :goto_180

    .line 572
    .end local v0    # "opts":Landroid/app/ActivityOptions;
    .end local v2    # "immutable":Z
    :catchall_176
    move-exception v0

    move-object v2, v10

    move/from16 v22, v11

    move-object v11, v15

    move-object/from16 v5, v34

    goto/16 :goto_56b

    .line 553
    .restart local v0    # "opts":Landroid/app/ActivityOptions;
    .restart local v2    # "immutable":Z
    :cond_17f
    move-object v9, v1

    .line 557
    .end local v1    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .local v9, "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    :goto_180
    :try_start_180
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->type:I
    :try_end_184
    .catchall {:try_start_180 .. :try_end_184} :catchall_52b

    const/4 v5, 0x2

    if-ne v1, v5, :cond_1df

    :try_start_187
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;

    if-eqz v1, :cond_1df

    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;

    array-length v1, v1

    const/4 v5, 0x1

    if-le v1, v5, :cond_1df

    .line 561
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;

    array-length v1, v1

    new-array v1, v1, [Landroid/content/Intent;

    move-object v3, v1

    .line 562
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;

    array-length v1, v1

    new-array v1, v1, [Ljava/lang/String;

    move-object v4, v1

    .line 563
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;

    iget-object v5, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v5, v5, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;

    array-length v5, v5

    const/4 v7, 0x0

    invoke-static {v1, v7, v3, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 564
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->allResolvedTypes:[Ljava/lang/String;

    if-eqz v1, :cond_1d0

    .line 565
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->allResolvedTypes:[Ljava/lang/String;

    iget-object v5, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v5, v5, Lcom/android/server/am/PendingIntentRecord$Key;->allResolvedTypes:[Ljava/lang/String;

    array-length v5, v5

    const/4 v7, 0x0

    invoke-static {v1, v7, v4, v7, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1d1

    .line 572
    .end local v0    # "opts":Landroid/app/ActivityOptions;
    .end local v2    # "immutable":Z
    :catchall_1c6
    move-exception v0

    move-object v1, v9

    move-object v2, v10

    move/from16 v22, v11

    move-object v11, v15

    move-object/from16 v5, v34

    goto/16 :goto_56b

    .line 564
    .restart local v0    # "opts":Landroid/app/ActivityOptions;
    .restart local v2    # "immutable":Z
    :cond_1d0
    const/4 v7, 0x0

    .line 568
    :goto_1d1
    array-length v1, v3

    const/4 v5, 0x1

    sub-int/2addr v1, v5

    aput-object v10, v3, v1

    .line 569
    array-length v1, v4

    sub-int/2addr v1, v5

    aput-object v31, v4, v1
    :try_end_1da
    .catchall {:try_start_187 .. :try_end_1da} :catchall_1c6

    move-object/from16 v35, v3

    move-object/from16 v36, v4

    goto :goto_1e4

    .line 557
    :cond_1df
    const/4 v7, 0x0

    .line 572
    .end local v0    # "opts":Landroid/app/ActivityOptions;
    .end local v2    # "immutable":Z
    move-object/from16 v35, v3

    move-object/from16 v36, v4

    .end local v3    # "allIntents":[Landroid/content/Intent;
    .end local v4    # "allResolvedTypes":[Ljava/lang/String;
    .local v35, "allIntents":[Landroid/content/Intent;
    .local v36, "allResolvedTypes":[Ljava/lang/String;
    :goto_1e4
    :try_start_1e4
    monitor-exit v6
    :try_end_1e5
    .catchall {:try_start_1e4 .. :try_end_1e5} :catchall_51b

    .line 578
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f3

    .line 579
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentController;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0, v12, v11}, Landroid/app/ActivityManagerInternal;->enforceBroadcastOptionsPermissions(Landroid/os/Bundle;I)V

    .line 582
    :cond_1f3
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v37

    .line 584
    .local v37, "origId":J
    const/16 v39, 0x0

    .line 586
    .local v39, "res":I
    const/4 v0, 0x5

    if-eqz v9, :cond_28d

    .line 587
    :try_start_1fc
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v8, v1

    .line 588
    .local v8, "tag":Ljava/lang/StringBuilder;
    const-string/jumbo v1, "setPendingIntentAllowlistDuration,reason:"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 589
    iget-object v1, v9, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->reason:Ljava/lang/String;
    :try_end_20c
    .catchall {:try_start_1fc .. :try_end_20c} :catchall_285

    if-nez v1, :cond_219

    :try_start_20e
    const-string v1, ""
    :try_end_210
    .catchall {:try_start_20e .. :try_end_210} :catchall_211

    goto :goto_21b

    .line 710
    .end local v8    # "tag":Ljava/lang/StringBuilder;
    :catchall_211
    move-exception v0

    move-object/from16 v40, v9

    move/from16 v22, v11

    move-object v11, v15

    goto/16 :goto_517

    .line 589
    .restart local v8    # "tag":Ljava/lang/StringBuilder;
    :cond_219
    :try_start_219
    iget-object v1, v9, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->reason:Ljava/lang/String;

    :goto_21b
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 590
    const-string v1, ",pendingintent:"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 591
    invoke-static {v8, v11}, Landroid/os/UserHandle;->formatUid(Ljava/lang/StringBuilder;I)V

    .line 592
    const-string v1, ":"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    invoke-virtual {v10}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1
    :try_end_22f
    .catchall {:try_start_219 .. :try_end_22f} :catchall_285

    if-eqz v1, :cond_239

    .line 594
    :try_start_231
    invoke-virtual {v10}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_238
    .catchall {:try_start_231 .. :try_end_238} :catchall_211

    goto :goto_258

    .line 595
    :cond_239
    :try_start_239
    invoke-virtual {v10}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1
    :try_end_23d
    .catchall {:try_start_239 .. :try_end_23d} :catchall_285

    if-eqz v1, :cond_247

    .line 596
    :try_start_23f
    invoke-virtual {v10}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/content/ComponentName;->appendShortString(Ljava/lang/StringBuilder;)V
    :try_end_246
    .catchall {:try_start_23f .. :try_end_246} :catchall_211

    goto :goto_258

    .line 597
    :cond_247
    :try_start_247
    invoke-virtual {v10}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1
    :try_end_24b
    .catchall {:try_start_247 .. :try_end_24b} :catchall_285

    if-eqz v1, :cond_258

    .line 598
    :try_start_24d
    invoke-virtual {v10}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toSafeString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_258
    .catchall {:try_start_24d .. :try_end_258} :catchall_211

    .line 600
    :cond_258
    :goto_258
    :try_start_258
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentController;->mAmInternal:Landroid/app/ActivityManagerInternal;

    iget v4, v15, Lcom/android/server/am/PendingIntentRecord;->uid:I

    iget-wide v5, v9, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->duration:J

    iget v3, v9, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->type:I

    iget v2, v9, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->reasonCode:I

    .line 601
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17
    :try_end_268
    .catchall {:try_start_258 .. :try_end_268} :catchall_285

    .line 600
    move/from16 v19, v2

    move/from16 v2, v21

    move/from16 v20, v3

    move v3, v11

    move/from16 v22, v7

    move/from16 v7, v20

    move-object/from16 v20, v8

    .end local v8    # "tag":Ljava/lang/StringBuilder;
    .local v20, "tag":Ljava/lang/StringBuilder;
    move/from16 v8, v19

    move-object/from16 v40, v9

    .end local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .local v40, "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    move-object/from16 v9, v17

    :try_start_27b
    invoke-virtual/range {v1 .. v9}, Landroid/app/ActivityManagerInternal;->tempAllowlistForPendingIntent(IIIJIILjava/lang/String;)V
    :try_end_27e
    .catchall {:try_start_27b .. :try_end_27e} :catchall_27f

    .line 602
    .end local v20    # "tag":Ljava/lang/StringBuilder;
    :cond_27e
    goto :goto_2c6

    .line 710
    :catchall_27f
    move-exception v0

    move/from16 v22, v11

    move-object v11, v15

    goto/16 :goto_517

    .end local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    :catchall_285
    move-exception v0

    move-object/from16 v40, v9

    move/from16 v22, v11

    move-object v11, v15

    .end local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    goto/16 :goto_517

    .line 602
    .end local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    :cond_28d
    move/from16 v22, v7

    move-object/from16 v40, v9

    .end local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    :try_start_291
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->type:I
    :try_end_295
    .catchall {:try_start_291 .. :try_end_295} :catchall_513

    if-ne v1, v0, :cond_27e

    if-eqz v12, :cond_27e

    .line 606
    :try_start_299
    new-instance v1, Landroid/app/BroadcastOptions;

    invoke-direct {v1, v12}, Landroid/app/BroadcastOptions;-><init>(Landroid/os/Bundle;)V

    move-object/from16 v17, v1

    .line 607
    .local v17, "brOptions":Landroid/app/BroadcastOptions;
    invoke-virtual/range {v17 .. v17}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistDuration()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_2c6

    .line 608
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentController;->mAmInternal:Landroid/app/ActivityManagerInternal;

    iget v4, v15, Lcom/android/server/am/PendingIntentRecord;->uid:I

    .line 609
    invoke-virtual/range {v17 .. v17}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistDuration()J

    move-result-wide v5

    .line 610
    invoke-virtual/range {v17 .. v17}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistType()I

    move-result v7

    .line 611
    invoke-virtual/range {v17 .. v17}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistReasonCode()I

    move-result v8

    .line 612
    invoke-virtual/range {v17 .. v17}, Landroid/app/BroadcastOptions;->getTemporaryAppAllowlistReason()Ljava/lang/String;

    move-result-object v9

    .line 608
    move/from16 v2, v21

    move v3, v11

    invoke-virtual/range {v1 .. v9}, Landroid/app/ActivityManagerInternal;->tempAllowlistForPendingIntent(IIIJIILjava/lang/String;)V

    .line 616
    .end local v17    # "brOptions":Landroid/app/BroadcastOptions;
    :cond_2c6
    :goto_2c6
    move-object/from16 v41, p1

    .line 617
    .local v41, "finishedReceiverThread":Landroid/app/IApplicationThread;
    if-eqz p6, :cond_2cc

    const/4 v7, 0x1

    goto :goto_2ce

    :cond_2cc
    move/from16 v7, v22

    :goto_2ce
    move/from16 v42, v7

    .line 618
    .local v42, "sendFinish":Z
    if-eqz p6, :cond_300

    if-nez v41, :cond_300

    .line 619
    const-string v1, "ActivityManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Sending of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " requested resultTo without an IApplicationThread!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1, v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_300
    .catchall {:try_start_299 .. :try_end_300} :catchall_27f

    .line 623
    :cond_300
    :try_start_300
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->userId:I
    :try_end_304
    .catchall {:try_start_300 .. :try_end_304} :catchall_513

    .line 624
    .local v1, "userId":I
    const/4 v2, -0x2

    if-ne v1, v2, :cond_313

    .line 625
    :try_start_307
    iget-object v2, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v2, v2, Lcom/android/server/am/PendingIntentController;->mUserController:Lcom/android/server/am/UserController;

    invoke-virtual {v2}, Lcom/android/server/am/UserController;->getCurrentOrTargetUserId()I

    move-result v2
    :try_end_30f
    .catchall {:try_start_307 .. :try_end_30f} :catchall_27f

    move v1, v2

    move/from16 v43, v1

    goto :goto_315

    .line 624
    :cond_313
    move/from16 v43, v1

    .line 631
    .end local v1    # "userId":I
    .local v43, "userId":I
    :goto_315
    :try_start_315
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->type:I
    :try_end_319
    .catchall {:try_start_315 .. :try_end_319} :catchall_513

    packed-switch v1, :pswitch_data_570

    move-object/from16 v23, v10

    move/from16 v22, v11

    goto/16 :goto_4c8

    .line 686
    :pswitch_322
    :try_start_322
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForServiceSender:Landroid/util/ArraySet;

    .line 687
    invoke-direct {v15, v1, v13, v12, v11}, Lcom/android/server/am/PendingIntentRecord;->getBackgroundStartPrivilegesForActivitySender(Landroid/util/ArraySet;Landroid/os/IBinder;Landroid/os/Bundle;I)Landroid/app/BackgroundStartPrivileges;

    move-result-object v30

    .line 690
    .local v30, "backgroundStartPrivileges":Landroid/app/BackgroundStartPrivileges;
    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentController;->mAmInternal:Landroid/app/ActivityManagerInternal;

    iget v2, v15, Lcom/android/server/am/PendingIntentRecord;->uid:I

    iget-object v3, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v3, v3, Lcom/android/server/am/PendingIntentRecord$Key;->type:I

    if-ne v3, v0, :cond_337

    const/16 v26, 0x1

    goto :goto_339

    :cond_337
    move/from16 v26, v22

    :goto_339
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->packageName:Ljava/lang/String;

    iget-object v3, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v3, v3, Lcom/android/server/am/PendingIntentRecord$Key;->featureId:Ljava/lang/String;

    move-object/from16 v22, v1

    move/from16 v23, v2

    move-object/from16 v24, v10

    move-object/from16 v25, v31

    move-object/from16 v27, v0

    move-object/from16 v28, v3

    move/from16 v29, v43

    invoke-virtual/range {v22 .. v30}, Landroid/app/ActivityManagerInternal;->startServiceInPackage(ILandroid/content/Intent;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;ILandroid/app/BackgroundStartPrivileges;)Landroid/content/ComponentName;
    :try_end_352
    .catch Ljava/lang/RuntimeException; {:try_start_322 .. :try_end_352} :catch_35a
    .catch Landroid/os/TransactionTooLargeException; {:try_start_322 .. :try_end_352} :catch_358
    .catchall {:try_start_322 .. :try_end_352} :catchall_27f

    .line 698
    .end local v30    # "backgroundStartPrivileges":Landroid/app/BackgroundStartPrivileges;
    move-object/from16 v23, v10

    move/from16 v22, v11

    goto/16 :goto_4c8

    .line 696
    :catch_358
    move-exception v0

    goto :goto_35c

    .line 694
    :catch_35a
    move-exception v0

    goto :goto_367

    .line 696
    :goto_35c
    nop

    .line 697
    .local v0, "e":Landroid/os/TransactionTooLargeException;
    const/16 v39, -0x60

    move-object/from16 v23, v10

    move/from16 v22, v11

    move/from16 v9, v39

    goto/16 :goto_4ca

    .line 694
    .end local v0    # "e":Landroid/os/TransactionTooLargeException;
    :goto_367
    nop

    .line 695
    .local v0, "e":Ljava/lang/RuntimeException;
    :try_start_368
    const-string v1, "ActivityManager"

    const-string v2, "Unable to send startService intent"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 698
    move-object/from16 v23, v10

    move/from16 v22, v11

    .end local v0    # "e":Ljava/lang/RuntimeException;
    goto/16 :goto_4c8

    .line 659
    :pswitch_375
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentController;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    iget-object v1, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v1, v1, Lcom/android/server/am/PendingIntentRecord$Key;->activity:Landroid/os/IBinder;

    iget-object v2, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v2, v2, Lcom/android/server/am/PendingIntentRecord$Key;->who:Ljava/lang/String;

    iget-object v3, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v3, v3, Lcom/android/server/am/PendingIntentRecord$Key;->requestCode:I

    const/16 v23, -0x1

    move-object/from16 v22, v0

    move-object/from16 v24, v1

    move-object/from16 v25, v2

    move/from16 v26, v3

    move/from16 v27, p2

    move-object/from16 v28, v10

    invoke-virtual/range {v22 .. v28}, Lcom/android/server/wm/ActivityTaskManagerInternal;->sendActivityResult(ILandroid/os/IBinder;Ljava/lang/String;IILandroid/content/Intent;)V
    :try_end_396
    .catchall {:try_start_368 .. :try_end_396} :catchall_27f

    .line 661
    move-object/from16 v23, v10

    move/from16 v22, v11

    goto/16 :goto_4c8

    .line 638
    :pswitch_39c
    :try_start_39c
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;
    :try_end_3a0
    .catch Ljava/lang/RuntimeException; {:try_start_39c .. :try_end_3a0} :catch_3f0
    .catchall {:try_start_39c .. :try_end_3a0} :catchall_43a

    if-eqz v0, :cond_3f6

    :try_start_3a2
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentRecord$Key;->allIntents:[Landroid/content/Intent;

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3f6

    .line 639
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v1, v0, Lcom/android/server/am/PendingIntentController;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    iget v2, v15, Lcom/android/server/am/PendingIntentRecord;->uid:I

    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v5, v0, Lcom/android/server/am/PendingIntentRecord$Key;->packageName:Ljava/lang/String;

    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v6, v0, Lcom/android/server/am/PendingIntentRecord$Key;->featureId:Ljava/lang/String;

    .line 644
    invoke-direct {v15, v13}, Lcom/android/server/am/PendingIntentRecord;->getBackgroundStartPrivilegesForActivitySender(Landroid/os/IBinder;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v0
    :try_end_3bc
    .catch Ljava/lang/RuntimeException; {:try_start_3a2 .. :try_end_3bc} :catch_3f0
    .catchall {:try_start_3a2 .. :try_end_3bc} :catchall_3e6

    .line 639
    const/16 v17, 0x0

    move/from16 v3, v21

    move v4, v11

    move-object/from16 v7, v35

    move-object/from16 v8, v36

    move-object/from16 v9, p8

    move-object/from16 v23, v10

    .end local v10    # "finalIntent":Landroid/content/Intent;
    .local v23, "finalIntent":Landroid/content/Intent;
    move-object/from16 v10, v34

    move/from16 v24, v11

    .end local v11    # "callingUid":I
    .local v24, "callingUid":I
    move/from16 v11, v43

    move/from16 v12, v17

    move-object/from16 v13, p0

    move-object v14, v0

    :try_start_3d4
    invoke-virtual/range {v1 .. v14}, Lcom/android/server/wm/ActivityTaskManagerInternal;->startActivitiesInPackage(IIILjava/lang/String;Ljava/lang/String;[Landroid/content/Intent;[Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/wm/SafeActivityOptions;IZLcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I

    move-result v0
    :try_end_3d8
    .catch Ljava/lang/RuntimeException; {:try_start_3d4 .. :try_end_3d8} :catch_3e3
    .catchall {:try_start_3d4 .. :try_end_3d8} :catchall_3db

    move/from16 v39, v0

    .end local v39    # "res":I
    .local v0, "res":I
    goto :goto_430

    .line 710
    .end local v0    # "res":I
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    .restart local v39    # "res":I
    :catchall_3db
    move-exception v0

    move-object v11, v15

    :goto_3dd
    move-object/from16 v10, v23

    move/from16 v22, v24

    goto/16 :goto_517

    .line 654
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_3e3
    move-exception v0

    goto/16 :goto_442

    .line 710
    .end local v23    # "finalIntent":Landroid/content/Intent;
    .end local v24    # "callingUid":I
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    :catchall_3e6
    move-exception v0

    move-object/from16 v23, v10

    move/from16 v24, v11

    move-object v11, v15

    :goto_3ec
    move/from16 v22, v24

    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v11    # "callingUid":I
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v24    # "callingUid":I
    goto/16 :goto_517

    .line 654
    .end local v23    # "finalIntent":Landroid/content/Intent;
    .end local v24    # "callingUid":I
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_3f0
    move-exception v0

    move-object/from16 v23, v10

    move/from16 v24, v11

    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v11    # "callingUid":I
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v24    # "callingUid":I
    goto :goto_442

    .line 638
    .end local v23    # "finalIntent":Landroid/content/Intent;
    .end local v24    # "callingUid":I
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    :cond_3f6
    move-object/from16 v23, v10

    move/from16 v24, v11

    .line 646
    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v11    # "callingUid":I
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v24    # "callingUid":I
    :try_start_3fa
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v1, v0, Lcom/android/server/am/PendingIntentController;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    iget v2, v15, Lcom/android/server/am/PendingIntentRecord;->uid:I

    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v5, v0, Lcom/android/server/am/PendingIntentRecord$Key;->packageName:Ljava/lang/String;

    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v6, v0, Lcom/android/server/am/PendingIntentRecord$Key;->featureId:Ljava/lang/String;

    const-string v16, "PendingIntentRecord"

    .line 652
    move-object/from16 v14, p5

    invoke-direct {v15, v14}, Lcom/android/server/am/PendingIntentRecord;->getBackgroundStartPrivilegesForActivitySender(Landroid/os/IBinder;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v19

    .line 646
    const/4 v12, 0x0

    const/4 v0, 0x0

    move-object v13, v15

    move-object v15, v0

    const/16 v17, 0x0

    move/from16 v3, v21

    move/from16 v4, v24

    move-object/from16 v7, v23

    move-object/from16 v8, v31

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v13, v34

    move/from16 v14, v43

    move-object/from16 v18, p0

    invoke-virtual/range {v1 .. v19}, Lcom/android/server/wm/ActivityTaskManagerInternal;->startActivityInPackage(IIILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILcom/android/server/wm/SafeActivityOptions;ILcom/android/server/wm/Task;Ljava/lang/String;ZLcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I

    move-result v0
    :try_end_42e
    .catch Ljava/lang/RuntimeException; {:try_start_3fa .. :try_end_42e} :catch_3e3
    .catchall {:try_start_3fa .. :try_end_42e} :catchall_436

    move/from16 v39, v0

    .line 656
    :goto_430
    move/from16 v22, v24

    move/from16 v9, v39

    goto/16 :goto_4ca

    .line 710
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    :catchall_436
    move-exception v0

    move-object/from16 v11, p0

    goto :goto_3dd

    .end local v23    # "finalIntent":Landroid/content/Intent;
    .end local v24    # "callingUid":I
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    :catchall_43a
    move-exception v0

    move-object/from16 v23, v10

    move/from16 v24, v11

    move-object/from16 v11, p0

    goto :goto_3ec

    .line 654
    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v11    # "callingUid":I
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v24    # "callingUid":I
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :goto_442
    nop

    .line 655
    .local v0, "e":Ljava/lang/RuntimeException;
    :try_start_443
    const-string v1, "ActivityManager"

    const-string v2, "Unable to send startActivity intent"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_44a
    .catchall {:try_start_443 .. :try_end_44a} :catchall_436

    .line 657
    move/from16 v22, v24

    .end local v0    # "e":Ljava/lang/RuntimeException;
    goto/16 :goto_4c8

    .line 664
    .end local v23    # "finalIntent":Landroid/content/Intent;
    .end local v24    # "callingUid":I
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    :pswitch_44e
    move-object/from16 v23, v10

    move/from16 v24, v11

    const/4 v1, 0x1

    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v11    # "callingUid":I
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v24    # "callingUid":I
    move-object/from16 v15, p0

    :try_start_455
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForBroadcastSender:Landroid/util/ArraySet;
    :try_end_457
    .catch Ljava/lang/RuntimeException; {:try_start_455 .. :try_end_457} :catch_4bc
    .catchall {:try_start_455 .. :try_end_457} :catchall_4b3

    .line 665
    move-object/from16 v14, p5

    move-object/from16 v11, p13

    move/from16 v10, v24

    .end local v24    # "callingUid":I
    .local v10, "callingUid":I
    :try_start_45d
    invoke-direct {v15, v0, v14, v11, v10}, Lcom/android/server/am/PendingIntentRecord;->getBackgroundStartPrivilegesForActivitySender(Landroid/util/ArraySet;Landroid/os/IBinder;Landroid/os/Bundle;I)Landroid/app/BackgroundStartPrivileges;

    move-result-object v19

    .line 670
    .local v19, "backgroundStartPrivileges":Landroid/app/BackgroundStartPrivileges;
    iget-object v0, v15, Lcom/android/server/am/PendingIntentRecord;->controller:Lcom/android/server/am/PendingIntentController;

    iget-object v0, v0, Lcom/android/server/am/PendingIntentController;->mAmInternal:Landroid/app/ActivityManagerInternal;

    iget-object v2, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v2, v2, Lcom/android/server/am/PendingIntentRecord$Key;->packageName:Ljava/lang/String;

    iget-object v3, v15, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v3, v3, Lcom/android/server/am/PendingIntentRecord$Key;->featureId:Ljava/lang/String;

    iget v4, v15, Lcom/android/server/am/PendingIntentRecord;->uid:I
    :try_end_46f
    .catch Ljava/lang/RuntimeException; {:try_start_45d .. :try_end_46f} :catch_4af
    .catchall {:try_start_45d .. :try_end_46f} :catchall_4a6

    if-eqz p6, :cond_474

    move/from16 v16, v1

    goto :goto_476

    :cond_474
    move/from16 v16, v22

    :goto_476
    const/16 v17, 0x0

    const/16 v20, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v1, v0

    move v5, v10

    move/from16 v6, v21

    move-object/from16 v7, v23

    move-object/from16 v8, v31

    move-object/from16 v9, v41

    move/from16 v22, v10

    .end local v10    # "callingUid":I
    .local v22, "callingUid":I
    move-object/from16 v10, p6

    move/from16 v11, p2

    move-object/from16 v14, p7

    move-object/from16 v15, p13

    move/from16 v18, v43

    :try_start_492
    invoke-virtual/range {v1 .. v20}, Landroid/app/ActivityManagerInternal;->broadcastIntentInPackage(Ljava/lang/String;Ljava/lang/String;IIILandroid/content/Intent;Ljava/lang/String;Landroid/app/IApplicationThread;Landroid/content/IIntentReceiver;ILjava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Landroid/os/Bundle;ZZILandroid/app/BackgroundStartPrivileges;[I)I

    move-result v0
    :try_end_496
    .catch Ljava/lang/RuntimeException; {:try_start_492 .. :try_end_496} :catch_4a4
    .catchall {:try_start_492 .. :try_end_496} :catchall_49d

    .line 676
    .local v0, "sent":I
    if-nez v0, :cond_49a

    .line 677
    const/16 v42, 0x0

    .line 681
    .end local v0    # "sent":I
    .end local v19    # "backgroundStartPrivileges":Landroid/app/BackgroundStartPrivileges;
    :cond_49a
    move/from16 v9, v39

    goto :goto_4ca

    .line 710
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    :catchall_49d
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v10, v23

    goto/16 :goto_517

    .line 679
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_4a4
    move-exception v0

    goto :goto_4bf

    .line 710
    .end local v22    # "callingUid":I
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    .restart local v10    # "callingUid":I
    :catchall_4a6
    move-exception v0

    move/from16 v22, v10

    move-object/from16 v11, p0

    move-object/from16 v10, v23

    .end local v10    # "callingUid":I
    .restart local v22    # "callingUid":I
    goto/16 :goto_517

    .line 679
    .end local v22    # "callingUid":I
    .restart local v10    # "callingUid":I
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_4af
    move-exception v0

    move/from16 v22, v10

    .end local v10    # "callingUid":I
    .restart local v22    # "callingUid":I
    goto :goto_4bf

    .line 710
    .end local v22    # "callingUid":I
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    .restart local v24    # "callingUid":I
    :catchall_4b3
    move-exception v0

    move/from16 v22, v24

    move-object/from16 v11, p0

    move-object/from16 v10, v23

    .end local v24    # "callingUid":I
    .restart local v22    # "callingUid":I
    goto/16 :goto_517

    .line 679
    .end local v22    # "callingUid":I
    .restart local v24    # "callingUid":I
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_4bc
    move-exception v0

    move/from16 v22, v24

    .end local v24    # "callingUid":I
    .restart local v22    # "callingUid":I
    :goto_4bf
    nop

    .line 680
    .local v0, "e":Ljava/lang/RuntimeException;
    :try_start_4c0
    const-string v1, "ActivityManager"

    const-string v2, "Unable to send startActivity intent"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c7
    .catchall {:try_start_4c0 .. :try_end_4c7} :catchall_50d

    .line 682
    nop

    .line 702
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .end local v22    # "callingUid":I
    .end local v23    # "finalIntent":Landroid/content/Intent;
    .local v10, "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    :goto_4c8
    move/from16 v9, v39

    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v11    # "callingUid":I
    .end local v39    # "res":I
    .local v9, "res":I
    .restart local v22    # "callingUid":I
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    :goto_4ca
    if-eqz v42, :cond_504

    const/16 v1, -0x60

    if-eq v9, v1, :cond_504

    .line 704
    :try_start_4d0
    new-instance v2, Landroid/content/Intent;
    :try_end_4d2
    .catch Landroid/os/RemoteException; {:try_start_4d0 .. :try_end_4d2} :catch_4fe
    .catchall {:try_start_4d0 .. :try_end_4d2} :catchall_4f6

    move-object/from16 v10, v23

    .end local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    :try_start_4d4
    invoke-direct {v2, v10}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V
    :try_end_4d7
    .catch Landroid/os/RemoteException; {:try_start_4d4 .. :try_end_4d7} :catch_4f2
    .catchall {:try_start_4d4 .. :try_end_4d7} :catchall_4ee

    move-object/from16 v11, p0

    :try_start_4d9
    iget-object v0, v11, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget v8, v0, Lcom/android/server/am/PendingIntentRecord$Key;->userId:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p6

    invoke-interface/range {v1 .. v8}, Landroid/content/IIntentReceiver;->performReceive(Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;ZZI)V
    :try_end_4e7
    .catch Landroid/os/RemoteException; {:try_start_4d9 .. :try_end_4e7} :catch_4ec
    .catchall {:try_start_4d9 .. :try_end_4e7} :catchall_4e8

    .line 707
    goto :goto_508

    .line 710
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    :catchall_4e8
    move-exception v0

    :goto_4e9
    move/from16 v39, v9

    goto :goto_517

    .line 706
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_4ec
    move-exception v0

    goto :goto_508

    .line 710
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    :catchall_4ee
    move-exception v0

    move-object/from16 v11, p0

    goto :goto_4e9

    .line 706
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_4f2
    move-exception v0

    move-object/from16 v11, p0

    goto :goto_508

    .line 710
    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    :catchall_4f6
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v10, v23

    move/from16 v39, v9

    .end local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    goto :goto_517

    .line 706
    .end local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .restart local v42    # "sendFinish":Z
    .restart local v43    # "userId":I
    :catch_4fe
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v10, v23

    .end local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    goto :goto_508

    .line 702
    .end local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    :cond_504
    move-object/from16 v11, p0

    move-object/from16 v10, v23

    .line 710
    .end local v23    # "finalIntent":Landroid/content/Intent;
    .end local v41    # "finishedReceiverThread":Landroid/app/IApplicationThread;
    .end local v42    # "sendFinish":Z
    .end local v43    # "userId":I
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    :goto_508
    invoke-static/range {v37 .. v38}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 711
    nop

    .line 713
    return v9

    .line 710
    .end local v9    # "res":I
    .end local v10    # "finalIntent":Landroid/content/Intent;
    .restart local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v39    # "res":I
    :catchall_50d
    move-exception v0

    move-object/from16 v11, p0

    move-object/from16 v10, v23

    .end local v23    # "finalIntent":Landroid/content/Intent;
    .restart local v10    # "finalIntent":Landroid/content/Intent;
    goto :goto_517

    .end local v22    # "callingUid":I
    .restart local v11    # "callingUid":I
    :catchall_513
    move-exception v0

    move/from16 v22, v11

    move-object v11, v15

    .end local v11    # "callingUid":I
    .restart local v22    # "callingUid":I
    :goto_517
    invoke-static/range {v37 .. v38}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 711
    throw v0

    .line 572
    .end local v22    # "callingUid":I
    .end local v37    # "origId":J
    .end local v39    # "res":I
    .end local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .local v9, "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v11    # "callingUid":I
    :catchall_51b
    move-exception v0

    move-object/from16 v40, v9

    move/from16 v22, v11

    move-object v11, v15

    move-object v2, v10

    move-object/from16 v5, v34

    move-object/from16 v3, v35

    move-object/from16 v4, v36

    move-object/from16 v1, v40

    .end local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .end local v11    # "callingUid":I
    .restart local v22    # "callingUid":I
    .restart local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    goto :goto_56b

    .end local v22    # "callingUid":I
    .end local v35    # "allIntents":[Landroid/content/Intent;
    .end local v36    # "allResolvedTypes":[Ljava/lang/String;
    .end local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v3    # "allIntents":[Landroid/content/Intent;
    .restart local v4    # "allResolvedTypes":[Ljava/lang/String;
    .restart local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v11    # "callingUid":I
    :catchall_52b
    move-exception v0

    move-object/from16 v40, v9

    move/from16 v22, v11

    move-object v11, v15

    move-object v2, v10

    move-object/from16 v5, v34

    move-object/from16 v1, v40

    .end local v9    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .end local v11    # "callingUid":I
    .restart local v22    # "callingUid":I
    .restart local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    goto :goto_56b

    .end local v22    # "callingUid":I
    .end local v40    # "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .local v1, "duration":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    .restart local v11    # "callingUid":I
    :catchall_537
    move-exception v0

    move/from16 v22, v11

    move-object v11, v15

    move-object v2, v10

    move-object/from16 v5, v34

    .end local v11    # "callingUid":I
    .restart local v22    # "callingUid":I
    goto :goto_56b

    .end local v22    # "callingUid":I
    .end local v34    # "mergedOptions":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v5    # "mergedOptions":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v11    # "callingUid":I
    :catchall_53f
    move-exception v0

    move/from16 v22, v11

    move-object v11, v15

    move-object v2, v10

    .end local v11    # "callingUid":I
    .restart local v22    # "callingUid":I
    goto :goto_56b

    .end local v22    # "callingUid":I
    .end local v31    # "resolvedType":Ljava/lang/String;
    .end local v32    # "flagsMask":I
    .end local v33    # "flagsValues":I
    .restart local v11    # "callingUid":I
    .restart local p4    # "resolvedType":Ljava/lang/String;
    .restart local p11    # "flagsMask":I
    .restart local p12    # "flagsValues":I
    :catchall_545
    move-exception v0

    move/from16 v22, v11

    move-object v11, v15

    move-object/from16 v31, p4

    move/from16 v33, p12

    move/from16 v32, v8

    move-object v2, v10

    .end local v11    # "callingUid":I
    .restart local v22    # "callingUid":I
    goto :goto_56b

    .end local v22    # "callingUid":I
    .restart local v11    # "callingUid":I
    :catchall_551
    move-exception v0

    move/from16 v8, p11

    move/from16 v22, v11

    move-object v11, v15

    move-object/from16 v31, p4

    move/from16 v33, p12

    move/from16 v32, v8

    move-object v2, v10

    .end local v11    # "callingUid":I
    .restart local v22    # "callingUid":I
    goto :goto_56b

    .end local v10    # "finalIntent":Landroid/content/Intent;
    .end local v22    # "callingUid":I
    .local v2, "finalIntent":Landroid/content/Intent;
    .restart local v11    # "callingUid":I
    :catchall_55f
    move-exception v0

    move/from16 v8, p11

    move/from16 v22, v11

    move-object v11, v15

    move-object/from16 v31, p4

    move/from16 v33, p12

    move/from16 v32, v8

    .end local v11    # "callingUid":I
    .end local p4    # "resolvedType":Ljava/lang/String;
    .end local p11    # "flagsMask":I
    .end local p12    # "flagsValues":I
    .restart local v22    # "callingUid":I
    .restart local v31    # "resolvedType":Ljava/lang/String;
    .restart local v32    # "flagsMask":I
    .restart local v33    # "flagsValues":I
    :goto_56b
    :try_start_56b
    monitor-exit v6
    :try_end_56c
    .catchall {:try_start_56b .. :try_end_56c} :catchall_56d

    throw v0

    :catchall_56d
    move-exception v0

    goto :goto_56b

    nop

    :pswitch_data_570
    .packed-switch 0x1
        :pswitch_44e
        :pswitch_39c
        :pswitch_375
        :pswitch_322
        :pswitch_322
    .end packed-switch
.end method

.method public sendWithResult(Landroid/app/IApplicationThread;ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/Bundle;)I
    .registers 23
    .param p1, "caller"    # Landroid/app/IApplicationThread;
    .param p2, "code"    # I
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "resolvedType"    # Ljava/lang/String;
    .param p5, "allowlistToken"    # Landroid/os/IBinder;
    .param p6, "finishedReceiver"    # Landroid/content/IIntentReceiver;
    .param p7, "requiredPermission"    # Ljava/lang/String;
    .param p8, "options"    # Landroid/os/Bundle;

    .line 378
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v13, p8

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/am/PendingIntentRecord;->sendInner(Landroid/app/IApplicationThread;ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method setAllowBgActivityStarts(Landroid/os/IBinder;I)V
    .registers 4
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "flags"    # I

    .line 313
    if-nez p1, :cond_3

    return-void

    .line 314
    :cond_3
    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_c

    .line 315
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForActivitySender:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 317
    :cond_c
    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_15

    .line 318
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForBroadcastSender:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 320
    :cond_15
    and-int/lit8 v0, p2, 0x4

    if-eqz v0, :cond_1e

    .line 321
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowBgActivityStartsForServiceSender:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 323
    :cond_1e
    return-void
.end method

.method setAllowlistDurationLocked(Landroid/os/IBinder;JIILjava/lang/String;)V
    .registers 16
    .param p1, "allowlistToken"    # Landroid/os/IBinder;
    .param p2, "duration"    # J
    .param p4, "type"    # I
    .param p5, "reasonCode"    # I
    .param p6, "reason"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 293
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    const/4 v1, 0x0

    if-lez v0, :cond_22

    .line 294
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    if-nez v0, :cond_12

    .line 295
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    .line 297
    :cond_12
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    new-instance v8, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;

    move-object v2, v8

    move-wide v3, p2

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v2 .. v7}, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;-><init>(JIILjava/lang/String;)V

    invoke-virtual {v0, p1, v8}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    .line 299
    :cond_22
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    if-eqz v0, :cond_35

    .line 300
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    if-gtz v0, :cond_35

    .line 302
    iput-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    .line 305
    :cond_35
    :goto_35
    iput-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->stringName:Ljava/lang/String;

    .line 306
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 827
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->stringName:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 828
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->stringName:Ljava/lang/String;

    return-object v0

    .line 830
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 831
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "PendingIntentRecord{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 832
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 833
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 834
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v2, v2, Lcom/android/server/am/PendingIntentRecord$Key;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 835
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v2, v2, Lcom/android/server/am/PendingIntentRecord$Key;->featureId:Ljava/lang/String;

    if-eqz v2, :cond_3c

    .line 836
    const/16 v2, 0x2f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 837
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    iget-object v2, v2, Lcom/android/server/am/PendingIntentRecord$Key;->featureId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 839
    :cond_3c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 840
    iget-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->key:Lcom/android/server/am/PendingIntentRecord$Key;

    invoke-virtual {v1}, Lcom/android/server/am/PendingIntentRecord$Key;->typeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 841
    iget-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    if-eqz v1, :cond_ab

    .line 842
    const-string v1, " (allowlist: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 843
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_52
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_a5

    .line 844
    if-eqz v1, :cond_61

    .line 845
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 847
    :cond_61
    iget-object v2, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;

    .line 848
    .local v2, "entry":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    iget-object v3, p0, Lcom/android/server/am/PendingIntentRecord;->mAllowlistDuration:Landroid/util/ArrayMap;

    .line 849
    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    .line 848
    invoke-static {v3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 850
    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 851
    iget-wide v3, v2, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->duration:J

    invoke-static {v3, v4, v0}, Landroid/util/TimeUtils;->formatDuration(JLjava/lang/StringBuilder;)V

    .line 852
    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 853
    iget v4, v2, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->type:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 854
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 855
    iget v4, v2, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->reasonCode:I

    invoke-static {v4}, Landroid/os/PowerWhitelistManager;->reasonCodeToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 856
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 857
    iget-object v3, v2, Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;->reason:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 843
    .end local v2    # "entry":Lcom/android/server/am/PendingIntentRecord$TempAllowListDuration;
    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    :cond_a5
    nop

    .line 859
    .end local v1    # "i":I
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 861
    :cond_ab
    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 862
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/am/PendingIntentRecord;->stringName:Ljava/lang/String;

    return-object v1
.end method

.method public unregisterCancelListenerLocked(Lcom/android/internal/os/IResultReceiver;)V
    .registers 3
    .param p1, "receiver"    # Lcom/android/internal/os/IResultReceiver;

    .line 347
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    if-nez v0, :cond_5

    .line 348
    return-void

    .line 350
    :cond_5
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 351
    iget-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-gtz v0, :cond_15

    .line 352
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/am/PendingIntentRecord;->mCancelCallbacks:Landroid/os/RemoteCallbackList;

    .line 354
    :cond_15
    return-void
.end method
