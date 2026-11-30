.class public Lcom/android/server/wifi/WifiDeviceStateChangeManager;
.super Ljava/lang/Object;
.source "WifiDeviceStateChangeManager.java"


# instance fields
.field private mAdvancedProtectionManager:Landroid/security/advancedprotection/AdvancedProtectionManager;

.field private final mChangeCallbackList:Ljava/util/Set;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

.field private mIsWifiServiceStarted:Z

.field private mLastActiveScreenStateQuery:Ljava/lang/String;

.field private mLastScreenOn:Z

.field private final mPowerManager:Landroid/os/PowerManager;

.field public mQueryScreenStateIfNeededRunnable:Ljava/lang/Runnable;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$ZSaOJXBiTO6K-0XM89jrP6U5f2k(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->lambda$handleBootCompleted$0(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLastScreenOn(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mLastScreenOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerManager(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)Landroid/os/PowerManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mPowerManager:Landroid/os/PowerManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmLastActiveScreenStateQuery(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mLastActiveScreenStateQuery:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->handleScreenStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeScheduleDelayedScreenStateQuery(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->maybeScheduleDelayedScreenStateQuery(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/WifiInjector;)V
    .registers 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mChangeCallbackList:Ljava/util/Set;

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mIsWifiServiceStarted:Z

    .line 58
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mLastActiveScreenStateQuery:Ljava/lang/String;

    .line 89
    new-instance v0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$1;-><init>(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mQueryScreenStateIfNeededRunnable:Ljava/lang/Runnable;

    .line 82
    iput-object p2, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 83
    iput-object p1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mContext:Landroid/content/Context;

    .line 84
    iput-object p3, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 85
    const-class p2, Landroid/os/PowerManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mPowerManager:Landroid/os/PowerManager;

    .line 86
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mClock:Lcom/android/server/wifi/Clock;

    return-void
.end method

.method private handleAdvancedProtectionModeStateChanged(Z)V
    .registers 3

    .line 224
    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mChangeCallbackList:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;

    .line 225
    invoke-interface {v0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;->onAdvancedProtectionModeStateChanged(Z)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private handleScreenStateChanged(Z)V
    .registers 4

    .line 216
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mLastScreenOn:Z

    .line 217
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mChangeCallbackList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;

    .line 218
    invoke-interface {v1, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;->onScreenStateChanged(Z)V

    goto :goto_8

    .line 220
    :cond_18
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->maybeScheduleDelayedScreenStateQuery(Z)V

    return-void
.end method

.method private synthetic lambda$handleBootCompleted$0(Z)V
    .registers 2

    .line 141
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->handleAdvancedProtectionModeStateChanged(Z)V

    return-void
.end method

.method private maybeScheduleDelayedScreenStateQuery(Z)V
    .registers 10

    .line 207
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mQueryScreenStateIfNeededRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_16

    .line 209
    iget-object v2, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v3, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mQueryScreenStateIfNeededRunnable:Ljava/lang/Runnable;

    const-wide/32 v4, 0x36ee80

    const-string v6, "WifiDeviceStateChangeManager#queryScreenStateIfNeeded"

    move-object v7, v3

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiThreadRunner;->postDelayed(Ljava/lang/Runnable;JLjava/lang/String;Ljava/lang/Object;)Z

    :cond_16
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 199
    const-string p1, "Dump of WifiDeviceStateChangeManager"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 200
    const-string p1, "WifiDeviceStateChangeManager - Log Begin ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 201
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mLastActiveScreenStateQuery: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mLastActiveScreenStateQuery:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 202
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mLastScreenOn: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mLastScreenOn:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 203
    const-string p0, "WifiDeviceStateChangeManager - Log End ----"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public handleBootCompleted()V
    .registers 4

    .line 109
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->getFeatureFlags()Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mFeatureFlags:Lcom/android/wifi/x/com/android/wifi/flags/FeatureFlags;

    .line 110
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 111
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 112
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 114
    new-instance v1, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;-><init>(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V

    .line 131
    iget-object v2, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 133
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->handleScreenStateChanged(Z)V

    .line 134
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->isAapmApiFlagEnabled()Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 135
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mContext:Landroid/content/Context;

    const-class v2, Landroid/security/advancedprotection/AdvancedProtectionManager;

    .line 136
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/security/advancedprotection/AdvancedProtectionManager;

    iput-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mAdvancedProtectionManager:Landroid/security/advancedprotection/AdvancedProtectionManager;

    if-eqz v0, :cond_66

    .line 138
    new-instance v1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mWifiThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 139
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiThreadRunner;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v2, Lcom/android/server/wifi/WifiDeviceStateChangeManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V

    .line 138
    invoke-virtual {v0, v1, v2}, Landroid/security/advancedprotection/AdvancedProtectionManager;->registerAdvancedProtectionCallback(Ljava/util/concurrent/Executor;Landroid/security/advancedprotection/AdvancedProtectionManager$Callback;)V

    .line 143
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mAdvancedProtectionManager:Landroid/security/advancedprotection/AdvancedProtectionManager;

    .line 144
    invoke-virtual {v0}, Landroid/security/advancedprotection/AdvancedProtectionManager;->isAdvancedProtectionEnabled()Z

    move-result v0

    .line 143
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->handleAdvancedProtectionModeStateChanged(Z)V

    goto :goto_6d

    .line 146
    :cond_66
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->handleAdvancedProtectionModeStateChanged(Z)V

    goto :goto_6d

    .line 149
    :cond_6a
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->handleAdvancedProtectionModeStateChanged(Z)V

    :goto_6d
    const/4 v0, 0x1

    .line 151
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mIsWifiServiceStarted:Z

    return-void
.end method

.method public isAapmApiFlagEnabled()Z
    .registers 1

    .line 156
    invoke-static {}, Lcom/android/wifi/x/android/security/Flags;->aapmApi()Z

    move-result p0

    return p0
.end method

.method public isAapmEnabled()Z
    .registers 2

    .line 166
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mAdvancedProtectionManager:Landroid/security/advancedprotection/AdvancedProtectionManager;

    if-eqz p0, :cond_f

    .line 167
    invoke-virtual {p0}, Landroid/security/advancedprotection/AdvancedProtectionManager;->isAdvancedProtectionEnabled()Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public registerStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V
    .registers 3

    .line 177
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mChangeCallbackList:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 178
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mIsWifiServiceStarted:Z

    if-nez v0, :cond_a

    return-void

    .line 179
    :cond_a
    iget-object v0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;->onScreenStateChanged(Z)V

    .line 180
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mAdvancedProtectionManager:Landroid/security/advancedprotection/AdvancedProtectionManager;

    if-eqz p0, :cond_25

    .line 182
    invoke-virtual {p0}, Landroid/security/advancedprotection/AdvancedProtectionManager;->isAdvancedProtectionEnabled()Z

    move-result p0

    .line 181
    invoke-interface {p1, p0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;->onAdvancedProtectionModeStateChanged(Z)V

    return-void

    :cond_25
    const/4 p0, 0x0

    .line 184
    invoke-interface {p1, p0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;->onAdvancedProtectionModeStateChanged(Z)V

    return-void
.end method

.method public unregisterStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V
    .registers 2

    .line 192
    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->mChangeCallbackList:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
