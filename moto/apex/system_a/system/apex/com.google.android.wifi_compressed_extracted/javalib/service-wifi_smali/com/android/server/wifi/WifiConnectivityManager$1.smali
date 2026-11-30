.class Lcom/android/server/wifi/WifiConnectivityManager$1;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 306
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$1;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 2

    .line 308
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$1;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mstartConnectivityScan(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    return-void
.end method
