.class public Lcom/motorola/server/security/WiFiBlocklistController;
.super Landroid/os/Handler;
.source "WiFiBlocklistController.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WiFiBlocklistController"

.field private static final intent_NETWORK_PROTETION_SETTINGS:Landroid/content/Intent;


# instance fields
.field private mBlockedUids:Ljava/util/HashMap;

.field private mBlocklistToggleSettingOn:Z

.field private mBlocklistToggleVaultOn:Z

.field private final mConnectivityManager:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/content/Context;

.field private final mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private mIgnoreUnsecureWifiNotification:Z

.field private mMotoSecureProxy:Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

.field private mNetd:Landroid/net/INetd;

.field private final mNotificationIntentReceiver:Landroid/content/BroadcastReceiver;

.field private final mNotificationManager:Landroid/app/NotificationManager;

.field private mOemNetdService:Lcom/android/internal/net/IOemNetd;

.field private final mPolicyFile:Landroid/util/AtomicFile;

.field private final mUidRemovedReceiver:Landroid/content/BroadcastReceiver;

.field private mUnsecureNetworks:Ljava/util/HashMap;

.field private final mWifiManager:Landroid/net/wifi/WifiManager;

.field private final mWifiNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIgnoreUnsecureWifiNotification(Lcom/motorola/server/security/WiFiBlocklistController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mIgnoreUnsecureWifiNotification:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotificationManager(Lcom/motorola/server/security/WiFiBlocklistController;)Landroid/app/NotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mNotificationManager:Landroid/app/NotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUnsecureNetworks(Lcom/motorola/server/security/WiFiBlocklistController;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIgnoreUnsecureWifiNotification(Lcom/motorola/server/security/WiFiBlocklistController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mIgnoreUnsecureWifiNotification:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetMotoSecureProxyManager(Lcom/motorola/server/security/WiFiBlocklistController;)Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monBlocklistToggleSettingChange(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->onBlocklistToggleSettingChange()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monBlocklistToggleVaultChange(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->onBlocklistToggleVaultChange()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monWifiStateChange(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/WiFiBlocklistController;->onWifiStateChange(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDefaultNet(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/net/Network;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->updateDefaultNet(Landroid/net/Network;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetintent_NETWORK_PROTETION_SETTINGS()Landroid/content/Intent;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->intent_NETWORK_PROTETION_SETTINGS:Landroid/content/Intent;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 104
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.motorola.coresettingsext.action.NETWORK_PROTECTION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.motorola.coresettingsext"

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->intent_NETWORK_PROTETION_SETTINGS:Landroid/content/Intent;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/INetd;)V
    .registers 7

    .line 301
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p2, 0x1

    .line 110
    iput-boolean p2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mIgnoreUnsecureWifiNotification:Z

    .line 121
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    .line 262
    new-instance v0, Lcom/motorola/server/security/WiFiBlocklistController$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/WiFiBlocklistController$1;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;)V

    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 284
    new-instance v0, Lcom/motorola/server/security/WiFiBlocklistController$2;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/WiFiBlocklistController$2;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;)V

    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mWifiNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 387
    new-instance v0, Lcom/motorola/server/security/WiFiBlocklistController$5;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/WiFiBlocklistController$5;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;)V

    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUidRemovedReceiver:Landroid/content/BroadcastReceiver;

    .line 667
    new-instance v0, Lcom/motorola/server/security/WiFiBlocklistController$6;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/WiFiBlocklistController$6;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;)V

    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mNotificationIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 302
    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    .line 303
    iput-object p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mNetd:Landroid/net/INetd;

    .line 306
    :try_start_34
    invoke-interface {p3}, Landroid/net/INetd;->getOemNetd()Landroid/os/IBinder;

    move-result-object p3

    invoke-static {p3}, Lcom/android/internal/net/IOemNetd$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/net/IOemNetd;

    move-result-object p3

    iput-object p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mOemNetdService:Lcom/android/internal/net/IOemNetd;
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_3e} :catch_3f
    .catch Landroid/os/ServiceSpecificException; {:try_start_34 .. :try_end_3e} :catch_3f

    goto :goto_56

    :catch_3f
    move-exception p3

    .line 308
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to getOemNetd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    :goto_56
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->setMotoSecureProxyManager()V

    .line 313
    const-string p3, "connectivity"

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/ConnectivityManager;

    iput-object p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 314
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/WiFiBlocklistController;->isWifiProtectionAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 315
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/16 v1, 0xc

    .line 316
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 317
    invoke-virtual {v0, p2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    .line 319
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mWifiNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p3, v0, v1, p0}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 320
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p3, v0, p0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 323
    :cond_88
    iget-object p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUidRemovedReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.UID_REMOVED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p3, v0, v1, v2, p0}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 326
    const-string p3, "wifi"

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/wifi/WifiManager;

    iput-object p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 328
    new-instance p3, Landroid/content/IntentFilter;

    const-string v0, "com.motorola.enhancedConnectivity.unsecure_wifi.ACTION_NOTIFICATION_IGNORE"

    invoke-direct {p3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 329
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mNotificationIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p3, v2, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 332
    const-string p3, "notification"

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/NotificationManager;

    iput-object p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mNotificationManager:Landroid/app/NotificationManager;

    .line 334
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    const-string v0, "net_pro_wifi_blocklist"

    .line 335
    invoke-static {v0}, Lcom/motorola/android/provider/MotorolaSettings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Lcom/motorola/server/security/WiFiBlocklistController$3;

    invoke-direct {v1, p0, p0}, Lcom/motorola/server/security/WiFiBlocklistController$3;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/os/Handler;)V

    .line 334
    invoke-virtual {p3, v0, p2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 343
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p3, "sv_block_apps_on_unsecure_networks"

    .line 344
    invoke-static {p3}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    new-instance v0, Lcom/motorola/server/security/WiFiBlocklistController$4;

    invoke-direct {v0, p0, p0}, Lcom/motorola/server/security/WiFiBlocklistController$4;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;Landroid/os/Handler;)V

    .line 343
    invoke-virtual {p1, p3, p2, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 352
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getBlocklistToggleSetting()Z

    move-result p1

    iput-boolean p1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    .line 353
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getBlocklistToggleVault()Z

    move-result p1

    iput-boolean p1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    .line 354
    new-instance p1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object p2

    const-string p3, "system"

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 355
    new-instance p2, Landroid/util/AtomicFile;

    new-instance p3, Ljava/io/File;

    const-string v0, "enhancedCS.xml"

    invoke-direct {p3, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "enhancedCS"

    invoke-direct {p2, p3, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mPolicyFile:Landroid/util/AtomicFile;

    .line 356
    invoke-virtual {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->readPolicy()V

    .line 357
    sget-object p1, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "after readPolicy, mIgnoreUnsecureWifiNotification="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mIgnoreUnsecureWifiNotification:Z

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private getBlocklistToggleSetting()Z
    .registers 5

    .line 514
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "net_pro_wifi_blocklist"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/motorola/android/provider/MotorolaSettings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    .line 516
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getBlocklistToggleSetting:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_26

    const/4 v1, 0x1

    :cond_26
    return v1
.end method

.method private getBlocklistToggleVault()Z
    .registers 5

    .line 521
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "sv_block_apps_on_unsecure_networks"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    .line 523
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getBlocklistToggleVault:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_26

    const/4 v1, 0x1

    :cond_26
    return v1
.end method

.method private getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;
    .registers 1

    .line 366
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mMotoSecureProxy:Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    return-object p0
.end method

.method private getSecurityType(Landroid/net/NetworkCapabilities;)I
    .registers 2

    .line 632
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object p0

    .line 633
    instance-of p1, p0, Landroid/net/wifi/WifiInfo;

    if-eqz p1, :cond_b

    .line 634
    check-cast p0, Landroid/net/wifi/WifiInfo;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    if-eqz p0, :cond_13

    .line 640
    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getCurrentSecurityType()I

    move-result p0

    return p0

    :cond_13
    const/4 p0, -0x1

    return p0
.end method

.method private havingUidsBlockedOnUnsecureNet()Z
    .registers 5

    .line 572
    iget-boolean v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 573
    :cond_6
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    .line 575
    iget-object v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    monitor-enter v2

    .line 576
    :try_start_d
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p0

    .line 577
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_d .. :try_end_18} :catchall_47

    .line 578
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 579
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    .line 580
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_1c

    if-ne v3, v0, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_46
    return v1

    :catchall_47
    move-exception p0

    .line 577
    :try_start_48
    monitor-exit v2
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw p0
.end method

.method private isUidFromVaultProfile(I)Z
    .registers 2

    .line 589
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result p0

    return p0
.end method

.method private onBlocklistToggleSettingChange()V
    .registers 4

    .line 528
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBlocklistToggleSettingChange:local="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getBlocklistToggleSetting()Z

    move-result v0

    .line 530
    iget-boolean v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    if-eq v1, v0, :cond_8c

    .line 531
    iput-boolean v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    .line 534
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    monitor-enter v0

    .line 535
    :try_start_25
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v1

    .line 536
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_25 .. :try_end_30} :catchall_89

    .line 537
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_34
    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 538
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_34

    .line 539
    iget-boolean v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v2, v1}, Lcom/motorola/server/security/WiFiBlocklistController;->setUidBlockedOnUnsecureNet(ZI)V

    goto :goto_34

    .line 542
    :cond_5c
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    .line 543
    iget-boolean v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    if-nez v2, :cond_7d

    iget-boolean v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    if-eqz v2, :cond_7b

    goto :goto_7d

    :cond_7b
    const/4 v2, 0x0

    goto :goto_7e

    :cond_7d
    :goto_7d
    const/4 v2, 0x1

    :goto_7e
    invoke-direct {p0, v2, v1}, Lcom/motorola/server/security/WiFiBlocklistController;->tryUpdateBlocklistForUnsecureNet(ZLcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;)V

    .line 544
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->havingUidsBlockedOnUnsecureNet()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->mayUpdateNotification(Z)V

    goto :goto_66

    :catchall_89
    move-exception p0

    .line 536
    :try_start_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_89

    throw p0

    :cond_8c
    return-void
.end method

.method private onBlocklistToggleVaultChange()V
    .registers 5

    .line 550
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBlocklistToggleVaultChange:local="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getBlocklistToggleVault()Z

    move-result v0

    .line 552
    iget-boolean v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    if-eq v1, v0, :cond_8d

    .line 553
    iput-boolean v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    .line 556
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    monitor-enter v0

    .line 557
    :try_start_25
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v1

    .line 558
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_25 .. :try_end_30} :catchall_8a

    .line 559
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_34
    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_5d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 560
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_34

    .line 561
    iget-boolean v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v2, v1}, Lcom/motorola/server/security/WiFiBlocklistController;->setUidBlockedOnUnsecureNet(ZI)V

    goto :goto_34

    .line 564
    :cond_5d
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_67
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    .line 565
    iget-boolean v3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    if-nez v3, :cond_7e

    iget-boolean v3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    if-eqz v3, :cond_7c

    goto :goto_7e

    :cond_7c
    const/4 v3, 0x0

    goto :goto_7f

    :cond_7e
    :goto_7e
    move v3, v2

    :goto_7f
    invoke-direct {p0, v3, v1}, Lcom/motorola/server/security/WiFiBlocklistController;->tryUpdateBlocklistForUnsecureNet(ZLcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;)V

    .line 566
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->havingUidsBlockedOnUnsecureNet()Z

    move-result v3

    invoke-virtual {v1, v3}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->mayUpdateNotification(Z)V

    goto :goto_67

    :catchall_8a
    move-exception p0

    .line 558
    :try_start_8b
    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_8a

    throw p0

    :cond_8d
    return-void
.end method

.method private onWifiStateChange(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 7

    const/4 v0, 0x0

    if-eqz p2, :cond_6f

    .line 598
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    return-void

    .line 599
    :cond_c
    new-instance v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;-><init>(Lcom/motorola/server/security/WiFiBlocklistController;Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo-IA;)V

    .line 600
    iput-object p1, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->network:Landroid/net/Network;

    .line 601
    iget-object v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, p1}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v2

    if-nez v2, :cond_1d

    return-void

    .line 603
    :cond_1d
    invoke-virtual {v2}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ifName:Ljava/lang/String;

    .line 604
    invoke-direct {p0, p2}, Lcom/motorola/server/security/WiFiBlocklistController;->getSecurityType(Landroid/net/NetworkCapabilities;)I

    move-result v2

    iput v2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->securityType:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_34

    .line 606
    sget-object p0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string p1, "fail to get SecurityType"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 609
    :cond_34
    invoke-virtual {p2}, Landroid/net/NetworkCapabilities;->getSsid()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ssid:Ljava/lang/String;

    .line 610
    iget-object p2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {p2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    sget-object p1, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wifi connected, net info = "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    invoke-virtual {v1}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isUnSecureNetwork()Z

    move-result p1

    if-eqz p1, :cond_87

    .line 614
    iget-boolean p1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    if-nez p1, :cond_63

    iget-boolean p1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    if-eqz p1, :cond_64

    :cond_63
    const/4 v0, 0x1

    :cond_64
    invoke-direct {p0, v0, v1}, Lcom/motorola/server/security/WiFiBlocklistController;->tryUpdateBlocklistForUnsecureNet(ZLcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;)V

    .line 615
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->havingUidsBlockedOnUnsecureNet()Z

    move-result p0

    invoke-virtual {v1, p0}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->mayUpdateNotification(Z)V

    goto :goto_87

    .line 618
    :cond_6f
    iget-object p2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    if-nez p1, :cond_7a

    return-void

    .line 622
    :cond_7a
    sget-object p2, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string v1, "Wifi disconnected."

    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->tryUpdateBlocklistForUnsecureNet(ZLcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;)V

    .line 624
    invoke-virtual {p1}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->cancelNotification()V

    :cond_87
    :goto_87
    return-void
.end method

.method private setMotoSecureProxyManager()V
    .registers 3

    .line 361
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mContext:Landroid/content/Context;

    const-class v1, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    .line 362
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    iput-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mMotoSecureProxy:Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    return-void
.end method

.method private setUidBlockedOnUnsecureNet(ZI)V
    .registers 6

    .line 647
    :try_start_0
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUidBlockedOnUnsecureNet:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->setUidBlockedOnUnsecureNet(ZI)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_25} :catch_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_25} :catch_26

    goto :goto_2e

    :catch_26
    move-exception p0

    .line 650
    sget-object p1, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string p2, "setUidBlockedOnUnsecureNet, exception="

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2e
    return-void
