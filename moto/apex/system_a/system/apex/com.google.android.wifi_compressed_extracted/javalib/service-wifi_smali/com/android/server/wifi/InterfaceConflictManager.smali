.class public Lcom/android/server/wifi/InterfaceConflictManager;
.super Ljava/lang/Object;
.source "InterfaceConflictManager.java"


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mCurrentDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

.field private mCurrentTargetState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mCurrentWaitingState:Lcom/android/server/wifi/util/WaitingState;

.field private mDialogTimeoutRunnable:Ljava/lang/Runnable;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private final mHdm:Lcom/android/server/wifi/HalDeviceManager;

.field private mIsP2pConnected:Z

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private mLock:Ljava/lang/Object;

.field private final mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

.field private mUserApprovalExemptedPackages:Ljava/util/Set;

.field private mUserApprovalNeeded:Z

.field private mUserApprovalNeededOverride:Z

.field private mUserApprovalNeededOverrideValue:Z

.field private mUserApprovalNotRequireForDisconnectedP2p:Z

.field private mUserApprovalPending:Z

.field private mUserApprovalPendingTag:Ljava/lang/String;

.field private mUserJustApproved:Z

.field private mVerboseLoggingEnabled:Z

.field private final mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method public static synthetic $r8$lambda$-9xWMAMdUFfoI4UPtPcNNgLwGdE(Lcom/android/server/wifi/InterfaceConflictManager;Ljava/lang/String;ILcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;Ljava/lang/Boolean;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/InterfaceConflictManager;->lambda$manageInterfaceConflictForStateMachine$1(Ljava/lang/String;ILcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$G1KjGM-0iOX_lXNNSMOIUAiNF40(Lcom/android/server/wifi/InterfaceConflictManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/InterfaceConflictManager;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsP2pConnected(Lcom/android/server/wifi/InterfaceConflictManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mIsP2pConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetInterfaceName(Lcom/android/server/wifi/InterfaceConflictManager;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InterfaceConflictManager;->getInterfaceName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlocalLog(Lcom/android/server/wifi/InterfaceConflictManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiInjector;Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiDialogManager;Lcom/android/wifi/x/android/util/LocalLog;)V
    .registers 10

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mVerboseLoggingEnabled:Z

    .line 78
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeeded:Z

    .line 79
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalExemptedPackages:Ljava/util/Set;

    .line 80
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNotRequireForDisconnectedP2p:Z

    .line 81
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverride:Z

    .line 82
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverrideValue:Z

    .line 84
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mLock:Ljava/lang/Object;

    .line 85
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPending:Z

    const/4 v1, 0x0

    .line 86
    iput-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPendingTag:Ljava/lang/String;

    .line 87
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    .line 88
    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mIsP2pConnected:Z

    .line 93
    new-instance v0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/InterfaceConflictManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mDialogTimeoutRunnable:Ljava/lang/Runnable;

    .line 103
    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 104
    iput-object p2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 105
    iput-object p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 106
    iput-object p4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mHdm:Lcom/android/server/wifi/HalDeviceManager;

    .line 107
    iput-object p5, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 108
    iput-object p6, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    .line 109
    iput-object p7, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    .line 112
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 113
    const-string p3, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-virtual {p1, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 114
    new-instance p3, Lcom/android/server/wifi/InterfaceConflictManager$1;

    invoke-direct {p3, p0}, Lcom/android/server/wifi/InterfaceConflictManager$1;-><init>(Lcom/android/server/wifi/InterfaceConflictManager;)V

    .line 133
    invoke-virtual {p2, p3, p1}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private createUserApprovalDialog(ILandroid/os/WorkSource;Ljava/util/List;Ljava/util/function/Consumer;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;
    .registers 15

    .line 430
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "displayUserApprovalDialog: createIfaceType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", requestorWs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", impact="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 433
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mContext:Landroid/net/wifi/WifiContext;

    const/4 v2, 0x0

    .line 434
    invoke-virtual {p2, v2}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v2}, Landroid/os/WorkSource;->getUid(I)I

    move-result p2

    .line 433
    invoke-virtual {v0, v1, v3, p2}, Lcom/android/server/wifi/FrameworkFacade;->getAppName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object p2

    .line 435
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InterfaceConflictManager;->getInterfaceName(I)Ljava/lang/String;

    move-result-object v0

    .line 436
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 437
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 438
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_44
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8c

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 439
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {p0, v5}, Lcom/android/server/wifi/InterfaceConflictManager;->getInterfaceName(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v5, v2

    .line 440
    :goto_60
    iget-object v6, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Landroid/os/WorkSource;

    invoke-virtual {v6}, Landroid/os/WorkSource;->size()I

    move-result v6

    if-ge v5, v6, :cond_44

    .line 441
    iget-object v6, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v7, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mContext:Landroid/net/wifi/WifiContext;

    iget-object v8, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Landroid/os/WorkSource;

    .line 442
    invoke-virtual {v8, v5}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Landroid/os/WorkSource;

    .line 443
    invoke-virtual {v9, v5}, Landroid/os/WorkSource;->getUid(I)I

    move-result v9

    .line 442
    invoke-virtual {v6, v7, v8, v9}, Lcom/android/server/wifi/FrameworkFacade;->getAppName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/CharSequence;

    move-result-object v6

    .line 443
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 441
    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_60

    .line 446
    :cond_8c
    const-string p3, ", "

    invoke-static {p3, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    .line 447
    invoke-static {p3, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p3

    .line 449
    iget-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 450
    new-instance v4, Lcom/android/server/wifi/InterfaceConflictManager$2;

    invoke-direct {v4, p0, p1, p4}, Lcom/android/server/wifi/InterfaceConflictManager$2;-><init>(Lcom/android/server/wifi/InterfaceConflictManager;ILjava/util/function/Consumer;)V

    .line 476
    iget-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mWifiDialogManager:Lcom/android/server/wifi/WifiDialogManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiDialogManager;->createSimpleDialogBuilder()Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    const p4, 0x7f080067

    filled-new-array {p2, v0, v2, p3}, [Ljava/lang/Object;

    move-result-object v5

    .line 477
    invoke-virtual {v1, p4, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    .line 479
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result p4

    const/4 v3, 0x1

    if-ne p4, v3, :cond_c9

    const p4, 0x7f080064

    filled-new-array {p2, v0, v2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, p4, p2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_d4

    :cond_c9
    const p4, 0x7f080065

    .line 482
    filled-new-array {p2, v0, v2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, p4, p2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 479
    :goto_d4
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setMessage(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    const p2, 0x7f08005e

    .line 485
    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setPositiveButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    const p2, 0x7f080066

    .line 486
    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setNegativeButtonText(Ljava/lang/String;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 487
    invoke-virtual {p1, v4, p0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->setCallback(Lcom/android/server/wifi/WifiDialogManager$SimpleDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;

    move-result-object p0

    .line 488
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$SimpleDialogBuilder;->build()Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object p0

    return-object p0
.end method

.method private getInterfaceName(I)Ljava/lang/String;
    .registers 3

    .line 492
    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-eqz p1, :cond_37

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2f

    const/4 v0, 0x2

    if-eq p1, v0, :cond_27

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1f

    const/4 v0, 0x4

    if-eq p1, v0, :cond_17

    .line 506
    const-string p0, "Unknown"

    return-object p0

    :cond_17
    const p1, 0x7f080061

    .line 504
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f
    const p1, 0x7f080062

    .line 502
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_27
    const p1, 0x7f080060

    .line 499
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2f
    const p1, 0x7f08005f

    .line 497
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_37
    const p1, 0x7f080063

    .line 495
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isUserApprovalEnabled()Z
    .registers 2

    .line 223
    iget-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverride:Z

    if-eqz v0, :cond_7

    .line 224
    iget-boolean p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverrideValue:Z

    return p0

    .line 226
    :cond_7
    iget-boolean p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeeded:Z

    return p0
.end method

.method private synthetic lambda$manageInterfaceConflictForStateMachine$1(Ljava/lang/String;ILcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;Ljava/lang/Boolean;)V
    .registers 7

    .line 390
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": User response to creating "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/InterfaceConflictManager;->getInterfaceName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 392
    iget-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object p2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mDialogTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 393
    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    const/4 p1, 0x0

    .line 394
    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentWaitingState:Lcom/android/server/wifi/util/WaitingState;

    .line 395
    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentTargetState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 396
    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 397
    invoke-virtual {p3, p4}, Lcom/android/server/wifi/util/WaitingState;->sendTransitionStateCommand(Lcom/android/wifi/x/com/android/internal/util/State;)V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 2

    .line 94
    const-string v0, "Dialog timed out."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Lcom/android/server/wifi/InterfaceConflictManager;->reset()V

    return-void
.end method

.method private localLog(Ljava/lang/String;)V
    .registers 3

    .line 550
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 551
    iget-boolean p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_f

    .line 552
    const-string p0, "InterfaceConflictManager"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_f
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 560
    const-string p1, "dump of InterfaceConflictManager:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 561
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mUserApprovalNeeded="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeeded:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 562
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mUserApprovalNeededOverride="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverride:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 563
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mUserApprovalNeededOverrideValue="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverrideValue:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 564
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mUserApprovalPending="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPending:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 565
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mUserApprovalPendingTag="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPendingTag:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 566
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mUserJustApproved="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 567
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mUserApprovalNotRequireForDisconnectedP2p="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNotRequireForDisconnectedP2p:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 569
    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {p0, p2}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 141
    iput-boolean p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public handleBootCompleted()V
    .registers 4

    .line 535
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020077

    .line 536
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeeded:Z

    const v1, 0x7f01000d

    .line 538
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_22

    .line 541
    array-length v2, v1

    if-nez v2, :cond_1c

    goto :goto_22

    .line 542
    :cond_1c
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2, v1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    goto :goto_24

    .line 541
    :cond_22
    :goto_22
    sget-object v2, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 542
    :goto_24
    iput-object v2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalExemptedPackages:Ljava/util/Set;

    const v1, 0x7f020076

    .line 543
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNotRequireForDisconnectedP2p:Z

    return-void
.end method

.method public manageInterfaceConflictForStateMachine(Ljava/lang/String;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/StateMachine;Lcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;ILandroid/os/WorkSource;Z)I
    .registers 23

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move/from16 v3, p6

    move-object/from16 v6, p7

    .line 299
    iget-object v7, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 301
    :try_start_b
    iget-boolean v4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPending:Z

    const/4 v5, 0x2

    if-eqz v4, :cond_39

    iget-object v4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPendingTag:Ljava/lang/String;

    invoke-static {p1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 302
    const-string v0, "InterfaceConflictManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": rejected since there\'s a pending user approval for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPendingTag:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    monitor-exit v7

    return v5

    :catchall_35
    move-exception v0

    move-object p0, v0

    goto/16 :goto_1aa

    .line 308
    :cond_39
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v8, "pending_user_decision"

    const/4 v9, 0x0

    invoke-virtual {v4, v8, v9}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 311
    invoke-static {v0}, Lcom/android/server/wifi/util/WaitingState;->wasMessageInWaitingState(Landroid/os/Message;)Z

    move-result v8

    if-nez v4, :cond_175

    if-eqz v8, :cond_52

    .line 312
    iget-boolean v10, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    if-nez v10, :cond_52

    goto/16 :goto_175

    .line 323
    :cond_52
    iget-boolean v4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPending:Z

    const/4 v8, 0x1

    if-eqz v4, :cond_72

    .line 324
    const-string p0, "InterfaceConflictManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": trying for another potentially waiting operation - but should be in a waiting state!?"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    invoke-virtual {v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 328
    monitor-exit v7

    return v8

    .line 332
    :cond_72
    invoke-direct {p0}, Lcom/android/server/wifi/InterfaceConflictManager;->isUserApprovalEnabled()Z

    move-result v4

    if-nez v4, :cond_7a

    monitor-exit v7

    return v9

    :cond_7a
    if-eqz p8, :cond_7e

    .line 335
    monitor-exit v7

    return v9

    .line 338
    :cond_7e
    iget-object v4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mHdm:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v4, v3, v9, v6}, Lcom/android/server/wifi/HalDeviceManager;->reportImpactToCreateIface(IZLandroid/os/WorkSource;)Ljava/util/List;

    move-result-object v10

    .line 340
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": Asking user about creating the interface, impact="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    if-eqz v10, :cond_15f

    .line 341
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_a5

    goto/16 :goto_15f

    .line 348
    :cond_a5
    iget-boolean v4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNotRequireForDisconnectedP2p:Z

    if-eqz v4, :cond_cb

    iget-boolean v4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mIsP2pConnected:Z

    if-nez v4, :cond_cb

    .line 349
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    if-ne v4, v8, :cond_cb

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_cb

    .line 350
    const-string v0, "InterfaceConflictManager: existing interface is p2p and it is not connected - proceeding"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 352
    monitor-exit v7

    return v9

    .line 356
    :cond_cb
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    if-ne v4, v8, :cond_100

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x4

    if-ne v4, v5, :cond_100

    .line 357
    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/os/WorkSource;

    new-instance v5, Landroid/os/WorkSource;

    const/16 v11, 0x3f2

    invoke-direct {v5, v11}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_100

    .line 358
    const-string v0, "InterfaceConflictManager: existing interface is NAN and it is opportunistic - proceeding"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 359
    monitor-exit v7

    return v9

    .line 363
    :cond_100
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_104
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Pair;

    .line 364
    iget-object v11, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 365
    invoke-virtual {v11, v6}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object v11

    iget-object v12, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Integer;

    .line 366
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    iget-object v13, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Landroid/os/WorkSource;

    invoke-virtual {v13, v5}, Lcom/android/server/wifi/WifiInjector;->makeWsHelper(Landroid/os/WorkSource;)Lcom/android/server/wifi/util/WorkSourceHelper;

    move-result-object v5

    .line 364
    invoke-virtual {p0, v3, v11, v12, v5}, Lcom/android/server/wifi/InterfaceConflictManager;->needsUserApprovalToDelete(ILcom/android/server/wifi/util/WorkSourceHelper;ILcom/android/server/wifi/util/WorkSourceHelper;)Z

    move-result v5

    if-eqz v5, :cond_104

    .line 379
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    const-string v5, "pending_user_decision"

    invoke-virtual {v4, v5, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 380
    invoke-virtual {v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 381
    invoke-virtual/range {p3 .. p4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 383
    iput-boolean v8, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPending:Z

    .line 384
    iput-object p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPendingTag:Ljava/lang/String;

    move-object/from16 v4, p4

    .line 385
    iput-object v4, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentWaitingState:Lcom/android/server/wifi/util/WaitingState;

    move-object/from16 v5, p5

    .line 386
    iput-object v5, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentTargetState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 387
    iput-boolean v9, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    .line 388
    new-instance v0, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/InterfaceConflictManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/InterfaceConflictManager;Ljava/lang/String;ILcom/android/server/wifi/util/WaitingState;Lcom/android/wifi/x/com/android/internal/util/State;)V

    invoke-direct {p0, v3, v6, v10, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->createUserApprovalDialog(ILandroid/os/WorkSource;Ljava/util/List;Ljava/util/function/Consumer;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    .line 399
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->launchDialog()V

    .line 412
    monitor-exit v7

    return v8

    .line 373
    :cond_15d
    monitor-exit v7

    return v9

    .line 342
    :cond_15f
    :goto_15f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": Either can\'t create interface or can w/o sid-effects - proceeding"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 344
    monitor-exit v7

    return v9

    .line 313
    :cond_175
    :goto_175
    iput-boolean v9, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPending:Z

    const/4 v0, 0x0

    .line 314
    iput-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPendingTag:Ljava/lang/String;

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": Executing a command with user approval result: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isReexecutedCommand: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", wasInWaitingState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 319
    iget-boolean p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    if-eqz p0, :cond_1a8

    move v5, v9

    :cond_1a8
    monitor-exit v7

    return v5

    .line 413
    :goto_1aa
    monitor-exit v7
    :try_end_1ab
    .catchall {:try_start_b .. :try_end_1ab} :catchall_35

    throw p0
.end method

.method public needsUserApprovalToDelete(ILcom/android/server/wifi/util/WorkSourceHelper;ILcom/android/server/wifi/util/WorkSourceHelper;)Z
    .registers 10

    .line 161
    invoke-direct {p0}, Lcom/android/server/wifi/InterfaceConflictManager;->isUserApprovalEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 166
    :cond_8
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalExemptedPackages:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    .line 168
    invoke-virtual {p2}, Lcom/android/server/wifi/util/WorkSourceHelper;->getWorkSource()Landroid/os/WorkSource;

    move-result-object v0

    move v2, v1

    .line 169
    :goto_15
    invoke-virtual {v0}, Landroid/os/WorkSource;->size()I

    move-result v3

    if-ge v2, v3, :cond_2b

    .line 170
    iget-object v3, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalExemptedPackages:Ljava/util/Set;

    invoke-virtual {v0, v2}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    goto :goto_2c

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_2b
    return v1

    .line 180
    :cond_2c
    :goto_2c
    invoke-virtual {p2}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result p0

    const/4 p2, 0x1

    if-le p0, p2, :cond_5b

    .line 181
    invoke-virtual {p4}, Lcom/android/server/wifi/util/WorkSourceHelper;->getRequestorWsPriority()I

    move-result p0

    if-nez p0, :cond_3a

    goto :goto_5b

    :cond_3a
    const/4 p0, 0x4

    const/4 p4, 0x3

    if-eq p1, p2, :cond_54

    const/4 v0, 0x2

    if-ne p1, v0, :cond_42

    goto :goto_54

    :cond_42
    if-ne p1, p4, :cond_4b

    if-eq p3, p2, :cond_4a

    if-eq p3, v0, :cond_4a

    if-ne p3, p0, :cond_59

    :cond_4a
    return p2

    :cond_4b
    if-ne p1, p0, :cond_59

    if-eq p3, p2, :cond_53

    if-eq p3, v0, :cond_53

    if-ne p3, p4, :cond_59

    :cond_53
    return p2

    :cond_54
    :goto_54
    if-eq p3, p4, :cond_5a

    if-ne p3, p0, :cond_59

    goto :goto_5a

    :cond_59
    return v1

    :cond_5a
    :goto_5a
    return p2

    :cond_5b
    :goto_5b
    return v1
.end method

.method public reset()V
    .registers 4

    .line 514
    const-string v0, "Resetting."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 515
    iget-object v0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 516
    :try_start_8
    iget-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentWaitingState:Lcom/android/server/wifi/util/WaitingState;

    if-eqz v1, :cond_16

    iget-object v2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentTargetState:Lcom/android/wifi/x/com/android/internal/util/State;

    if-eqz v2, :cond_16

    .line 517
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/util/WaitingState;->sendTransitionStateCommand(Lcom/android/wifi/x/com/android/internal/util/State;)V

    goto :goto_16

    :catchall_14
    move-exception p0

    goto :goto_32

    :cond_16
    :goto_16
    const/4 v1, 0x0

    .line 519
    iput-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentWaitingState:Lcom/android/server/wifi/util/WaitingState;

    .line 520
    iput-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentTargetState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 521
    iget-object v2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mCurrentDialogHandle:Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    if-eqz v2, :cond_22

    .line 522
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiDialogManager$DialogHandle;->dismissDialog()V

    :cond_22
    const/4 v2, 0x0

    .line 524
    iput-boolean v2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPending:Z

    .line 525
    iput-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalPendingTag:Ljava/lang/String;

    .line 526
    iput-boolean v2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserJustApproved:Z

    .line 527
    iget-object v1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object p0, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mDialogTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 528
    monitor-exit v0

    return-void

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_14

    throw p0
.end method

.method public setUserApprovalNeededOverride(ZZ)V
    .registers 5

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setUserApprovalNeededOverride: override="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", overrideValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/InterfaceConflictManager;->localLog(Ljava/lang/String;)V

    .line 218
    iput-boolean p1, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverride:Z

    .line 219
    iput-boolean p2, p0, Lcom/android/server/wifi/InterfaceConflictManager;->mUserApprovalNeededOverrideValue:Z

    return-void
.end method
