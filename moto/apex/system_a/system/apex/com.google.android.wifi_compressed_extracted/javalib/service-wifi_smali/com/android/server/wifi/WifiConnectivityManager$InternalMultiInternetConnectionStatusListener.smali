.class Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 1514
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method


# virtual methods
.method public onStartScan(Landroid/os/WorkSource;)V
    .registers 2

    .line 1531
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->forceConnectivityScan(Landroid/os/WorkSource;)V

    return-void
.end method

.method public onStatusChange(ILandroid/os/WorkSource;)V
    .registers 6

    .line 1519
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMultiInternetConnectionState: state="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", requestorWs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mlocalLog(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/lang/String;)V

    .line 1522
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmMultiInternetConnectionState(Lcom/android/server/wifi/WifiConnectivityManager;)I

    move-result v0

    if-eq v0, p1, :cond_32

    .line 1523
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmMultiInternetConnectionState(Lcom/android/server/wifi/WifiConnectivityManager;I)V

    .line 1524
    iget-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p1, p2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmMultiInternetConnectionRequestorWs(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/os/WorkSource;)V

    .line 1525
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$InternalMultiInternetConnectionStatusListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mcheckAllStatesAndEnableAutoJoin(Lcom/android/server/wifi/WifiConnectivityManager;)V

    :cond_32
    return-void
.end method
