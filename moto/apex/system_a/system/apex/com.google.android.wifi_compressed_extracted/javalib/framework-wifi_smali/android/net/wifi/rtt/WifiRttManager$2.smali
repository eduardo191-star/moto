.class Landroid/net/wifi/rtt/WifiRttManager$2;
.super Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback$Stub;
.source "WifiRttManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/wifi/rtt/WifiRttManager;->registerProximityDetectionMacAddressCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$callback:Ljava/util/function/Consumer;

.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Landroid/net/wifi/rtt/WifiRttManager;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 4
    .param p1, "this$0"    # Landroid/net/wifi/rtt/WifiRttManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 510
    iput-object p2, p0, Landroid/net/wifi/rtt/WifiRttManager$2;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/net/wifi/rtt/WifiRttManager$2;->val$callback:Ljava/util/function/Consumer;

    invoke-direct {p0}, Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onResult$0(Ljava/util/function/Consumer;Landroid/net/MacAddress;)V
    .registers 2
    .param p0, "callback"    # Ljava/util/function/Consumer;
    .param p1, "newMacAddress"    # Landroid/net/MacAddress;

    .line 516
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public blacklist onResult(Landroid/net/MacAddress;)V
    .registers 5
    .param p1, "newMacAddress"    # Landroid/net/MacAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 515
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 516
    iget-object v0, p0, Landroid/net/wifi/rtt/WifiRttManager$2;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/net/wifi/rtt/WifiRttManager$2;->val$callback:Ljava/util/function/Consumer;

    new-instance v2, Landroid/net/wifi/rtt/WifiRttManager$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Landroid/net/wifi/rtt/WifiRttManager$2$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;Landroid/net/MacAddress;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 517
    return-void
.end method
