.class public Lcom/android/server/wifi/mockwifi/MockSupplicantManager;
.super Ljava/lang/Object;
.source "MockSupplicantManager.java"


# instance fields
.field private mConfiguredMethodSet:Ljava/util/Set;

.field private mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

.field private mMockISupplicantStaIfaces:Ljava/util/Map;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 6

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mConfiguredMethodSet:Ljava/util/Set;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mMockISupplicantStaIfaces:Ljava/util/Map;

    .line 42
    iput-object p2, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 43
    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    .line 44
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiMonitor;->getMonitoredIfaceNames()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mock setupInterfaceForSupplicant for iface: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MockSupplicantManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    :try_start_40
    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mMockISupplicantStaIfaces:Ljava/util/Map;

    iget-object v2, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v2, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->addStaInterface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    move-result-object v2

    invoke-interface {v0, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_4b} :catch_4c

    goto :goto_21

    :catch_4c
    move-exception p2

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed to create ISupplicantStaIface due to exception - "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_21

    :cond_5f
    return-void
.end method


# virtual methods
.method public addMockedMethod(Ljava/lang/String;)V
    .registers 2

    .line 75
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mConfiguredMethodSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getMockSupplicantStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;
    .registers 2

    .line 58
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mMockISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIface;

    return-object p0
.end method

.method public isMethodConfigured(Ljava/lang/String;)Z
    .registers 2

    .line 84
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mConfiguredMethodSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public resetMockedMethods()V
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->mConfiguredMethodSet:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method
