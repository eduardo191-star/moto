.class public Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;
.super Ljava/lang/Object;
.source "ConnectivityService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NetworkRequestInfo"
.end annotation


# instance fields
.field private mActiveRequest:Landroid/net/NetworkRequest;

.field final mAsUid:I

.field private final mBinder:Landroid/os/IBinder;

.field final mCallbackFlags:I

.field final mCallingAttributionTag:Ljava/lang/String;

.field final mDeclaredMethodsFlags:I

.field private mMatchedNetIdWhenFrozen:I

.field final mMessenger:Landroid/os/Messenger;

.field private final mNetworkRequestForCallback:Landroid/net/NetworkRequest;

.field final mPendingIntent:Landroid/app/PendingIntent;

.field mPendingIntentSent:Z

.field final mPerUidCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

.field final mPid:I

.field final mPreferenceOrder:I

.field private mQueuedCallbacks:[I

.field final mRequests:Ljava/util/List;

.field private mReservedCapabilities:Landroid/net/NetworkCapabilities;

.field private mSatisfiedTime:J

.field private mSatisfier:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

.field final mUid:I

.field mUidTrackedForBlockedStatus:Z

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$7rnqEt1yP4Xkji-z5KWDNrK-hEk(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->lambda$sendQueuedCallbacks$0(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$adTzksAEkU3Eo7roczvuHV6soBY(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->lambda$binderDied$1()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveRequest(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Landroid/net/NetworkRequest;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mActiveRequest:Landroid/net/NetworkRequest;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBinder(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Landroid/os/IBinder;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSatisfier(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfier:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-object p0
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILandroid/net/NetworkRequest;Landroid/app/PendingIntent;Ljava/lang/String;)V
    .registers 18

    .line 8675
    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/4 v9, 0x0

    const v11, 0x7fffffff

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v10, p5

    invoke-direct/range {v0 .. v11}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/util/List;Landroid/net/NetworkRequest;Landroid/app/PendingIntent;Landroid/os/Messenger;Landroid/os/IBinder;IILjava/lang/String;I)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/util/List;I)V
    .registers 18

    const/4 v0, 0x0

    move-object/from16 v4, p3

    .line 8694
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/net/NetworkRequest;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move/from16 v12, p4

    invoke-direct/range {v1 .. v12}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/util/List;Landroid/net/NetworkRequest;Landroid/app/PendingIntent;Landroid/os/Messenger;Landroid/os/IBinder;IILjava/lang/String;I)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/util/List;Landroid/net/NetworkRequest;Landroid/app/PendingIntent;Landroid/os/Messenger;Landroid/os/IBinder;IILjava/lang/String;I)V
    .registers 14

    .line 8645
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8509
    new-array v0, v0, [I

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    const/4 v0, -0x1

    .line 8520
    iput v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    .line 8539
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfiedTime:J

    if-eqz p5, :cond_29

    if-nez p6, :cond_22

    if-nez p7, :cond_22

    if-nez p8, :cond_22

    if-nez p9, :cond_22

    goto :goto_29

    .line 8651
    :cond_22
    const-string p0, "NRI with PendingIntent cannot pass in callback parameters"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 8655
    :cond_29
    :goto_29
    invoke-static {p1, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mensureAllNetworkRequestsHaveSupportedType(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/List;)V

    .line 8656
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->initializeRequests(Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    .line 8657
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mNetworkRequestForCallback:Landroid/net/NetworkRequest;

    .line 8658
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPendingIntent:Landroid/app/PendingIntent;

    .line 8659
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMessenger:Landroid/os/Messenger;

    .line 8660
    iput-object p7, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mBinder:Landroid/os/IBinder;

    .line 8661
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p3

    iput p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPid:I

    .line 8662
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getCallingUid()I

    move-result p3

    iput p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUid:I

    .line 8663
    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mAsUid:I

    .line 8664
    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetRequestCounter(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPerUidCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    .line 8665
    iput p8, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mCallbackFlags:I

    .line 8666
    iput-object p10, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mCallingAttributionTag:Ljava/lang/String;

    .line 8667
    iput p11, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPreferenceOrder:I

    .line 8668
    iput p9, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mDeclaredMethodsFlags:I

    .line 8669
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->linkDeathRecipient()V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/util/List;Landroid/net/NetworkRequest;Landroid/os/Messenger;Landroid/os/IBinder;ILjava/lang/String;I)V
    .registers 22

    const/4 v5, 0x0

    const v11, 0x7fffffff

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v10, p8

    move/from16 v9, p9

    .line 8688
    invoke-direct/range {v0 .. v11}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService;ILjava/util/List;Landroid/net/NetworkRequest;Landroid/app/PendingIntent;Landroid/os/Messenger;Landroid/os/IBinder;IILjava/lang/String;I)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Ljava/util/List;)V
    .registers 6

    .line 8701
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8509
    new-array v0, v0, [I

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    const/4 v0, -0x1

    .line 8520
    iput v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    .line 8539
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getElapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfiedTime:J

    .line 8702
    invoke-static {p1, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mensureAllNetworkRequestsHaveSupportedType(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/List;)V

    .line 8703
    invoke-direct {p0, p3}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->initializeRequests(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    .line 8704
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->getNetworkRequestForCallback()Landroid/net/NetworkRequest;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mNetworkRequestForCallback:Landroid/net/NetworkRequest;

    .line 8705
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->getSatisfier()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p1

    if-eqz p1, :cond_49

    .line 8717
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_30
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkRequest;

    .line 8718
    iget-object v1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest;->canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_46

    :cond_45
    const/4 v0, 0x0

    .line 8723
    :goto_46
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->setSatisfier(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkRequest;)V

    .line 8725
    :cond_49
    iget-wide v0, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfiedTime:J

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfiedTime:J

    .line 8726
    iget p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    .line 8727
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    .line 8728
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMessenger:Landroid/os/Messenger;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMessenger:Landroid/os/Messenger;

    .line 8729
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mBinder:Landroid/os/IBinder;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mBinder:Landroid/os/IBinder;

    .line 8730
    iget p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPid:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPid:I

    .line 8731
    iget p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUid:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUid:I

    .line 8732
    iget p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mAsUid:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mAsUid:I

    .line 8733
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPendingIntent:Landroid/app/PendingIntent;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPendingIntent:Landroid/app/PendingIntent;

    .line 8734
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPerUidCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPerUidCounter:Landroid/net/connectivity/com/android/server/ConnectivityService$RequestInfoPerUidCounter;

    .line 8735
    iget p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mCallbackFlags:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mCallbackFlags:I

    .line 8736
    iget-object p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mCallingAttributionTag:Ljava/lang/String;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mCallingAttributionTag:Ljava/lang/String;

    .line 8737
    iget-boolean p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUidTrackedForBlockedStatus:Z

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUidTrackedForBlockedStatus:Z

    const p1, 0x7fffffff

    .line 8738
    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPreferenceOrder:I

    .line 8739
    iget p1, p2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mDeclaredMethodsFlags:I

    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mDeclaredMethodsFlags:I

    .line 8740
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->linkDeathRecipient()V

    return-void
.end method

.method private addAvailableSubCallbacks(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/CallbackQueue;)V
    .registers 5

    .line 8947
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/16 v0, 0x15

    .line 8948
    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    xor-int/lit8 v0, p0, 0x1

    .line 8949
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isLocalNetwork()Z

    move-result v1

    add-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v1

    .line 8953
    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->ensureHasCapacity(I)V

    .line 8954
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget p1, p1, Landroid/net/Network;->netId:I

    if-nez p0, :cond_1f

    const/16 p0, 0x9

    .line 8956
    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/CallbackQueue;->addCallback(II)V

    :cond_1f
    const/4 p0, 0x6

    .line 8958
    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/CallbackQueue;->addCallback(II)V

    const/4 p0, 0x7

    .line 8959
    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/CallbackQueue;->addCallback(II)V

    if-eqz v1, :cond_2e

    const/16 p0, 0xc

    .line 8961
    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/CallbackQueue;->addCallback(II)V

    :cond_2e
    const/16 p0, 0xb

    .line 8963
    invoke-virtual {p2, p1, p0}, Landroid/net/connectivity/com/android/server/CallbackQueue;->addCallback(II)V

    return-void
.end method

.method private initializeRequests(Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 8757
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 8758
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$binderDied$1()V
    .registers 4

    .line 8995
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkRequest;

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUid:I

    invoke-static {v0, v1, p0, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleReleaseNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest;IZ)V

    return-void
.end method

.method private synthetic lambda$sendQueuedCallbacks$0(II)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-ne p2, v1, :cond_1b

    .line 8906
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->isCallbackOverridden(I)Z

    move-result p2

    if-eqz p2, :cond_1a

    .line 8907
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    new-instance v2, Landroid/net/Network;

    invoke-direct {v2, p1}, Landroid/net/Network;-><init>(I)V

    invoke-static {p2, p0, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mmakeCommonBundleForCallback(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/Network;)Landroid/os/Bundle;

    move-result-object p1

    .line 8909
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p2, p0, v1, p1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcallCallbackForRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;ILandroid/os/Bundle;I)V

    :cond_1a
    return-void

    .line 8918
    :cond_1b
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetNetworkAgentInfoForNetId(Landroid/net/connectivity/com/android/server/ConnectivityService;I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v1

    if-nez v1, :cond_41

    .line 8920
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing NetworkAgentInfo for net "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " for callback "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_41
    const/4 p1, 0x2

    if-eq p2, p1, :cond_48

    const/16 p1, 0xb

    if-ne p2, p1, :cond_50

    .line 8927
    :cond_48
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mAsUid:I

    invoke-static {p1, v1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetBlockedState(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)I

    move-result v0

    .line 8929
    :cond_50
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1, p0, v1, p2, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mcallCallbackForRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 8995
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method getActiveRequest()Landroid/net/NetworkRequest;
    .registers 1

    .line 8555
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mActiveRequest:Landroid/net/NetworkRequest;

    return-object p0
.end method

.method getNetworkRequestForCallback()Landroid/net/NetworkRequest;
    .registers 1

    .line 8604
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mNetworkRequestForCallback:Landroid/net/NetworkRequest;

    return-object p0
.end method

.method public getPreferenceOrderForNetd()I
    .registers 2

    .line 8973
    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPreferenceOrder:I

    if-ltz p0, :cond_9

    const/16 v0, 0x3e7

    if-gt p0, v0, :cond_9

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public getReservationId()I
    .registers 3

    .line 8982
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->isMultilayerRequest()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 8983
    :cond_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkRequest;

    .line 8985
    iget-object p0, p0, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getReservationId()I

    move-result p0

    return p0
.end method

.method getReservedCapabilities()Landroid/net/NetworkCapabilities;
    .registers 1

    .line 8617
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mReservedCapabilities:Landroid/net/NetworkCapabilities;

    return-object p0
.end method

.method public getSatisfiedTime()J
    .registers 3

    .line 8546
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfiedTime:J

    return-wide v0
.end method

.method getSatisfier()Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
    .registers 1

    .line 8536
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfier:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-object p0
.end method

.method public getUids()Ljava/util/Set;
    .registers 2

    .line 8636
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkRequest;

    iget-object p0, p0, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getUidRanges()Ljava/util/Set;

    move-result-object p0

    if-nez p0, :cond_16

    .line 8637
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    :cond_16
    return-object p0
.end method

.method hasHigherOrderThan(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)Z
    .registers 2

    .line 8968
    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPreferenceOrder:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPreferenceOrder:I

    if-ge p0, p1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method isBeingSatisfied()Z
    .registers 2

    .line 8747
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfier:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    if-eqz v0, :cond_a

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mActiveRequest:Landroid/net/NetworkRequest;

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method isCallbackOverridden(I)Z
    .registers 4

    .line 8935
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmUseDeclaredMethodsForCallbacksEnabled(Landroid/net/connectivity/com/android/server/ConnectivityService;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mDeclaredMethodsFlags:I

    shl-int p1, v1, p1

    and-int/2addr p0, p1

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    return v1
.end method

.method isMultilayerRequest()Z
    .registers 2

    .line 8751
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_a

    return v0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method linkDeathRecipient()V
    .registers 3

    .line 8762
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_c

    const/4 v1, 0x0

    .line 8764
    :try_start_5
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_8} :catch_9

    return-void

    .line 8766
    :catch_9
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->binderDied()V

    :cond_c
    return-void
.end method

.method maybeQueueCallback(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)Z
    .registers 9

    .line 8804
    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_7

    return v2

    .line 8809
    :cond_7
    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget v0, v0, Landroid/net/Network;->netId:I

    .line 8810
    new-instance v1, Landroid/net/connectivity/com/android/server/CallbackQueue;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    invoke-direct {v1, v3}, Landroid/net/connectivity/com/android/server/CallbackQueue;-><init>([I)V

    const/4 v3, 0x1

    const/4 v4, 0x2

    packed-switch p2, :pswitch_data_72

    .line 8856
    :pswitch_17
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected callback type: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8857
    invoke-static {p2}, Landroid/net/ConnectivityManager;->getCallbackName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 8856
    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 8837
    :pswitch_31
    invoke-virtual {v1, v0, v4}, Landroid/net/connectivity/com/android/server/CallbackQueue;->hasCallback(II)Z

    move-result v2

    if-eqz v2, :cond_39

    :pswitch_37
    move v2, v3

    goto :goto_58

    :cond_39
    const/16 v2, 0x9

    if-ne p2, v2, :cond_3f

    const/16 v2, 0xa

    .line 8847
    :cond_3f
    invoke-virtual {v1, v0, v2}, Landroid/net/connectivity/com/android/server/CallbackQueue;->removeCallbacks(II)Z

    move-result v2

    goto :goto_58

    .line 8853
    :pswitch_44
    invoke-virtual {v1, v0, v4}, Landroid/net/connectivity/com/android/server/CallbackQueue;->hasCallback(II)Z

    move-result v2

    goto :goto_58

    .line 8824
    :pswitch_49
    invoke-virtual {v1, v0, v4}, Landroid/net/connectivity/com/android/server/CallbackQueue;->hasCallback(II)Z

    move-result v2

    .line 8825
    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/CallbackQueue;->removeCallbacksForNetId(I)Z

    goto :goto_58

    .line 8828
    :pswitch_51
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfier:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    if-eqz v5, :cond_58

    .line 8832
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->clear()V

    :cond_58
    :goto_58
    if-nez v2, :cond_6a

    if-ne p2, v4, :cond_64

    .line 8869
    iget v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    if-ne v0, v2, :cond_64

    .line 8872
    invoke-direct {p0, p1, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->addAvailableSubCallbacks(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/CallbackQueue;)V

    goto :goto_6a

    .line 8875
    :cond_64
    invoke-virtual {v1, v0, p2}, Landroid/net/connectivity/com/android/server/CallbackQueue;->removeCallbacks(II)Z

    .line 8880
    invoke-virtual {v1, v0, p2}, Landroid/net/connectivity/com/android/server/CallbackQueue;->addCallback(II)V

    .line 8886
    :cond_6a
    :goto_6a
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->getMinimizedBackingArray()[I

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    return v3

    nop

    :pswitch_data_72
    .packed-switch 0x1
        :pswitch_37
        :pswitch_51
        :pswitch_37
        :pswitch_49
        :pswitch_17
        :pswitch_44
        :pswitch_44
        :pswitch_17
        :pswitch_31
        :pswitch_31
        :pswitch_44
        :pswitch_44
    .end packed-switch
.end method

.method onFrozen()V
    .registers 3

    .line 8792
    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    return-void

    .line 8796
    :cond_6
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfier:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    if-eqz v0, :cond_11

    .line 8797
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget v0, v0, Landroid/net/Network;->netId:I

    iput v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    return-void

    :cond_11
    const/4 v0, 0x0

    .line 8799
    iput v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    return-void
.end method

.method sendQueuedCallbacks()V
    .registers 3

    const/4 v0, -0x1

    .line 8898
    iput v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mMatchedNetIdWhenFrozen:I

    .line 8899
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    array-length v1, v0

    if-nez v1, :cond_9

    return-void

    .line 8902
    :cond_9
    new-instance v1, Landroid/net/connectivity/com/android/server/CallbackQueue;

    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/server/CallbackQueue;-><init>([I)V

    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)V

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/CallbackQueue;->forEach(Landroid/net/connectivity/com/android/server/CallbackQueue$CallbackConsumer;)V

    const/4 v0, 0x0

    .line 8931
    new-array v0, v0, [I

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mQueuedCallbacks:[I

    return-void
.end method

.method setReservedCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 8623
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mReservedCapabilities:Landroid/net/NetworkCapabilities;

    if-eqz v0, :cond_9

    .line 8624
    const-string v0, "ReservedCapabilities can only be set once"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogwtf(Ljava/lang/String;)V

    .line 8626
    :cond_9
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mReservedCapabilities:Landroid/net/NetworkCapabilities;

    return-void
.end method

.method setSatisfier(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkRequest;)V
    .registers 3

    .line 8526
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfier:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 8527
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mActiveRequest:Landroid/net/NetworkRequest;

    .line 8528
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->getElapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mSatisfiedTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 9001
    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mAsUid:I

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUid:I

    const-string v2, ""

    if-ne v0, v1, :cond_a

    move-object v0, v2

    goto :goto_1a

    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " asUid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mAsUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9002
    :goto_1a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "uid/pid:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUid:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPid:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " activeRequest: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9003
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mActiveRequest:Landroid/net/NetworkRequest;

    if-nez v0, :cond_3e

    const/4 v0, 0x0

    goto :goto_44

    :cond_3e
    iget v0, v0, Landroid/net/NetworkRequest;->requestId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_44
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " callbackRequest: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mNetworkRequestForCallback:Landroid/net/NetworkRequest;

    iget v0, v0, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mRequests:Ljava/util/List;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 9007
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPendingIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_62

    goto :goto_72

    :cond_62
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " to trigger "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPendingIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_72
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " callback flags: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mCallbackFlags:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " order: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mPreferenceOrder:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " isUidTracked: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mUidTrackedForBlockedStatus:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " declaredMethods: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mDeclaredMethodsFlags:I

    .line 9011
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->declaredMethodsFlagsToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method unlinkDeathRecipient()V
    .registers 4

    .line 8772
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;->mBinder:Landroid/os/IBinder;

    if-eqz v0, :cond_1e

    const/4 v1, 0x0

    .line 8774
    :try_start_5
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_8
    .catch Ljava/util/NoSuchElementException; {:try_start_5 .. :try_end_8} :catch_9

    return-void

    .line 8777
    :catch_9
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unlinkToDeath for already unlinked NRI "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1e
    return-void
.end method
