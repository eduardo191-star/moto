.class final Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MacAddressRandomizationPolicy.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final mPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;


# direct methods
.method public static synthetic $r8$lambda$g8sVga9Dl9pOSFTo3X4uP3G0hz0(Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->lambda$onReceive$0(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;)V
    .registers 3

    .line 217
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->this$0:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 213
    const-class p1, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->TAG:Ljava/lang/String;

    .line 218
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->mPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 228
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->onNetworkChanged(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method private onNetworkChanged(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 235
    const-string v0, "onReceive::onNetworkChanged"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->slogd(Ljava/lang/String;)V

    .line 237
    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    .line 239
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 241
    :try_start_11
    const-string v2, "networkInfo"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/NetworkInfo;

    if-eqz p2, :cond_63

    .line 242
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p2

    if-eqz p2, :cond_63

    .line 244
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p2

    .line 245
    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    .line 248
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getPrivilegedConfiguredNetworks()Ljava/util/List;

    move-result-object p1

    .line 250
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_30
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_63

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 251
    iget v3, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v4

    if-ne v3, v4, :cond_30

    .line 252
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getMacRandomizationSetting()I

    move-result p1

    if-eqz p1, :cond_5f

    .line 253
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->mPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    .line 254
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object p2

    .line 253
    invoke-virtual {p1, p2}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5f

    .line 255
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->mPolicy:Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    const/4 p1, 0x0

    invoke-static {p0, v2, p1}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->-$$Nest$mupdateMacAddressRandomizationSettingForCurrNetwork(Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;Landroid/net/wifi/WifiConfiguration;I)V
    :try_end_5c
    .catchall {:try_start_11 .. :try_end_5c} :catchall_5d

    goto :goto_5f

    :catchall_5d
    move-exception p0

    goto :goto_67

    .line 264
    :cond_5f
    :goto_5f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :cond_63
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_67
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 265
    throw p0
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 3

    .line 269
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 270
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-eqz p2, :cond_1b

    .line 224
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 226
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 227
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;Landroid/content/Context;Landroid/content/Intent;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 229
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1b
    return-void
.end method
