.class Lcom/android/server/wifi/WifiConnectivityManager$3;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 337
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$3;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 3

    .line 339
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$3;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmCachedWifiCandidates(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    move-result-object v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$3;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmCachedWifiCandidates(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->frequencies:Ljava/util/Set;

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$3;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmCachedWifiCandidates(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->frequencies:Ljava/util/Set;

    .line 341
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_21

    goto :goto_32

    .line 344
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$3;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmCachedWifiCandidates(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/wifi/WifiConnectivityManager$CachedWifiCandidates;->frequencies:Ljava/util/Set;

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mstartPartialScan(Lcom/android/server/wifi/WifiConnectivityManager;Ljava/util/Set;)V

    .line 345
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$3;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fputmHighMvmtDelayedPartialScanTimerSet(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    :cond_32
    :goto_32
    return-void
.end method
