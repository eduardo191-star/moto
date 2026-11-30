.class Lcom/android/server/wifi/WifiConfigManager$1;
.super Ljava/lang/Object;
.source "WifiConfigManager.java"

# interfaces
.implements Landroid/app/AlarmManager$OnAlarmListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConfigManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConfigManager;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/android/server/wifi/WifiConfigManager$1;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAlarm()V
    .registers 2

    .line 146
    iget-object v0, p0, Lcom/android/server/wifi/WifiConfigManager$1;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$fgetmBufferedWritePending(Lcom/android/server/wifi/WifiConfigManager;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 147
    iget-object p0, p0, Lcom/android/server/wifi/WifiConfigManager$1;->this$0:Lcom/android/server/wifi/WifiConfigManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiConfigManager;->-$$Nest$mwriteBufferedData(Lcom/android/server/wifi/WifiConfigManager;)Z

    :cond_d
    return-void
.end method
