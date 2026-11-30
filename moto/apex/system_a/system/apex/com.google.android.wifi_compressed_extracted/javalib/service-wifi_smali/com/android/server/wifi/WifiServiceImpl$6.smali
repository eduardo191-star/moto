.class Lcom/android/server/wifi/WifiServiceImpl$6;
.super Landroid/content/BroadcastReceiver;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 957
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$6;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 960
    const-string p1, "WifiService"

    const-string p2, "locale changed"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 961
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$6;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mresetNotificationManager(Lcom/android/server/wifi/WifiServiceImpl;)V

    .line 962
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$6;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmResourceCache(Lcom/android/server/wifi/WifiServiceImpl;)Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/util/WifiResourceCache;->handleLocaleChange()V

    return-void
.end method
