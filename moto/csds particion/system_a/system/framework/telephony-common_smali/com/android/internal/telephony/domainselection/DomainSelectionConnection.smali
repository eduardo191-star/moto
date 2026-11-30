.class public Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;
.super Ljava/lang/Object;
.source "DomainSelectionConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$TransportSelectorCallbackAdaptor;,
        Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;,
        Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;,
        Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$WwanSelectorCallbackAdaptor;,
        Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionCallback;
    }
.end annotation


# static fields
.field private static final blacklist DBG:Z

.field protected static final blacklist EVENT_EMERGENCY_NETWORK_SCAN_RESULT:I = 0x1

.field protected static final blacklist EVENT_LAST:I = 0x5

.field protected static final blacklist EVENT_QUALIFIED_NETWORKS_CHANGED:I = 0x2

.field protected static final blacklist EVENT_RESET_NETWORK_SCAN_DONE:I = 0x5

.field protected static final blacklist EVENT_SERVICE_BINDING_TIMEOUT:I = 0x4

.field protected static final blacklist EVENT_SERVICE_CONNECTED:I = 0x3


# instance fields
.field private final blacklist mController:Lcom/android/internal/telephony/domainselection/DomainSelectionController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDisconnectCause:I

.field private blacklist mDomainSelector:Lcom/android/internal/telephony/IDomainSelector;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field protected blacklist mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mIsEmergency:Z

.field private blacklist mIsTestMode:Z

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mLooper:Landroid/os/Looper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mOnComplete:Lcom/android/internal/infra/AndroidFuture;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/infra/AndroidFuture<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPendingScanRequest:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field protected blacklist mPhone:Lcom/android/internal/telephony/Phone;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPreciseDisconnectCause:I

.field private blacklist mReasonMessage:Ljava/lang/String;

.field private blacklist mRegisteredRegistrant:Z

.field private blacklist mResultCallback:Lcom/android/internal/telephony/IWwanSelectorResultCallback;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mSelectorType:I

.field private blacklist mStatus:I

.field protected blacklist mTag:Ljava/lang/String;

