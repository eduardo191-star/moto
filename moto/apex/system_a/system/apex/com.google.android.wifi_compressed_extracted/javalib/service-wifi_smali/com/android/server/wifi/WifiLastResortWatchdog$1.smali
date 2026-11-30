.class Lcom/android/server/wifi/WifiLastResortWatchdog$1;
.super Landroid/os/Handler;
.source "WifiLastResortWatchdog.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiLastResortWatchdog;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiLastResortWatchdog;Landroid/os/Looper;)V
    .registers 3

    .line 156
    iput-object p1, p0, Lcom/android/server/wifi/WifiLastResortWatchdog$1;->this$0:Lcom/android/server/wifi/WifiLastResortWatchdog;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 2

    .line 158
    iget-object p0, p0, Lcom/android/server/wifi/WifiLastResortWatchdog$1;->this$0:Lcom/android/server/wifi/WifiLastResortWatchdog;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiLastResortWatchdog;->-$$Nest$mprocessMessage(Lcom/android/server/wifi/WifiLastResortWatchdog;Landroid/os/Message;)V

    return-void
.end method
