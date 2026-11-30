.class public Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;
.super Ljava/lang/Object;
.source "MockWifiNl80211Manager.java"


# instance fields
.field private mConfiguredMethodSet:Ljava/util/Set;

.field private mContext:Landroid/content/Context;

.field private mMockWifiNl80211Manager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method static bridge synthetic -$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)Lcom/android/server/wifi/WifiMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/IBinder;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 7

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mConfiguredMethodSet:Ljava/util/Set;

    .line 44
    iput-object p2, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mContext:Landroid/content/Context;

    .line 45
    iput-object p3, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 46
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p2

    if-eqz p2, :cond_59

    .line 47
    new-instance p2, Landroid/net/wifi/nl80211/WifiNl80211Manager;

    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mContext:Landroid/content/Context;

    invoke-direct {p2, v0, p1}, Landroid/net/wifi/nl80211/WifiNl80211Manager;-><init>(Landroid/content/Context;Landroid/os/IBinder;)V

    iput-object p2, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mMockWifiNl80211Manager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    .line 48
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiMonitor;->getMonitoredIfaceNames()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_59

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 49
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Mock setupInterfaceForClientMode for iface: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "MockWifiNl80211Manager"

    invoke-static {v0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    iget-object p3, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mMockWifiNl80211Manager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    new-instance v0, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$$ExternalSyntheticLambda0;-><init>()V

    new-instance v1, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;

    invoke-direct {v1, p0, p2}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$NormalScanEventCallback;-><init>(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;Ljava/lang/String;)V

    new-instance v2, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$PnoScanEventCallback;

    invoke-direct {v2, p0, p2}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager$PnoScanEventCallback;-><init>(Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;Ljava/lang/String;)V

    invoke-virtual {p3, p2, v0, v1, v2}, Landroid/net/wifi/nl80211/WifiNl80211Manager;->setupInterfaceForClientMode(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/wifi/nl80211/WifiNl80211Manager$ScanEventCallback;Landroid/net/wifi/nl80211/WifiNl80211Manager$ScanEventCallback;)Z

    goto :goto_25

    :cond_59
    return-void
.end method


# virtual methods
.method public addMockedMethod(Ljava/lang/String;)V
    .registers 2

    .line 74
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mConfiguredMethodSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mMockWifiNl80211Manager:Landroid/net/wifi/nl80211/WifiNl80211Manager;

    return-object p0
.end method

.method public isMethodConfigured(Ljava/lang/String;)Z
    .registers 2

    .line 83
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mConfiguredMethodSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public resetMockedMethods()V
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->mConfiguredMethodSet:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method