.field private final blacklist mTransportSelectorCallback:Lcom/android/internal/telephony/ITransportSelectorCallback;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mWwanSelectorCallback:Lcom/android/internal/telephony/IWwanSelectorCallback;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmController(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/domainselection/DomainSelectionController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mController:Lcom/android/internal/telephony/domainselection/DomainSelectionController;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsEmergency(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mIsEmergency:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsTestMode(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mIsTestMode:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPendingScanRequest(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPendingScanRequest:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmResultCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/IWwanSelectorResultCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mResultCallback:Lcom/android/internal/telephony/IWwanSelectorResultCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSelectionAttributes(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Landroid/telephony/DomainSelectionService$SelectionAttributes;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSelectorType(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectorType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTransportSelectorCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/ITransportSelectorCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTransportSelectorCallback:Lcom/android/internal/telephony/ITransportSelectorCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWwanSelectorCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/IWwanSelectorCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mWwanSelectorCallback:Lcom/android/internal/telephony/IWwanSelectorCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDomainSelector(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Lcom/android/internal/telephony/IDomainSelector;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDomainSelector:Lcom/android/internal/telephony/IDomainSelector;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmResultCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Lcom/android/internal/telephony/IWwanSelectorResultCallback;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mResultCallback:Lcom/android/internal/telephony/IWwanSelectorResultCallback;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWwanSelectorCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Lcom/android/internal/telephony/IWwanSelectorCallback;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mWwanSelectorCallback:Lcom/android/internal/telephony/IWwanSelectorCallback;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mclearState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->clearState(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearWaitingForServiceBinding(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->clearWaitingForServiceBinding()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdispose(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->dispose()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->setState(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mwaitForServiceBinding(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Landroid/telephony/DomainSelectionService$SelectionAttributes;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->waitForServiceBinding(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDBG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->DBG:Z

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 65
    sget-boolean v0, Lcom/android/internal/telephony/util/TelephonyUtils;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->DBG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;IZLcom/android/internal/telephony/domainselection/DomainSelectionController;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/domainselection/DomainSelectionController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 370
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 314
    const-string v0, "DomainSelectionConnection"

    iput-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTag:Ljava/lang/String;

    .line 316
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    .line 317
    new-instance v0, Lcom/android/internal/telephony/LocalLog;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    const/4 v0, 0x0

    .line 354
    iput-boolean v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mIsTestMode:Z

    const/4 v0, -0x1

    .line 356
    iput v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDisconnectCause:I

    .line 357
    iput v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPreciseDisconnectCause:I

    const/4 v0, 0x0

    .line 358
    iput-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mReasonMessage:Ljava/lang/String;

    .line 371
    iput-object p4, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mController:Lcom/android/internal/telephony/domainselection/DomainSelectionController;

    .line 372
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 373
    iput p2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectorType:I

    .line 374
    iput-boolean p3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mIsEmergency:Z

    .line 375
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLooper:Landroid/os/Looper;

    .line 377
    new-instance p1, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$TransportSelectorCallbackAdaptor;

    invoke-direct {p1, p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$TransportSelectorCallbackAdaptor;-><init>(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$TransportSelectorCallbackAdaptor-IA;)V

    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTransportSelectorCallback:Lcom/android/internal/telephony/ITransportSelectorCallback;

    .line 378
    new-instance p1, Lcom/android/internal/infra/AndroidFuture;

    invoke-direct {p1}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mOnComplete:Lcom/android/internal/infra/AndroidFuture;

    return-void
.end method

.method private blacklist checkState(I)Z
    .registers 2

    .line 784
    iget p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mStatus:I

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_7

    const/4 p0, 0x1

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    return p0
.end method

.method private blacklist clearState(I)V
    .registers 3

    .line 780
    iget v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mStatus:I

    not-int p1, p1

    and-int/2addr p1, v0

    iput p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mStatus:I

    return-void
.end method

.method private blacklist clearWaitingForServiceBinding()V
    .registers 3

    const/4 v0, 0x4

    .line 683
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 684
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->clearState(I)V

    .line 685
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    if-eqz p0, :cond_11

    .line 686
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_11
    return-void
.end method

.method private blacklist dispose()V
    .registers 4

    const/4 v0, 0x1

    .line 721
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->setState(I)V

    .line 722
    iget-boolean v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mRegisteredRegistrant:Z

    if-eqz v1, :cond_12

    .line 723
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Phone;->unregisterForEmergencyNetworkScan(Landroid/os/Handler;)V

    const/4 v1, 0x0

    .line 724
    iput-boolean v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mRegisteredRegistrant:Z

    .line 726
    :cond_12
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onCancel(Z)V

    .line 727
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mController:Lcom/android/internal/telephony/domainselection/DomainSelectionController;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionController;->removeConnection(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)V

    .line 728
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 729
    :cond_22
    iput-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    return-void
.end method

.method private static blacklist getTransportFromAccessNetwork(I)I
    .registers 2

    .line 0
    const/4 v0, 0x5

    if-ne p0, v0, :cond_5

    const/4 p0, 0x2

    goto :goto_6

    :cond_5
    const/4 p0, 0x1

    :goto_6
    return p0
.end method

.method private blacklist onCancel(Z)V
    .registers 5

    const/4 v0, 0x0

    .line 571
    iput-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPendingScanRequest:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    const/16 v1, 0x8

    .line 572
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 573
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->clearState(I)V

    .line 574
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/Phone;->cancelEmergencyNetworkScan(ZLandroid/os/Message;)V

    :cond_13
    return-void
.end method

.method private blacklist setState(I)V
    .registers 3

    .line 776
    iget v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mStatus:I

    or-int/2addr p1, v0

    iput p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mStatus:I

    return-void
.end method

.method private blacklist waitForServiceBinding(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V
    .registers 5

    const/4 v0, 0x1

    .line 669
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v0

    if-nez v0, :cond_2a

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_2a

    .line 673
    :cond_f
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->setState(I)V

    const/4 v1, 0x0

    .line 674
    iput-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDomainSelector:Lcom/android/internal/telephony/IDomainSelector;

    .line 675
    iput-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mResultCallback:Lcom/android/internal/telephony/IWwanSelectorResultCallback;

    if-eqz p1, :cond_1a

    goto :goto_1e

    .line 676
    :cond_1a
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getSelectionAttributesToRebindService()Landroid/telephony/DomainSelectionService$SelectionAttributes;

    move-result-object p1

    :goto_1e
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;

    .line 677
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->initHandler()V

    .line 678
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    const-wide/16 v1, 0xfa0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2a
    :goto_2a
    return-void
.end method


# virtual methods
.method public blacklist cancelSelection()V
    .registers 1

    .line 583
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->finishSelection()V

    return-void
.end method

.method public blacklist dump(Ljava/io/PrintWriter;)V
    .registers 2
    .param p1    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 846
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method public blacklist finishSelection()V
    .registers 5

    .line 625
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 627
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDomainSelector:Lcom/android/internal/telephony/IDomainSelector;

    if-eqz v1, :cond_f

    .line 628
    invoke-interface {v1}, Lcom/android/internal/telephony/IDomainSelector;->finishSelection()V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_a} :catch_d
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception v1

    goto :goto_2c

    :catch_d
    move-exception v1

    goto :goto_15

    .line 633
    :cond_f
    :goto_f
    :try_start_f
    invoke-direct {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->dispose()V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_13

    goto :goto_2a

    :catchall_13
    move-exception p0

    goto :goto_30

    .line 631
    :goto_15
    :try_start_15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "finishSelection exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->loge(Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_15 .. :try_end_29} :catchall_b

    goto :goto_f

    .line 635
    :goto_2a
    :try_start_2a
    monitor-exit v0

    return-void

    .line 633
    :goto_2c
    invoke-direct {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->dispose()V

    .line 634
    throw v1

    .line 635
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_13

    throw p0
.end method

.method public blacklist getCompletableFuture()Ljava/util/concurrent/CompletableFuture;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 414
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mOnComplete:Lcom/android/internal/infra/AndroidFuture;

    return-object p0
.end method

.method public blacklist getDisconnectCause()I
    .registers 1

    .line 812
    iget p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDisconnectCause:I

    return p0
.end method

.method public blacklist getImsReasonInfo()Landroid/telephony/ims/ImsReasonInfo;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 827
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getSelectionAttributes()Landroid/telephony/DomainSelectionService$SelectionAttributes;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 832
    :cond_8
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getSelectionAttributes()Landroid/telephony/DomainSelectionService$SelectionAttributes;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/DomainSelectionService$SelectionAttributes;->getPsDisconnectCause()Landroid/telephony/ims/ImsReasonInfo;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getPhone()Lcom/android/internal/telephony/Phone;
    .registers 1
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 423
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method public blacklist getPhoneId()I
    .registers 1

    .line 839
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    return p0
.end method

.method public blacklist getPreciseDisconnectCause()I
    .registers 1

    .line 816
    iget p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPreciseDisconnectCause:I

    return p0
.end method

.method public blacklist getPreferredTransport(ILjava/util/List;)I
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PROTECTED:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworks;",
            ">;)I"
        }
    .end annotation

    .line 757
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworks;

    .line 758
    iget-object v1, v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworks;->qualifiedNetworks:[I

    array-length v2, v1

    if-lez v2, :cond_4

    .line 759
    iget v0, v0, Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworks;->apnType:I

    if-ne v0, p1, :cond_4

    const/4 p0, 0x0

    .line 760
    aget p0, v1, p0

    invoke-static {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getTransportFromAccessNetwork(I)I

    move-result p0

    return p0

    .line 765
    :cond_21
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getPreferredTransport no network found for "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/telephony/data/ApnSetting;->getApnTypeString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->loge(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public blacklist getReasonMessage()Ljava/lang/String;
    .registers 1

    .line 820
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mReasonMessage:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist getSelectionAttributes()Landroid/telephony/DomainSelectionService$SelectionAttributes;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 387
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;

    return-object p0
.end method

.method protected blacklist getSelectionAttributesToRebindService()Landroid/telephony/DomainSelectionService$SelectionAttributes;
    .registers 1

    .line 712
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;

    return-object p0
.end method

.method protected blacklist getTerminationCauseForSelectionTimeout()I
    .registers 1

    .line 0
    const/16 p0, 0xd

    return p0
.end method

.method public blacklist getTransportSelectorCallback()Lcom/android/internal/telephony/ITransportSelectorCallback;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 396
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTransportSelectorCallback:Lcom/android/internal/telephony/ITransportSelectorCallback;

    return-object p0
.end method

.method public blacklist getWwanSelectorResultCallback()Lcom/android/internal/telephony/IWwanSelectorResultCallback;
    .registers 1
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 405
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mResultCallback:Lcom/android/internal/telephony/IWwanSelectorResultCallback;

    return-object p0
.end method

.method protected blacklist initHandler()V
    .registers 3

    .line 733
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    if-nez v0, :cond_d

    new-instance v0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;-><init>(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    :cond_d
    return-void
.end method

.method public blacklist isWaitingForServiceBinding()Z
    .registers 2

    const/4 v0, 0x4

    .line 717
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method protected blacklist logd(Ljava/lang/String;)V
    .registers 2

    .line 850
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTag:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 3

    .line 859
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTag:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 860
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist logi(Ljava/lang/String;)V
    .registers 3

    .line 854
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTag:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist onCancel()V
    .registers 2

    const/4 v0, 0x0

    .line 567
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onCancel(Z)V

    return-void
.end method

.method public blacklist onCreated()V
    .registers 1

    .line 0
    return-void
.end method

.method public blacklist onDomainSelected(I)V
    .registers 2

    .line 546
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getCompletableFuture()Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    .line 547
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public blacklist onDomainSelected(IZ)V
    .registers 3

    .line 559
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onDomainSelected(I)V

    return-void
.end method

.method protected blacklist onQualifiedNetworksChanged(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/data/AccessNetworksManager$QualifiedNetworks;",
            ">;)V"
        }
    .end annotation

    .line 740
    iget-boolean p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mIsEmergency:Z

    if-eqz p1, :cond_12

    iget p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectorType:I

    const/4 p1, 0x1

    if-eq p0, p1, :cond_a

    goto :goto_12

    .line 743
    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "DomainSelectionConnection for emergency calls should override onQualifiedNetworksChanged()"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_12
    :goto_12
    return-void
.end method

.method public blacklist onRequestEmergencyNetworkScan([IIZ)V
    .registers 9
    .param p1    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 496
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 497
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    const/16 v2, 0x8

    if-eqz v1, :cond_6e

    const/4 v1, 0x1

    .line 498
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v3

    if-nez v3, :cond_6e

    .line 499
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v3

    if-eqz v3, :cond_17

    goto :goto_6e

    :cond_17
    const/16 v3, 0x10

    .line 505
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v4

    if-eqz v4, :cond_3a

    .line 506
    iget-object p3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPendingScanRequest:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    if-eqz p3, :cond_2c

    .line 510
    const-string p1, "onRequestEmergencyNetworkScan consecutive scan requests"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->logi(Ljava/lang/String;)V

    .line 511
    monitor-exit v0

    return-void

    :catchall_2a
    move-exception p0

    goto :goto_88

    .line 516
    :cond_2c
    const-string p3, "onRequestEmergencyNetworkScan reset not completed"

    invoke-virtual {p0, p3}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->logi(Ljava/lang/String;)V

    .line 518
    new-instance p3, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    invoke-direct {p3, p1, p2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;-><init>([II)V

    iput-object p3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPendingScanRequest:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    .line 519
    monitor-exit v0

    return-void

    :cond_3a
    if-eqz p3, :cond_54

    .line 521
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->setState(I)V

    .line 522
    new-instance v1, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    invoke-direct {v1, p1, p2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;-><init>([II)V

    iput-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPendingScanRequest:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    .line 523
    iget-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    const/4 p2, 0x5

    .line 524
    invoke-virtual {p0, p2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 523
    invoke-virtual {p1, p3, p0}, Lcom/android/internal/telephony/Phone;->cancelEmergencyNetworkScan(ZLandroid/os/Message;)V

    .line 525
    monitor-exit v0

    return-void

    .line 528
    :cond_54
    iget-boolean p3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mRegisteredRegistrant:Z

    const/4 v3, 0x0

    if-nez p3, :cond_62

    .line 529
    iget-object p3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v4, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    invoke-virtual {p3, v4, v1, v3}, Lcom/android/internal/telephony/Phone;->registerForEmergencyNetworkScan(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 531
    iput-boolean v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mRegisteredRegistrant:Z

    .line 533
    :cond_62
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->setState(I)V

    .line 534
    iget-object p3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p3, p1, p2, v3}, Lcom/android/internal/telephony/Phone;->triggerEmergencyNetworkScan([IILandroid/os/Message;)V

    .line 535
    iput-object v3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPendingScanRequest:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    .line 536
    monitor-exit v0

    return-void

    .line 500
    :cond_6e
    :goto_6e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "onRequestEmergencyNetworkScan waitResult="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 501
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 500
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->logi(Ljava/lang/String;)V

    .line 502
    monitor-exit v0

    return-void

    .line 536
    :goto_88
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_3 .. :try_end_89} :catchall_2a

    throw p0
.end method

.method public blacklist onSelectionTerminated(I)V
    .registers 2

    .line 0
    return-void
.end method

.method protected blacklist onServiceBindingTimeout()V
    .registers 3

    .line 693
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 694
    :try_start_4
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 695
    const-string v1, "onServiceBindingTimeout disposed"

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->logi(Ljava/lang/String;)V

    .line 696
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    goto :goto_1f

    .line 699
    :cond_13
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getTerminationCauseForSelectionTimeout()I

    move-result v1

    .line 698
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onSelectionTerminated(I)V

    .line 700
    invoke-direct {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->dispose()V

    .line 701
    monitor-exit v0

    return-void

    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_4 .. :try_end_20} :catchall_11

    throw p0
.end method

.method public blacklist onServiceConnected()V
    .registers 3

    .line 640
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 641
    :try_start_4
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v1

    if-nez v1, :cond_1f

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_1f

    .line 645
    :cond_12
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->initHandler()V

    .line 646
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 647
    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    goto :goto_26

    .line 642
    :cond_1f
    :goto_1f
    const-string v1, "onServiceConnected disposed or not waiting for the binding"

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->logi(Ljava/lang/String;)V

    .line 643
    monitor-exit v0

    return-void

    .line 647
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_4 .. :try_end_27} :catchall_1d

    throw p0
.end method

.method public blacklist onServiceDisconnected()V
    .registers 4

    .line 652
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 653
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mHandler:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;

    if-eqz v1, :cond_e

    const/4 v2, 0x3

    .line 654
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_e

    :catchall_c
    move-exception p0

    goto :goto_29

    :cond_e
    :goto_e
    const/4 v1, 0x1

    .line 656
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_23

    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->checkState(I)Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_23

    .line 664
    :cond_1e
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->waitForServiceBinding(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V

    .line 665
    monitor-exit v0

    return-void

    .line 659
    :cond_23
    :goto_23
    iput-object v2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDomainSelector:Lcom/android/internal/telephony/IDomainSelector;

    .line 660
    iput-object v2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mResultCallback:Lcom/android/internal/telephony/IWwanSelectorResultCallback;

    .line 661
    monitor-exit v0

    return-void

    .line 665
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_c

    throw p0
.end method

.method public blacklist onWlanSelected()V
    .registers 1

    .line 0
    return-void
.end method

.method public blacklist onWlanSelected(Z)V
    .registers 2

    .line 464
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onWlanSelected()V

    return-void
.end method

.method public blacklist onWwanSelected()V
    .registers 1

    .line 0
    return-void
.end method

.method public blacklist reselectDomain(Landroid/telephony/DomainSelectionService$SelectionAttributes;)Ljava/util/concurrent/CompletableFuture;
    .registers 6
    .param p1    # Landroid/telephony/DomainSelectionService$SelectionAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/telephony/DomainSelectionService$SelectionAttributes;",
            ")",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 594
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 595
    :try_start_3
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;

    .line 596
    new-instance v1, Lcom/android/internal/infra/AndroidFuture;

    invoke-direct {v1}, Lcom/android/internal/infra/AndroidFuture;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mOnComplete:Lcom/android/internal/infra/AndroidFuture;

    const/4 v1, 0x2

    .line 597
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->clearState(I)V
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_36

    const/4 v1, 0x0

    .line 599
    :try_start_11
    iget-object v2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDomainSelector:Lcom/android/internal/telephony/IDomainSelector;

    if-nez v2, :cond_2f

    .line 601
    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->getSelectionAttributesToRebindService()Landroid/telephony/DomainSelectionService$SelectionAttributes;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;

    .line 602
    iget-object v2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mController:Lcom/android/internal/telephony/domainselection/DomainSelectionController;

    iget-object v3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTransportSelectorCallback:Lcom/android/internal/telephony/ITransportSelectorCallback;

    invoke-virtual {v2, p1, v3}, Lcom/android/internal/telephony/domainselection/DomainSelectionController;->selectDomain(Landroid/telephony/DomainSelectionService$SelectionAttributes;Lcom/android/internal/telephony/ITransportSelectorCallback;)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 604
    invoke-direct {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->clearWaitingForServiceBinding()V

    goto :goto_32

    :catch_29
    move-exception p1

    goto :goto_38

    .line 606
    :cond_2b
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->waitForServiceBinding(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V

    goto :goto_32

    .line 609
    :cond_2f
    invoke-interface {v2, p1}, Lcom/android/internal/telephony/IDomainSelector;->reselectDomain(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_32} :catch_29
    .catchall {:try_start_11 .. :try_end_32} :catchall_53

    .line 616
    :goto_32
    :try_start_32
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mOnComplete:Lcom/android/internal/infra/AndroidFuture;

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    return-object p0

    :catchall_36
    move-exception p0

    goto :goto_57

    .line 612
    :goto_38
    :try_start_38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reselectDomain exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->loge(Ljava/lang/String;)V

    .line 614
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->waitForServiceBinding(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V
    :try_end_4f
    .catchall {:try_start_38 .. :try_end_4f} :catchall_53

    .line 616
    :try_start_4f
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mOnComplete:Lcom/android/internal/infra/AndroidFuture;

    monitor-exit v0

    return-object p0

    :catchall_53
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mOnComplete:Lcom/android/internal/infra/AndroidFuture;

    monitor-exit v0

    return-object p0

    .line 618
    :goto_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_4f .. :try_end_58} :catchall_36

    throw p0
.end method

.method public blacklist selectDomain(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V
    .registers 5
    .param p1    # Landroid/telephony/DomainSelectionService$SelectionAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PROTECTED:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 433
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 434
    :try_start_3
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mSelectionAttributes:Landroid/telephony/DomainSelectionService$SelectionAttributes;

    .line 435
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mController:Lcom/android/internal/telephony/domainselection/DomainSelectionController;

    iget-object v2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mTransportSelectorCallback:Lcom/android/internal/telephony/ITransportSelectorCallback;

    invoke-virtual {v1, p1, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionController;->selectDomain(Landroid/telephony/DomainSelectionService$SelectionAttributes;Lcom/android/internal/telephony/ITransportSelectorCallback;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 436
    invoke-direct {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->clearWaitingForServiceBinding()V

    goto :goto_18

    :catchall_13
    move-exception p0

    goto :goto_1a

    .line 438
    :cond_15
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->waitForServiceBinding(Landroid/telephony/DomainSelectionService$SelectionAttributes;)V

    .line 440
    :goto_18
    monitor-exit v0

    return-void

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_13

    throw p0
.end method

.method public blacklist setDisconnectCause(IILjava/lang/String;)V
    .registers 4

    .line 806
    iput p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mDisconnectCause:I

    .line 807
    iput p2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mPreciseDisconnectCause:I

    .line 808
    iput-object p3, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mReasonMessage:Ljava/lang/String;

    return-void
.end method

.method public blacklist setTestMode(Z)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 794
    iput-boolean p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->mIsTestMode:Z

    return-void
.end method
