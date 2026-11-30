.class public Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;
.super Ljava/lang/Object;
.source "MacAddressRandomizationPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MacAddressRandomizationPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static bridge synthetic -$$Nest$mupdateMacAddressRandomizationSettingForCurrNetwork(Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;Landroid/net/wifi/WifiConfiguration;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->updateMacAddressRandomizationSettingForCurrNetwork(Landroid/net/wifi/WifiConfiguration;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->mContext:Landroid/content/Context;

    .line 51
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 53
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->registerNetworkChangedReceiver()V

    return-void
.end method

.method public static fromSet(Ljava/util/Set;)Ljava/lang/String;
    .registers 2

    .line 135
    const-string v0, ","

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 197
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private getSSIDSetFromBundleArray([Landroid/os/Bundle;)Ljava/util/Set;
    .registers 6

    .line 101
    new-instance p0, Ljava/util/TreeSet;

    invoke-direct {p0}, Ljava/util/TreeSet;-><init>()V

    .line 102
    array-length v0, p1

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_17

    aget-object v2, p1, v1

    .line 103
    const-string v3, "ssid"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_17
    return-object p0
.end method

.method private registerNetworkChangedReceiver()V
    .registers 4

    .line 201
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 202
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 203
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;

    invoke-direct {v1, p0, p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy$NetworkChangedReceiver;-><init>(Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;)V

    .line 204
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->mContext:Landroid/content/Context;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 208
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 209
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method public static toSet(Ljava/lang/String;)Ljava/util/Set;
    .registers 6

    .line 115
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 116
    const-string v1, "[\\[\\]]"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 118
    array-length v1, p0

    const/4 v2, 0x0

    :goto_15
    if-ge v2, v1, :cond_25

    aget-object v3, p0, v2

    .line 119
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_22

    .line 120
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_25
    return-object v0
.end method

.method private updateMacAddressRandomizationSetting(I)V
    .registers 4

    .line 146
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 147
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getMacAddressRandomizationState()Ljava/util/Set;

    move-result-object v1

    .line 148
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getPrivilegedConfiguredNetworks()Ljava/util/List;

    move-result-object v0

    .line 149
    invoke-direct {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->updateMacAddressRandomizationSetting(Ljava/util/List;Ljava/util/Set;I)V

    return-void
.end method

.method private updateMacAddressRandomizationSetting(Ljava/util/List;Ljava/util/Set;I)V
    .registers 6

    .line 159
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    .line 160
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 161
    invoke-direct {p0, v0, p3}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->updateMacAddressRandomizationSettingForCurrNetwork(Landroid/net/wifi/WifiConfiguration;I)V

    goto :goto_4

    :cond_1e
    return-void
.end method

.method private updateMacAddressRandomizationSettingForCurrNetwork(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 6

    .line 173
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateMacAddressRandomizationSettingForCurrNetwork called with action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    if-ne p2, v1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 174
    :goto_1b
    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiConfiguration;->setMacRandomizationSetting(I)V

    .line 175
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->mContext:Landroid/content/Context;

    const-string p2, "wifi"

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 176
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->updateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    .line 177
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->status:I

    if-nez p2, :cond_4d

    .line 178
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getPrintableSsid()Ljava/lang/String;

    move-result-object p1

    .line 179
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "network currently connected is "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 181
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->reconnect()Z

    :cond_4d
    return-void
.end method


# virtual methods
.method public disableMacAddressRandomization([Landroid/os/Bundle;)V
    .registers 8

    .line 68
    const-string v0, "disableMacAddressRandomization called"

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 69
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 72
    :try_start_9
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->mContext:Landroid/content/Context;

    const-string v3, "wifi"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    .line 73
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getPrivilegedConfiguredNetworks()Ljava/util/List;

    move-result-object v2

    .line 75
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getMacAddressRandomizationState()Ljava/util/Set;

    move-result-object v3

    .line 76
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->getSSIDSetFromBundleArray([Landroid/os/Bundle;)Ljava/util/Set;

    move-result-object p1

    .line 78
    invoke-static {v3, p1}, Lcom/motorola/server/enterprise/utils/SetUtils;->difference(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    .line 79
    invoke-static {p1, v3}, Lcom/motorola/server/enterprise/utils/SetUtils;->difference(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    const/4 v5, 0x1

    .line 81
    invoke-direct {p0, v2, v4, v5}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->updateMacAddressRandomizationSetting(Ljava/util/List;Ljava/util/Set;I)V

    const/4 v4, 0x0

    .line 82
    invoke-direct {p0, v2, v3, v4}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->updateMacAddressRandomizationSetting(Ljava/util/List;Ljava/util/Set;I)V

    .line 84
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setMacAddressRandomizationState(Ljava/util/Set;)V
    :try_end_3a
    .catchall {:try_start_9 .. :try_end_3a} :catchall_3e

    .line 86
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_3e
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 87
    throw p0
.end method

.method public isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z
    .registers 2

    .line 97
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getMacAddressRandomizationState()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 4

    .line 186
    const-string v0, "reset called"

    invoke-static {v0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 187
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x1

    .line 189
    :try_start_a
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->updateMacAddressRandomizationSetting(I)V

    .line 190
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    new-instance v2, Ljava/util/TreeSet;

    invoke-direct {v2}, Ljava/util/TreeSet;-><init>()V

    invoke-virtual {p0, v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setMacAddressRandomizationState(Ljava/util/Set;)V
    :try_end_19
    .catchall {:try_start_a .. :try_end_19} :catchall_1d

    .line 192
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1d
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 193
    throw p0
.end method
