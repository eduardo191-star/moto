.class Lcom/android/server/wifi/WifiConnectivityManager$RestartSingleScanListener;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field private final mIsFullBandScan:Z

.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Z)V
    .registers 3

    .line 317
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$RestartSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 318
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$RestartSingleScanListener;->mIsFullBandScan:Z

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 4

    .line 323
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$RestartSingleScanListener;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$RestartSingleScanListener;->mIsFullBandScan:Z

    sget-object v1, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mstartSingleScan(Lcom/android/server/wifi/WifiConnectivityManager;ZLandroid/os/WorkSource;I)V

    return-void
.end method
