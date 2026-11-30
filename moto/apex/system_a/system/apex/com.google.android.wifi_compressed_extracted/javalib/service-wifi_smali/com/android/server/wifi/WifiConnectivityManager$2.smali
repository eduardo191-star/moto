.class Lcom/android/server/wifi/WifiConnectivityManager$2;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 330
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$2;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 1

    .line 332
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$2;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mwatchdogHandler(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method