.end method

.method private tryUpdateBlocklistForUnsecureNet(ZLcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;)V
    .registers 6

    .line 655
    invoke-virtual {p2}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isUnSecureNetwork()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 656
    :cond_7
    iget-boolean v0, p2, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->enabledBlocklist:Z

    if-ne v0, p1, :cond_c

    return-void

    .line 658
    :cond_c
    :try_start_c
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableBlocklistWithUnsecureNetIfName:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object p0

    iget-object v0, p2, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->ifName:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->enableBlocklistWithUnsecureNetIfName(ZLjava/lang/String;)V

    .line 660
    iput-boolean p1, p2, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->enabledBlocklist:Z
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_35} :catch_36
    .catch Landroid/os/ServiceSpecificException; {:try_start_c .. :try_end_35} :catch_36

    goto :goto_4d

    :catch_36
    move-exception p0

    .line 662
    sget-object p1, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "enableBlocklistWithUnsecureNetIfName, exception="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4d
    return-void
.end method

.method private updateDefaultNet(Landroid/net/Network;)V
    .registers 5

    .line 249
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateDefaultNet:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    .line 252
    iget-boolean v2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isDefaultNet:Z

    if-eqz v2, :cond_43

    iget-object v2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->network:Landroid/net/Network;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    const/4 v2, 0x0

    .line 253
    iput-boolean v2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isDefaultNet:Z

    .line 254
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->havingUidsBlockedOnUnsecureNet()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->mayUpdateNotification(Z)V

    goto :goto_20

    .line 255
    :cond_43
    iget-object v2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->network:Landroid/net/Network;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const/4 v2, 0x1

    .line 256
    iput-boolean v2, v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->isDefaultNet:Z

    .line 257
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->havingUidsBlockedOnUnsecureNet()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->mayUpdateNotification(Z)V

    goto :goto_20

    :cond_56
    return-void
