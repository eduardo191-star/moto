.class Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 319
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;Lcom/android/server/wifi/WifiNetworkFactory-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;-><init>(Lcom/android/server/wifi/WifiNetworkFactory;)V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 2

    .line 323
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mstartScan(Lcom/android/server/wifi/WifiNetworkFactory;)V

    .line 324
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$PeriodicScanAlarmListener;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$fputmPeriodicScanTimerSet(Lcom/android/server/wifi/WifiNetworkFactory;Z)V

    return-void
.end method
