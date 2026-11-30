.class public Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;
.super Ljava/lang/Object;
.source "MockWifiServiceUtil.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mMockNl80211Binder:Landroid/os/IBinder;

.field private mMockNl80211ServiceConnection:Landroid/content/ServiceConnection;

.field private mMockSupplicantBinder:Landroid/os/IBinder;

.field private mMockSupplicantManager:Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

.field private mMockSupplicantServiceConnection:Landroid/content/ServiceConnection;

.field private mMockWifiNl80211Manager:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

.field private mPackageName:Ljava/lang/String;

.field private mServiceName:Ljava/lang/String;

.field private mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMockNl80211Binder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Landroid/os/IBinder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockNl80211Binder:Landroid/os/IBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMockSupplicantBinder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Landroid/os/IBinder;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;)Lcom/android/server/wifi/WifiMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmMockNl80211Binder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockNl80211Binder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMockSupplicantBinder(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMockSupplicantManager(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Lcom/android/server/wifi/mockwifi/MockSupplicantManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantManager:Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMockWifiNl80211Manager(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockWifiNl80211Manager:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 6

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    sget-object v0, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mContext:Landroid/content/Context;

    .line 72
    iput-object p3, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 73
    const-string p1, "/"

    const/4 p3, 0x2

    invoke-virtual {p2, p1, p3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 74
    aget-object p2, p1, v1

    iput-object p2, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mPackageName:Ljava/lang/String;

    const/4 p2, 0x1

    .line 75
    aget-object p1, p1, p2

    iput-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mServiceName:Ljava/lang/String;

    return-void
.end method

.method private bindModuleToMockModemService(Ljava/lang/String;Landroid/content/ServiceConnection;)Z
    .registers 7

    .line 120
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 121
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mPackageName:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mServiceName:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 122
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    invoke-virtual {p0, v0, p2, p1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public bindAllMockModemService()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_a

    .line 151
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->bindToMockModemService(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_a
    return-void
.end method

.method public bindToMockModemService(I)V
    .registers 7

    const/4 v0, 0x0

    .line 158
    const-string v1, " bind fail"

    const-string v2, "MockWifiModemUtil"

    if-nez p1, :cond_2f

    .line 159
    new-instance v3, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;-><init>(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;I)V

    iput-object v3, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockNl80211ServiceConnection:Landroid/content/ServiceConnection;

    .line 161
    const-string v4, "android.wifi.mockwifimodem.nl80211"

    .line 162
    invoke-direct {p0, v4, v3}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->bindModuleToMockModemService(Ljava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 164
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getModuleName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iput-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockNl80211ServiceConnection:Landroid/content/ServiceConnection;

    :cond_2f
    const/4 v3, 0x1

    if-ne p1, v3, :cond_59

    .line 169
    new-instance v4, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;

    invoke-direct {v4, p0, v3}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil$MockModemConnection;-><init>(Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;I)V

    iput-object v4, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantServiceConnection:Landroid/content/ServiceConnection;

    .line 170
    const-string v3, "android.wifi.mockwifimodem.supplicant"

    .line 171
    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->bindModuleToMockModemService(Ljava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result v3

    if-nez v3, :cond_59

    .line 173
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getModuleName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iput-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantServiceConnection:Landroid/content/ServiceConnection;

    :cond_59
    return-void
.end method

.method public getMockSupplicantManager()Lcom/android/server/wifi/mockwifi/MockSupplicantManager;
    .registers 1

    .line 243
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantManager:Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    return-object p0
.end method

.method public getMockWifiNl80211Manager()Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;
    .registers 1

    .line 247
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockWifiNl80211Manager:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    return-object p0
.end method

.method public getModuleName(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_b

    const/4 p0, 0x1

    if-eq p1, p0, :cond_8

    .line 204
    const-string p0, "none"

    return-object p0

    .line 202
    :cond_8
    const-string p0, "supplicant"

    return-object p0

    .line 200
    :cond_b
    const-string p0, "nl80211"

    return-object p0
.end method

.method public getServiceBinder(I)Landroid/os/IBinder;
    .registers 3

    if-eqz p1, :cond_a

    const/4 v0, 0x1

    if-eq p1, v0, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 142
    :cond_7
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantBinder:Landroid/os/IBinder;

    return-object p0

    .line 140
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockNl80211Binder:Landroid/os/IBinder;

    return-object p0
.end method

.method public getServiceName()Ljava/lang/String;
    .registers 1

    .line 180
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mServiceName:Ljava/lang/String;

    return-object p0
.end method

.method public getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;
    .registers 1

    .line 251
    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockWifiNl80211Manager:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 252
    :cond_6
    invoke-virtual {p0}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;

    move-result-object p0

    return-object p0
.end method

.method public isMethodConfigured(ILjava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_17

    if-eq p1, v1, :cond_7

    return v0

    .line 264
    :cond_7
    iget-object p1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantManager:Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    if-eqz p1, :cond_16

    .line 265
    invoke-virtual {p0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getMockSupplicantManager()Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->isMethodConfigured(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    return v1

    :cond_16
    return v0

    .line 261
    :cond_17
    invoke-virtual {p0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getWifiNl80211Manager()Landroid/net/wifi/nl80211/WifiNl80211Manager;

    move-result-object p1

    if-eqz p1, :cond_28

    .line 262
    invoke-virtual {p0}, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->getMockWifiNl80211Manager()Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->isMethodConfigured(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    return v1

    :cond_28
    return v0
.end method

.method public setMockedMethods(Ljava/lang/String;)Z
    .registers 9

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setMockedMethods - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MockWifiModemUtil"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    if-nez p1, :cond_17

    return v0

    .line 218
    :cond_17
    iget-object v1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockWifiNl80211Manager:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    if-eqz v1, :cond_1e

    .line 219
    invoke-virtual {v1}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->resetMockedMethods()V

    .line 221
    :cond_1e
    iget-object v1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantManager:Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    if-eqz v1, :cond_25

    .line 222
    invoke-virtual {v1}, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->resetMockedMethods()V

    .line 224
    :cond_25
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 225
    array-length v1, p1

    move v2, v0

    :goto_2d
    const/4 v3, 0x1

    if-ge v2, v1, :cond_62

    aget-object v4, p1, v2

    .line 226
    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 227
    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_3d

    return v0

    .line 230
    :cond_3d
    aget-object v5, v4, v0

    .line 231
    aget-object v3, v4, v3

    .line 232
    const-string v4, "WifiNL80211ManagerImp"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    iget-object v4, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockWifiNl80211Manager:Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;

    if-eqz v4, :cond_50

    .line 233
    invoke-virtual {v4, v3}, Lcom/android/server/wifi/mockwifi/MockWifiNl80211Manager;->addMockedMethod(Ljava/lang/String;)V

    .line 235
    :cond_50
    const-string v4, "ISupplicantImp"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    iget-object v4, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantManager:Lcom/android/server/wifi/mockwifi/MockSupplicantManager;

    if-eqz v4, :cond_5f

    .line 236
    invoke-virtual {v4, v3}, Lcom/android/server/wifi/mockwifi/MockSupplicantManager;->addMockedMethod(Ljava/lang/String;)V

    :cond_5f
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    :cond_62
    return v3
.end method

.method public unbindMockModemService()V
    .registers 3

    .line 132
    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockNl80211ServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 133
    iget-object v0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/wifi/mockwifi/MockWifiServiceUtil;->mMockSupplicantServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    return-void
.end method
