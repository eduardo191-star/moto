.class public Lcom/android/server/wifi/hotspot2/SystemInfo;
.super Ljava/lang/Object;
.source "SystemInfo.java"


# static fields
.field private static sSystemInfo:Lcom/android/server/wifi/hotspot2/SystemInfo;


# instance fields
.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;)V
    .registers 4

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/SystemInfo;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 46
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/SystemInfo;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;)Lcom/android/server/wifi/hotspot2/SystemInfo;
    .registers 3

    .line 50
    sget-object v0, Lcom/android/server/wifi/hotspot2/SystemInfo;->sSystemInfo:Lcom/android/server/wifi/hotspot2/SystemInfo;

    if-nez v0, :cond_b

    .line 51
    new-instance v0, Lcom/android/server/wifi/hotspot2/SystemInfo;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hotspot2/SystemInfo;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiNative;)V

    sput-object v0, Lcom/android/server/wifi/hotspot2/SystemInfo;->sSystemInfo:Lcom/android/server/wifi/hotspot2/SystemInfo;

    .line 53
    :cond_b
    sget-object p0, Lcom/android/server/wifi/hotspot2/SystemInfo;->sSystemInfo:Lcom/android/server/wifi/hotspot2/SystemInfo;

    return-object p0
.end method


# virtual methods
.method public getDeviceId()Ljava/lang/String;
    .registers 3

    .line 101
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/SystemInfo;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 102
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    .line 101
    invoke-virtual {p0, v0}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p0

    .line 104
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getImei()Ljava/lang/String;

    move-result-object v0

    .line 105
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_15

    return-object v0

    .line 110
    :cond_15
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getMeid()Ljava/lang/String;

    move-result-object p0

    .line 111
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    return-object p0

    .line 114
    :cond_20
    const-string p0, "Unknown"

    return-object p0
.end method

.method public getDeviceManufacturer()Ljava/lang/String;
    .registers 1

    .line 71
    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    return-object p0
.end method

.method public getDeviceModel()Ljava/lang/String;
    .registers 1

    .line 80
    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object p0
.end method

.method public getLanguage()Ljava/lang/String;
    .registers 1

    .line 62
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMacAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 91
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/SystemInfo;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSoftwareVersion()Ljava/lang/String;
    .registers 2

    .line 123
    sget-object p0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    sget-object v0, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Android %s %s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
