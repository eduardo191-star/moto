.class Lcom/android/server/wifi/WifiServiceImpl$4;
.super Landroid/content/BroadcastReceiver;
.source "WifiServiceImpl.java"


# instance fields
.field private mLastSubId:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 924
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$4;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 p1, -0x1

    .line 925
    iput p1, p0, Lcom/android/server/wifi/WifiServiceImpl$4;->mLastSubId:I

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 928
    const-string p1, "subscription"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 930
    iget p2, p0, Lcom/android/server/wifi/WifiServiceImpl$4;->mLastSubId:I

    if-eq p1, p2, :cond_23

    .line 931
    const-string p2, "WifiService"

    const-string v0, "resetting networks as default data SIM is changed"

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    iget-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$4;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x2

    invoke-static {p2, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mresetCarrierNetworks(Lcom/android/server/wifi/WifiServiceImpl;I)V

    .line 933
    iput p1, p0, Lcom/android/server/wifi/WifiServiceImpl$4;->mLastSubId:I

    .line 934
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$4;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiDataStall(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiDataStall;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDataStall;->resetPhoneStateListener()V

    :cond_23
    return-void
.end method
