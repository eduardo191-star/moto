.class Lcom/android/server/wifi/WifiServiceImpl$10;
.super Landroid/content/BroadcastReceiver;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 1177
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$10;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1180
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$10;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiServiceImpl;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 1181
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onReceive: MODE_CHANGED_ACTION: intent="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiService"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$10;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mupdateLocationMode(Lcom/android/server/wifi/WifiServiceImpl;)V

    return-void
.end method
