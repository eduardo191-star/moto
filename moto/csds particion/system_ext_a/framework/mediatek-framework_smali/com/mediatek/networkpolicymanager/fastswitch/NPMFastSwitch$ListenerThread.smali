.class final Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;
.super Ljava/lang/Thread;
.source "NPMFastSwitch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ListenerThread"
.end annotation


# instance fields
.field private blacklist mLooper:Landroid/os/Looper;

.field final synthetic blacklist this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 325
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 327
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->mLooper:Landroid/os/Looper;

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;-><init>(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;)V

    return-void
.end method


# virtual methods
.method public blacklist resetLooper()V
    .registers 2

    .line 346
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->mLooper:Landroid/os/Looper;

    .line 347
    return-void
.end method

.method public whitelist test-api run()V
    .registers 6

    .line 331
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 332
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->mLooper:Landroid/os/Looper;

    .line 333
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$fgetmListenerThreadLock(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 334
    :try_start_10
    iget-object v1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    new-instance v2, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;

    iget-object v3, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    iget-object v4, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->mLooper:Landroid/os/Looper;

    invoke-direct {v2, v3, v4}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;-><init>(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Landroid/os/Looper;)V

    invoke-static {v1, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$fputmListenerHandler(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;)V

    .line 335
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_10 .. :try_end_1f} :catchall_23

    .line 336
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 337
    return-void

    .line 335
    :catchall_23
    move-exception v1

    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v1
.end method

.method public blacklist shutDown()V
    .registers 2

    .line 340
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->mLooper:Landroid/os/Looper;

    if-eqz v0, :cond_9

    .line 341
    iget-object v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThread;->mLooper:Landroid/os/Looper;

    invoke-virtual {v0}, Landroid/os/Looper;->quitSafely()V

    .line 343
    :cond_9
    return-void
.end method
