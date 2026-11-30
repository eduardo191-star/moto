.class Landroid/net/wifi/WifiManager$31;
.super Landroid/net/wifi/IPrivilegedConfiguredNetworksListener$Stub;
.source "WifiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/wifi/WifiManager;->queryPrivilegedConfiguredNetworks(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$executor:Ljava/util/concurrent/Executor;

.field final synthetic blacklist val$resultsCallback:Landroid/os/OutcomeReceiver;


# direct methods
.method constructor blacklist <init>(Landroid/net/wifi/WifiManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 4
    .param p1, "this$0"    # Landroid/net/wifi/WifiManager;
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

    .line 14006
    iput-object p2, p0, Landroid/net/wifi/WifiManager$31;->val$executor:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroid/net/wifi/WifiManager$31;->val$resultsCallback:Landroid/os/OutcomeReceiver;

    invoke-direct {p0}, Landroid/net/wifi/IPrivilegedConfiguredNetworksListener$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$onResult$0(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/os/OutcomeReceiver;Ljava/lang/String;)V
    .registers 4
    .param p0, "result"    # Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;
    .param p1, "resultsCallback"    # Landroid/os/OutcomeReceiver;
    .param p2, "errorMsg"    # Ljava/lang/String;

    .line 14013
    if-eqz p0, :cond_a

    .line 14014
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    goto :goto_12

    .line 14016
    :cond_a
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 14018
    :goto_12
    return-void
.end method


# virtual methods
.method public blacklist onResult(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Ljava/lang/String;)V
    .registers 6
    .param p2, "errorMsg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<",
            "Landroid/net/wifi/WifiConfiguration;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 14010
    .local p1, "result":Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;, "Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice<Landroid/net/wifi/WifiConfiguration;>;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 14011
    iget-object v0, p0, Landroid/net/wifi/WifiManager$31;->val$executor:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Landroid/net/wifi/WifiManager$31;->val$resultsCallback:Landroid/os/OutcomeReceiver;

    new-instance v2, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v1, p2}, Landroid/net/wifi/WifiManager$31$$ExternalSyntheticLambda0;-><init>(Lcom/android/wifi/x/com/android/modules/utils/ParceledListSlice;Landroid/os/OutcomeReceiver;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 14019
    return-void
.end method
