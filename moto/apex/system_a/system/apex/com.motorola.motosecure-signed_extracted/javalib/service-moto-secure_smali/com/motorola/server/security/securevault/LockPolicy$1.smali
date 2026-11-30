.class Lcom/motorola/server/security/securevault/LockPolicy$1;
.super Landroid/view/IDisplayWindowListener$Stub;
.source "LockPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/LockPolicy;


# direct methods
.method public static synthetic $r8$lambda$eoLEO9KrdjtAwoknUcdhgpVYTtw(Lcom/motorola/server/security/securevault/LockPolicy$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy$1;->lambda$onDisplayRemoved$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$wFB69XL2pVE16crL5QRac2jqVy4(Lcom/motorola/server/security/securevault/LockPolicy$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy$1;->lambda$onDisplayAdded$0()V

    return-void
.end method

.method constructor <init>(Lcom/motorola/server/security/securevault/LockPolicy;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/motorola/server/security/securevault/LockPolicy$1;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-direct {p0}, Landroid/view/IDisplayWindowListener$Stub;-><init>()V

    return-void
.end method

.method private synthetic lambda$onDisplayAdded$0()V
    .registers 1

    .line 52
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy$1;->onChange()V

    return-void
.end method

.method private synthetic lambda$onDisplayRemoved$1()V
    .registers 1

    .line 63
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/LockPolicy$1;->onChange()V

    return-void
.end method

.method private declared-synchronized onChange()V
    .registers 3

    monitor-enter p0

    .line 81
    :try_start_1
    iget-object v0, p0, Lcom/motorola/server/security/securevault/LockPolicy$1;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/LockPolicy;->isReadyForEnabled()Z

    move-result v0

    .line 82
    iget-object v1, p0, Lcom/motorola/server/security/securevault/LockPolicy$1;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {v1}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fgetmReadyForState(Lcom/motorola/server/security/securevault/LockPolicy;)Z

    move-result v1

    if-eq v1, v0, :cond_17

    .line 83
    iget-object v1, p0, Lcom/motorola/server/security/securevault/LockPolicy$1;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {v1, v0}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$monReadyForUpdated(Lcom/motorola/server/security/securevault/LockPolicy;Z)V

    goto :goto_17

    :catchall_15
    move-exception v0

    goto :goto_1e

    .line 85
    :cond_17
    :goto_17
    iget-object v1, p0, Lcom/motorola/server/security/securevault/LockPolicy$1;->this$0:Lcom/motorola/server/security/securevault/LockPolicy;

    invoke-static {v1, v0}, Lcom/motorola/server/security/securevault/LockPolicy;->-$$Nest$fputmReadyForState(Lcom/motorola/server/security/securevault/LockPolicy;Z)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_15

    .line 86
    monitor-exit p0

    return-void

    :goto_1e
    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .registers 3

    .line 51
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$1$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/LockPolicy$1;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 53
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onDisplayConfigurationChanged(ILandroid/content/res/Configuration;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onDisplayRemoved(I)V
    .registers 3

    .line 62
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/security/securevault/LockPolicy$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/LockPolicy$1$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/LockPolicy$1;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 64
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onFixedRotationFinished(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onFixedRotationStarted(II)V
    .registers 3

    .line 0
    return-void
.end method

.method public onKeepClearAreasChanged(ILjava/util/List;Ljava/util/List;)V
    .registers 4

    .line 0
    return-void
.end method
