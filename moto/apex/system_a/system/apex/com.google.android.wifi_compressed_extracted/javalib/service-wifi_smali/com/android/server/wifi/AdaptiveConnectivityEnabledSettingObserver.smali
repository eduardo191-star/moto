.class public Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;
.super Ljava/lang/Object;
.source "AdaptiveConnectivityEnabledSettingObserver.java"


# static fields
.field public static final ADAPTIVE_CONNECTIVITY_ENABLED:Ljava/lang/String; = "adaptive_connectivity_enabled"

.field public static final ADAPTIVE_CONNECTIVITY_WIFI_ENABLED:Ljava/lang/String; = "adaptive_connectivity_wifi_enabled"


# instance fields
.field private mAdaptiveConnectivityEnabled:Z

.field private final mContentObserver:Landroid/database/ContentObserver;

.field private final mContext:Landroid/content/Context;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mObservedSettingsKey:Ljava/lang/String;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method static bridge synthetic -$$Nest$mhandleChange(Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->handleChange()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/FrameworkFacade;Landroid/content/Context;)V
    .registers 6

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    .line 69
    iput-object p2, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 70
    iput-object p3, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 71
    iput-object p4, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContext:Landroid/content/Context;

    .line 72
    new-instance p2, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver$1;

    invoke-direct {p2, p0, p1}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver$1;-><init>(Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContentObserver:Landroid/database/ContentObserver;

    return-void
.end method

.method private getObservedSettingsKey()Ljava/lang/String;
    .registers 5

    .line 136
    iget-object v0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mObservedSettingsKey:Ljava/lang/String;

    const-string v1, "adaptive_connectivity_wifi_enabled"

    if-eqz v0, :cond_c

    .line 137
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 141
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContext:Landroid/content/Context;

    const/4 v3, -0x1

    .line 139
    invoke-virtual {v0, v2, v1, v3}, Lcom/android/server/wifi/FrameworkFacade;->getSecureIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v3, :cond_18

    goto :goto_1a

    .line 143
    :cond_18
    const-string v1, "adaptive_connectivity_enabled"

    :goto_1a
    iput-object v1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mObservedSettingsKey:Ljava/lang/String;

    .line 145
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mObservedSettingsKey:Ljava/lang/String;

    return-object p0
.end method

.method private handleChange()V
    .registers 3

    .line 123
    invoke-direct {p0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->readValueFromSettings()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Adaptive connectivity status changed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAdaptConnObserver"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    iget-object v0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean v1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMetrics;->setAdaptiveConnectivityState(Z)V

    .line 126
    iget-object v0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean p0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    .line 127
    invoke-static {p0}, Lcom/android/server/wifi/WifiMetrics;->convertAdaptiveConnectivityStateToUserActionEventType(Z)I

    move-result p0

    .line 126
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiMetrics;->logUserActionEvent(I)V

    return-void
.end method

.method private readValueFromSettings()Z
    .registers 4

    .line 132
    iget-object v0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContext:Landroid/content/Context;

    invoke-direct {p0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->getObservedSettingsKey()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Lcom/android/server/wifi/FrameworkFacade;->getSecureIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v2, :cond_10

    return v2

    :cond_10
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 118
    const-string p1, "Dump of AdaptiveConnectivityEnabledSettingObserver"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mAdaptiveConnectivityEnabled="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public get()Z
    .registers 1

    .line 113
    iget-boolean p0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    return p0
.end method

.method public initialize()V
    .registers 8

    .line 83
    invoke-direct {p0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->getObservedSettingsKey()Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 85
    const-string v2, "WifiAdaptConnObserver"

    if-nez v1, :cond_1e

    .line 86
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Adaptive connectivity user toggle does not exist in Settings for key "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 92
    :cond_1e
    iget-object v3, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v4, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContentObserver:Landroid/database/ContentObserver;

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v1, v6, v5}, Lcom/android/server/wifi/FrameworkFacade;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 93
    invoke-direct {p0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->readValueFromSettings()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Adaptive connectivity status initialized to: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object v1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean v3, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mAdaptiveConnectivityEnabled:Z

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiMetrics;->setAdaptiveConnectivityState(Z)V

    .line 96
    const-string v1, "adaptive_connectivity_wifi_enabled"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65

    .line 99
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_5c

    .line 101
    const-string p0, "Adaptive connectivity user toggle does not exist in Settings for key adaptive_connectivity_wifi_enabled"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 107
    :cond_5c
    iget-object v1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2, v0, v6, p0}, Lcom/android/server/wifi/FrameworkFacade;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_65
    return-void
.end method
