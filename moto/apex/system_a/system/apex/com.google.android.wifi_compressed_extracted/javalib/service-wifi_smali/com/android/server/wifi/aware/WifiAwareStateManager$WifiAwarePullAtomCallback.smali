.class Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;
.super Ljava/lang/Object;
.source "WifiAwareStateManager.java"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 2

    .line 5020
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/WifiAwareStateManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void
.end method


# virtual methods
.method public onPullAtom(ILjava/util/List;)I
    .registers 13

    .line 5024
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    iget-boolean v2, v0, Lcom/android/server/wifi/aware/Capabilities;->isInstantCommunicationModeSupported:Z

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    iget-boolean v3, v0, Lcom/android/server/wifi/aware/Capabilities;->isNanPairingSupported:Z

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    iget-boolean v4, v0, Lcom/android/server/wifi/aware/Capabilities;->isSuspensionSupported:Z

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    iget v5, v0, Lcom/android/server/wifi/aware/Capabilities;->supportedDataPathCipherSuites:I

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    iget v6, v0, Lcom/android/server/wifi/aware/Capabilities;->maxNdiInterfaces:I

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    iget v7, v0, Lcom/android/server/wifi/aware/Capabilities;->maxNdpSessions:I

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    iget v8, v0, Lcom/android/server/wifi/aware/Capabilities;->maxPublishes:I

    .line 5032
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwarePullAtomCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/Capabilities;

    move-result-object p0

    iget-boolean p0, p0, Lcom/android/server/wifi/aware/Capabilities;->isPeriodicRangingSupported:Z

    if-eqz p0, :cond_46

    const/4 p0, 0x1

    :goto_43
    move v9, p0

    move v1, p1

    goto :goto_48

    :cond_46
    const/4 p0, 0x2

    goto :goto_43

    .line 5024
    :goto_48
    invoke-static/range {v1 .. v9}, Lcom/android/server/wifi/proto/WifiStatsLog;->buildStatsEvent(IZZZIIIII)Landroid/util/StatsEvent;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    return p0
.end method
