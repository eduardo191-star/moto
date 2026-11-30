.class public Lcom/android/ecm/EnhancedConfirmationCallTrackerService;
.super Landroid/telecom/InCallService;
.source "EnhancedConfirmationCallTrackerService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# instance fields
.field private final mBackgroundExecutor:Ljava/util/concurrent/ExecutorService;

.field private mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;


# direct methods
.method public static synthetic $r8$lambda$0hOjT1BX25G6oo6jKXfklfiZdHo(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;Landroid/telecom/Call;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->lambda$onCallAdded$0(Landroid/telecom/Call;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bXI5kbQzpNazfnb4CWfowlgRo5M(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->lambda$onUnbind$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$rQEKZ810gU5ZOgu9rA_96qFo9Ss(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;Landroid/telecom/Call;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->lambda$onCallRemoved$1(Landroid/telecom/Call;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 44
    invoke-direct {p0}, Landroid/telecom/InCallService;-><init>()V

    .line 47
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mBackgroundExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private synthetic lambda$onCallAdded$0(Landroid/telecom/Call;)V
    .registers 2

    .line 64
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    invoke-interface {p0, p1}, Lcom/android/ecm/EnhancedConfirmationManagerLocal;->addOngoingCall(Landroid/telecom/Call;)V

    return-void
.end method

.method private synthetic lambda$onCallRemoved$1(Landroid/telecom/Call;)V
    .registers 2

    .line 74
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    invoke-virtual {p1}, Landroid/telecom/Call;->getDetails()Landroid/telecom/Call$Details;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telecom/Call$Details;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/ecm/EnhancedConfirmationManagerLocal;->removeOngoingCall(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onUnbind$2()V
    .registers 1

    .line 83
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    invoke-interface {p0}, Lcom/android/ecm/EnhancedConfirmationManagerLocal;->clearOngoingCalls()V

    return-void
.end method


# virtual methods
.method public onCallAdded(Landroid/telecom/Call;)V
    .registers 4

    .line 60
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    if-eqz v0, :cond_11

    if-nez p1, :cond_7

    goto :goto_11

    .line 64
    :cond_7
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mBackgroundExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;Landroid/telecom/Call;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_11
    :goto_11
    return-void
.end method

.method public onCallRemoved(Landroid/telecom/Call;)V
    .registers 4

    .line 69
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    if-eqz v0, :cond_11

    if-nez p1, :cond_7

    goto :goto_11

    .line 73
    :cond_7
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mBackgroundExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;Landroid/telecom/Call;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_11
    :goto_11
    return-void
.end method

.method public onCreate()V
    .registers 2

    .line 51
    invoke-super {p0}, Landroid/telecom/InCallService;->onCreate()V

    .line 52
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallPackageInstallBlockingEnabled()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 53
    const-class v0, Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    .line 54
    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    iput-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    :cond_13
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .registers 4

    .line 81
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mEnhancedConfirmationManagerLocal:Lcom/android/ecm/EnhancedConfirmationManagerLocal;

    if-eqz v0, :cond_e

    .line 82
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationCallTrackerService;->mBackgroundExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/ecm/EnhancedConfirmationCallTrackerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/ecm/EnhancedConfirmationCallTrackerService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 85
    :cond_e
    invoke-super {p0, p1}, Landroid/telecom/InCallService;->onUnbind(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method
