.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;
.super Ljava/lang/Object;
.source "WiFiCallingControlImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/interfaces/WifiCallingControl;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "WiFiCallingControlImpl"

.field private static final SLOT_IDS:[I


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 24
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->SLOT_IDS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->mContext:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private getDefaultWifiCallingStatePerSlot(ZI)Z
    .registers 9

    .line 77
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->mContext:Landroid/content/Context;

    const-string v1, "telephony_subscription_service"

    .line 78
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 80
    invoke-virtual {v0, p2}, Landroid/telephony/SubscriptionManager;->getSubscriptionIds(I)[I

    move-result-object p2

    if-eqz p2, :cond_3c

    .line 82
    array-length v1, p2

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_3c

    aget v3, p2, v2

    .line 84
    invoke-virtual {v0, v3}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v4

    .line 85
    invoke-static {v4}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->isSubIdActive(Landroid/telephony/SubscriptionInfo;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 86
    iget-object v4, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->mContext:Landroid/content/Context;

    const-class v5, Landroid/telephony/CarrierConfigManager;

    .line 87
    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/CarrierConfigManager;

    if-eqz v4, :cond_39

    .line 90
    invoke-virtual {v4, v3}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    if-eqz p0, :cond_3c

    .line 93
    const-string p2, "carrier_default_wfc_ims_enabled_bool"

    invoke-virtual {p0, p2, p1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    goto :goto_3c

    :cond_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_3c
    :goto_3c
    return p1
.end method

.method private static isSubIdActive(Landroid/telephony/SubscriptionInfo;)Z
    .registers 1

    .line 0
    if-eqz p0, :cond_4

    const/4 p0, 0x1

    goto :goto_5

    :cond_4
    const/4 p0, 0x0

    :goto_5
    return p0
.end method

.method private setWifiCallingStatePerSlot(ZI)V
    .registers 7

    .line 49
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setWifiCallingControl for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->mContext:Landroid/content/Context;

    invoke-static {p0, p2}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object p0

    if-eqz p0, :cond_24

    .line 56
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsManager;->setWfcSetting(Z)V

    return-void

    .line 53
    :cond_24
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ":error during attempt to get ImsManager instance for WiFi calling API"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public resetWifiCallingState(Z)V
    .registers 9

    .line 61
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 63
    :try_start_4
    sget-object v2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->SLOT_IDS:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v3, :cond_1a

    aget v5, v2, v4

    .line 64
    invoke-direct {p0, p1, v5}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->getDefaultWifiCallingStatePerSlot(ZI)Z

    move-result v6

    .line 65
    invoke-direct {p0, v6, v5}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->setWifiCallingStatePerSlot(ZI)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_13} :catch_18
    .catchall {:try_start_4 .. :try_end_13} :catchall_16

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :catchall_16
    move-exception p0

    goto :goto_37

    :catch_18
    move-exception p0

    goto :goto_1e

    .line 71
    :cond_1a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 68
    :goto_1e
    :try_start_1e
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":error during attempt to access WiFi calling API"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_37
    .catchall {:try_start_1e .. :try_end_37} :catchall_16

    .line 71
    :goto_37
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 72
    throw p0
.end method

.method public setWifiCallingState(Z)V
    .registers 8

    .line 35
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 37
    :try_start_4
    sget-object v2, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->SLOT_IDS:[I

    array-length v3, v2

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v3, :cond_16

    aget v5, v2, v4

    .line 38
    invoke-direct {p0, p1, v5}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->setWifiCallingStatePerSlot(ZI)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_f} :catch_14
    .catchall {:try_start_4 .. :try_end_f} :catchall_12

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :catchall_12
    move-exception p0

    goto :goto_33

    :catch_14
    move-exception p0

    goto :goto_1a

    .line 44
    :cond_16
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 41
    :goto_1a
    :try_start_1a
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/gateway/WiFiCallingControlImpl;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":error during attempt to access WiFi calling API"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_33
    .catchall {:try_start_1a .. :try_end_33} :catchall_12

    .line 44
    :goto_33
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 45
    throw p0
.end method
