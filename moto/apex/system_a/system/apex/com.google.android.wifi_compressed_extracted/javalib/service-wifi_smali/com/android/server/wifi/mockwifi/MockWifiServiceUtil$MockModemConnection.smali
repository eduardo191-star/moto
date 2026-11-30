.class Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;
.super Ljava/lang/Object;
.source "MockWifiServiceUtil.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private mService:I

.field final synthetic this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;I)V
    .registers 3

    .line 81
    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p2, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->mService:I

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 7

    .line 87
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Wifi mock Service "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    iget v1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->mService:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getModuleName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  - onServiceConnected"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MockWifiModemUtil"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->mService:I

    if-nez p1, :cond_43

    .line 89
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {p1, p2}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockNl80211Binder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Landroid/os/IBinder;)V

    .line 90
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    new-instance v0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    invoke-static {p1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fgetmMockNl80211Binder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Landroid/os/IBinder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {v2}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fgetmContext(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {v3}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;-><init>(Landroid/os/IBinder;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;)V

    invoke-static {p1, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockWifiNl80211Manager(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)V

    .line 93
    :cond_43
    iget p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->mService:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_61

    .line 94
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {p1, p2}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockSupplicantBinder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Landroid/os/IBinder;)V

    .line 95
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    new-instance p2, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    invoke-static {p1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fgetmMockSupplicantBinder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Landroid/os/IBinder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {p0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Lcom/android/server/wifi/WifiMonitor;

    move-result-object p0

    invoke-direct {p2, v0, p0}, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;-><init>(Landroid/os/IBinder;Lcom/android/server/wifi/WifiMonitor;)V

    invoke-static {p1, p2}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockSupplicantManager(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Lcom/android/server/wifi/mockwifi/MockSupplicantManager;)V

    :cond_61
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4

    .line 103
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Wifi mock Service "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    iget v1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->mService:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getModuleName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  - onServiceDisconnected"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MockWifiModemUtil"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->mService:I

    const/4 v0, 0x0

    if-nez p1, :cond_2f

    .line 106
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {p1, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockNl80211Binder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Landroid/os/IBinder;)V

    .line 107
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {p1, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockWifiNl80211Manager(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)V

    .line 109
    :cond_2f
    iget p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->mService:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_3e

    .line 110
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {p1, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockSupplicantBinder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Landroid/os/IBinder;)V

    .line 111
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;->this$0:Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;

    invoke-static {p0, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->-$$Nest$fputmMockSupplicantManager(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Lcom/android/server/wifi/mockwifi/MockSupplicantManager;)V

    :cond_3e
    return-void
.end method
