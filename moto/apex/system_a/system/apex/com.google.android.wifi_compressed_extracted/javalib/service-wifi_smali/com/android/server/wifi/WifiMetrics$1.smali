.class Lcom/android/server/wifi/WifiMetrics$1;
.super Landroid/os/Handler;
.source "WifiMetrics.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiMetrics;Landroid/os/Looper;)V
    .registers 3

    .line 1793
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$1;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 1795
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$1;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMetrics;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1796
    :try_start_7
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$1;->this$0:Lcom/android/server/wifi/WifiMetrics;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiMetrics;->-$$Nest$mprocessMessage(Lcom/android/server/wifi/WifiMetrics;Landroid/os/Message;)V

    .line 1797
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw p0
.end method
