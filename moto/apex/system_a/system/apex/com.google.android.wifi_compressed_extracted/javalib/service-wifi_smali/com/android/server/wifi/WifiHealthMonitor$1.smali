.class Lcom/android/server/wifi/WifiHealthMonitor$1;
.super Ljava/lang/Object;
.source "WifiHealthMonitor.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiHealthMonitor;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 2

    .line 183
    iput-object p1, p0, Lcom/android/server/wifi/WifiHealthMonitor$1;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 1

    .line 185
    iget-object p0, p0, Lcom/android/server/wifi/WifiHealthMonitor$1;->this$0:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-static {p0}, Lcom/android/server/wifi/WifiHealthMonitor;->-$$Nest$mdailyDetectionHandler(Lcom/android/server/wifi/WifiHealthMonitor;)V

    return-void
.end method