.end method


# virtual methods
.method public closeController()V
    .registers 3

    .line 370
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mDefaultNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 371
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mWifiNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 372
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    .line 373
    invoke-virtual {v1}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->cancelNotification()V

    goto :goto_18

    .line 375
    :cond_28
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public getUidsBlockedOnUnsecureNetworks()[I
    .registers 5

    .line 502
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    monitor-enter v0

    .line 503
    :try_start_3
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    .line 504
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_2c

    .line 505
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 507
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    add-int/lit8 v3, v1, 0x1

    .line 508
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v1

    move v1, v3

    goto :goto_15

    :cond_2b
    return-object v0

    :catchall_2c
    move-exception p0

    .line 504
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw p0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 380
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6

    goto :goto_12

    .line 382
    :cond_6
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    if-eqz p1, :cond_e

    move p1, v1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    invoke-virtual {p0, v0, p1, v1}, Lcom/motorola/server/security/WiFiBlocklistController;->updateUidBlockedOnUnsecureNet(IZZ)Z

    :goto_12
    return-void
.end method

.method public isWifiProtectionAvailable(Landroid/content/Context;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 685
    :cond_4
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;->getBooleanResource(I)Z

    move-result p0

    return p0
.end method

.method readPolicy()V
    .registers 8

    .line 428
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string v1, "readPolicy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    monitor-enter v0

    .line 430
    :try_start_a
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_76

    const/4 v1, 0x0

    .line 433
    :try_start_10
    iget-object v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mPolicyFile:Landroid/util/AtomicFile;

    invoke-virtual {v2}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v1

    .line 434
    invoke-static {v1}, Landroid/util/Xml;->resolvePullParser(Ljava/io/InputStream;)Lcom/android/modules/utils/TypedXmlPullParser;

    move-result-object v2

    .line 436
    :cond_1a
    :goto_1a
    invoke-interface {v2}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_72

    .line 437
    invoke-interface {v2}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    if-ne v3, v6, :cond_1a

    .line 439
    const-string v3, "uid-policy"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_61

    .line 440
    const-string v3, "uid"

    invoke-static {v2, v3}, Lcom/android/internal/util/XmlUtils;->readIntAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v3

    .line 441
    invoke-static {v3}, Landroid/os/UserHandle;->isApp(I)Z

    move-result v5

    if-eqz v5, :cond_45

    const/4 v5, 0x0

    .line 442
    invoke-virtual {p0, v3, v4, v5}, Lcom/motorola/server/security/WiFiBlocklistController;->updateUidBlockedOnUnsecureNet(IZZ)Z

    goto :goto_1a

    :catchall_41
    move-exception p0

    goto :goto_80

    :catch_43
    move-exception p0

    goto :goto_78

    .line 444
    :cond_45
    sget-object v4, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "unable to apply blocklist to UID "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "; ignoring"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a

    .line 447
    :cond_61
    const-string v3, "ux-policy"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 448
    const-string v3, "ignore"

    invoke-static {v2, v3}, Lcom/android/internal/util/XmlUtils;->readBooleanAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mIgnoreUnsecureWifiNotification:Z
    :try_end_71
    .catch Ljava/io/FileNotFoundException; {:try_start_10 .. :try_end_71} :catch_72
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_71} :catch_43
    .catchall {:try_start_10 .. :try_end_71} :catchall_41

    goto :goto_1a

    .line 460
    :catch_72
    :cond_72
    :goto_72
    :try_start_72
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_76

    goto :goto_84

    :catchall_76
    move-exception p0

    goto :goto_86

    .line 458
    :goto_78
    :try_start_78
    sget-object v2, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string v3, "problem reading enhancedCS file"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7f
    .catchall {:try_start_78 .. :try_end_7f} :catchall_41

    goto :goto_72

    .line 460
    :goto_80
    :try_start_80
    invoke-static {v1}, Llibcore/io/IoUtils;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 461
    throw p0

    .line 462
    :goto_84
    monitor-exit v0

    return-void

    :goto_86
    monitor-exit v0
    :try_end_87
    .catchall {:try_start_80 .. :try_end_87} :catchall_76

    throw p0
.end method

.method public setBlockedStateForUid(IZ)V
    .registers 4

    .line 691
    invoke-static {p1}, Landroid/os/UserHandle;->isApp(I)Z

    move-result v0

    if-nez v0, :cond_22

    .line 692
    sget-object p0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "unable to apply blocklist to UID "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "; ignoring"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_22
    const/4 v0, 0x1

    .line 695
    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public updateUidBlockedOnUnsecureNet(IZZ)Z
    .registers 11

    .line 467
    invoke-direct {p0, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->isUidFromVaultProfile(I)Z

    move-result v0

    .line 468
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    monitor-enter v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_20

    .line 471
    :try_start_b
    iget-object v4, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 472
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 471
    invoke-virtual {v4, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1c

    goto :goto_2c

    :cond_1c
    move v2, v3

    goto :goto_2c

    :catchall_1e
    move-exception p0

    goto :goto_76

    .line 474
    :cond_20
    iget-object v4, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1c

    :goto_2c
    if-eqz v2, :cond_33

    if-eqz p3, :cond_33

    .line 476
    invoke-virtual {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->writePolicy()V

    .line 477
    :cond_33
    monitor-exit v1
    :try_end_34
    .catchall {:try_start_b .. :try_end_34} :catchall_1e

    if-eqz v2, :cond_75

    if-eqz p2, :cond_54

    if-eqz v0, :cond_46

    .line 482
    iget-boolean p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleVaultOn:Z

    if-nez p3, :cond_46

    .line 483
    sget-object p0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string p1, "vault toggle is off"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    :cond_46
    if-nez v0, :cond_54

    .line 486
    iget-boolean p3, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlocklistToggleSettingOn:Z

    if-nez p3, :cond_54

    .line 487
    sget-object p0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string p1, "settings toggle is off"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 491
    :cond_54
    invoke-direct {p0, p2, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->setUidBlockedOnUnsecureNet(ZI)V

    .line 492
    iget-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mUnsecureNetworks:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_61
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_75

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    .line 493
    invoke-direct {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->havingUidsBlockedOnUnsecureNet()Z

    move-result p3

    invoke-virtual {p2, p3}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->mayUpdateNotification(Z)V

    goto :goto_61

    :cond_75
    return v2

    .line 477
    :goto_76
    :try_start_76
    monitor-exit v1
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_1e

    throw p0
.end method

.method writePolicy()V
    .registers 7

    .line 398
    sget-object v0, Lcom/motorola/server/security/WiFiBlocklistController;->TAG:Ljava/lang/String;

    const-string v1, "writePolicy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    monitor-enter v0

    .line 401
    :try_start_a
    iget-object v1, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mBlockedUids:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 402
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_69

    const/4 v0, 0x0

    .line 405
    :try_start_12
    iget-object v2, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mPolicyFile:Landroid/util/AtomicFile;

    invoke-virtual {v2}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v2
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_18} :catch_61

    .line 406
    :try_start_18
    invoke-static {v2}, Landroid/util/Xml;->resolveSerializer(Ljava/io/OutputStream;)Lcom/android/modules/utils/TypedXmlSerializer;

    move-result-object v3

    .line 407
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v0, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 408
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 409
    const-string v5, "uid-policy"

    invoke-interface {v3, v0, v5}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 410
    const-string v5, "uid"

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v3, v5, v4}, Lcom/android/internal/util/XmlUtils;->writeIntAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;I)V

    .line 411
    const-string v4, "uid-policy"

    invoke-interface {v3, v0, v4}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_25

    :catch_45
    move-object v0, v2

    goto :goto_61

    .line 414
    :cond_47
    const-string v1, "ux-policy"

    invoke-interface {v3, v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 415
    const-string v1, "ignore"

    iget-boolean v4, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mIgnoreUnsecureWifiNotification:Z

    invoke-static {v3, v1, v4}, Lcom/android/internal/util/XmlUtils;->writeBooleanAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Z)V

    .line 416
    const-string v1, "ux-policy"

    invoke-interface {v3, v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 418
    invoke-interface {v3}, Lcom/android/modules/utils/TypedXmlSerializer;->endDocument()V

    .line 419
    iget-object v0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mPolicyFile:Landroid/util/AtomicFile;

    invoke-virtual {v0, v2}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_60} :catch_45

    goto :goto_68

    :catch_61
    :goto_61
    if-eqz v0, :cond_68

    .line 422
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController;->mPolicyFile:Landroid/util/AtomicFile;

    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    :cond_68
    :goto_68
    return-void

    :catchall_69
    move-exception p0

    .line 402
    :try_start_6a
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_69

    throw p0
.end method
