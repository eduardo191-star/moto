.class public Landroid/net/http/internal/org/chromium/base/PowerMonitor;
.super Ljava/lang/Object;
.source "PowerMonitor.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/PowerMonitor$PowerStatus;,
        Landroid/net/http/internal/org/chromium/base/PowerMonitor$Natives;,
        Landroid/net/http/internal/org/chromium/base/PowerMonitor$SystemHealthManagerError;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist SYSTEM_HEALTH_MANAGER_API_TIMEOUT_MS:I = 0x3e8

.field private static final blacklist SYSTEM_HEALTH_MANAGER_ERROR_HISTOGRAM:Ljava/lang/String; = "Power.SystemHealthManagerError"

.field private static blacklist sBatteryPowerStatus:I

.field private static blacklist sIsInitRequested:Z

.field private static final blacklist sPowerMonitors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/PowerMonitor;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sSystemHealthManager:Landroid/os/health/SystemHealthManager;

.field private static blacklist sTaskRunner:Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;


# direct methods
.method public static synthetic blacklist $r8$lambda$LcrTNB2RHnaOA_ZTJvAqoOg2TM4()V
    .registers 0

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->createInternal()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsPowerMonitors()Ljava/util/List;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sPowerMonitors:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smonBatteryChargingChanged(Z)V
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->onBatteryChargingChanged(Z)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    nop

    .line 47
    const/4 v0, 0x0

    sput v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sBatteryPowerStatus:I

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sPowerMonitors:Ljava/util/List;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist create()V
    .registers 2

    .line 85
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 86
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sIsInitRequested:Z

    if-eqz v0, :cond_8

    return-void

    .line 87
    :cond_8
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sIsInitRequested:Z

    .line 88
    const-string v1, "PostPowerMonitorBroadcastReceiverInitToBackground"

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->isEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 90
    new-instance v1, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;)V

    goto :goto_1f

    .line 92
    :cond_1c
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->createInternal()V

    .line 94
    :goto_1f
    return-void
.end method

.method public static blacklist createForTests()V
    .registers 1

    .line 80
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sIsInitRequested:Z

    .line 81
    return-void
.end method

.method private static blacklist createInternal()V
    .registers 8

    .line 97
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 98
    .local v0, "context":Landroid/content/Context;
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 99
    .local v1, "powerConnectedFilter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 100
    const-string v2, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 101
    new-instance v2, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1;

    invoke-direct {v2}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1;-><init>()V

    invoke-static {v0, v2, v1}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 112
    const-string v2, "power"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    .line 113
    .local v2, "powerManager":Landroid/os/PowerManager;
    if-eqz v2, :cond_2d

    .line 114
    new-instance v3, Landroid/net/http/internal/org/chromium/base/PowerMonitor$2;

    invoke-direct {v3}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$2;-><init>()V

    invoke-virtual {v2, v3}, Landroid/os/PowerManager;->addThermalStatusListener(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    .line 123
    :cond_2d
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 124
    .local v3, "ifilter":Landroid/content/IntentFilter;
    nop

    .line 125
    const/4 v4, 0x0

    invoke-static {v0, v4, v3}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->registerProtectedBroadcastReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v4

    .line 129
    .local v4, "batteryStatusIntent":Landroid/content/Intent;
    if-eqz v4, :cond_4c

    .line 133
    const-string v5, "plugged"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 135
    .local v5, "chargePlug":I
    new-instance v6, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v6, v5}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda0;-><init>(I)V

    const/4 v7, 0x7

    invoke-static {v7, v6}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;)V

    .line 146
    .end local v5    # "chargePlug":I
    :cond_4c
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x23

    if-lt v5, v6, :cond_7a

    .line 147
    const/4 v5, 0x1

    invoke-static {v5}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->createSequencedTaskRunner(I)Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;

    move-result-object v5

    sput-object v5, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sTaskRunner:Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;

    .line 150
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    .line 151
    const-string v6, "systemhealth"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/health/SystemHealthManager;

    sput-object v5, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sSystemHealthManager:Landroid/os/health/SystemHealthManager;

    .line 152
    sget-object v5, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sSystemHealthManager:Landroid/os/health/SystemHealthManager;

    if-eqz v5, :cond_7a

    .line 153
    sget-object v5, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sSystemHealthManager:Landroid/os/health/SystemHealthManager;

    new-instance v6, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda1;-><init>()V

    new-instance v7, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda2;

    invoke-direct {v7}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v5, v6, v7}, Landroid/os/health/SystemHealthManager;->getSupportedPowerMonitors(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 172
    :cond_7a
    return-void
.end method

.method private static blacklist getBatteryPowerStatus()I
    .registers 3

    .line 191
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sIsInitRequested:Z

    if-nez v0, :cond_7

    .line 192
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->create()V

    .line 195
    :cond_7
    sget v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sBatteryPowerStatus:I

    packed-switch v0, :pswitch_data_2e

    .line 201
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sBatteryPowerStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 199
    :pswitch_27
    const/4 v0, 0x2

    goto :goto_2c

    .line 200
    :pswitch_29
    const/4 v0, 0x1

    goto :goto_2c

    .line 198
    :pswitch_2b
    const/4 v0, 0x0

    .line 195
    :goto_2c
    return v0

    nop

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_2b
        :pswitch_29
        :pswitch_27
    .end packed-switch
.end method

.method private static blacklist getCurrentThermalStatus()I
    .registers 2

    .line 296
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sIsInitRequested:Z

    if-nez v0, :cond_7

    .line 297
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->create()V

    .line 301
    :cond_7
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 302
    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 303
    .local v0, "powerManager":Landroid/os/PowerManager;
    if-nez v0, :cond_17

    const/4 v1, -0x1

    return v1

    .line 304
    :cond_17
    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v1

    return v1
.end method

.method private static blacklist getRemainingBatteryCapacity()I
    .registers 1

    .line 278
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sIsInitRequested:Z

    if-nez v0, :cond_7

    .line 279
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->create()V

    .line 281
    :cond_7
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->getRemainingBatteryCapacityImpl()I

    move-result v0

    return v0
.end method

.method private static blacklist getRemainingBatteryCapacityImpl()I
    .registers 2

    .line 286
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 287
    const-string v1, "batterymanager"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    .line 288
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    .line 285
    return v0
.end method

.method private static blacklist getTotalEnergyConsumed()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/base/PowerMonitorReading;",
            ">;"
        }
    .end annotation

    .line 208
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnBackgroundThread()V

    .line 209
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-ge v0, v1, :cond_e

    .line 210
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 212
    :cond_e
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 236
    .local v0, "ready":Ljava/util/concurrent/CountDownLatch;
    new-instance v2, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;

    invoke-direct {v2, v0}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    .line 239
    .local v2, "receiver":Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;
    sget-object v3, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sPowerMonitors:Ljava/util/List;

    monitor-enter v3

    .line 240
    :try_start_1c
    sget-object v4, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sPowerMonitors:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x3

    if-eqz v4, :cond_31

    .line 241
    const-string v1, "Power.SystemHealthManagerError"

    const/4 v4, 0x0

    invoke-static {v1, v4, v5}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordEnumeratedHistogram(Ljava/lang/String;II)V

    .line 245
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    monitor-exit v3

    return-object v1

    .line 249
    :cond_31
    sget-object v4, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sSystemHealthManager:Landroid/os/health/SystemHealthManager;

    invoke-static {v4}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    sget-object v4, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sTaskRunner:Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;

    invoke-static {v4}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    sget-object v4, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sSystemHealthManager:Landroid/os/health/SystemHealthManager;

    sget-object v6, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sPowerMonitors:Ljava/util/List;

    sget-object v7, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sTaskRunner:Landroid/net/http/internal/org/chromium/base/task/SequencedTaskRunner;

    invoke-virtual {v4, v6, v7, v2}, Landroid/os/health/SystemHealthManager;->getPowerMonitorReadings(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 252
    monitor-exit v3
    :try_end_45
    .catchall {:try_start_1c .. :try_end_45} :catchall_6c

    .line 253
    const/4 v3, 0x0

    .line 255
    .local v3, "isReady":Z
    :try_start_46
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v0, v6, v7, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1
    :try_end_4e
    .catch Ljava/lang/InterruptedException; {:try_start_46 .. :try_end_4e} :catch_61

    .line 262
    .end local v3    # "isReady":Z
    .local v1, "isReady":Z
    nop

    .line 263
    if-nez v1, :cond_5c

    .line 264
    const-string v3, "Power.SystemHealthManagerError"

    const/4 v4, 0x2

    invoke-static {v3, v4, v5}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordEnumeratedHistogram(Ljava/lang/String;II)V

    .line 268
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 270
    :cond_5c
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$1TotalEnergyReceiver;->getTotalEnergyConsumed()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 256
    .end local v1    # "isReady":Z
    .restart local v3    # "isReady":Z
    :catch_61
    move-exception v4

    .line 257
    .local v4, "e":Ljava/lang/InterruptedException;
    const-string v6, "Power.SystemHealthManagerError"

    invoke-static {v6, v1, v5}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordEnumeratedHistogram(Ljava/lang/String;II)V

    .line 261
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 252
    .end local v3    # "isReady":Z
    .end local v4    # "e":Ljava/lang/InterruptedException;
    :catchall_6c
    move-exception v1

    :try_start_6d
    monitor-exit v3
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6c

    throw v1
.end method

.method static synthetic blacklist lambda$createInternal$0(I)V
    .registers 2
    .param p0, "chargePlug"    # I

    .line 139
    sget v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sBatteryPowerStatus:I

    if-nez v0, :cond_c

    .line 141
    if-nez p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->onBatteryChargingChanged(Z)V

    .line 143
    :cond_c
    return-void
.end method

.method static synthetic blacklist lambda$createInternal$1(Ljava/util/List;)V
    .registers 5
    .param p0, "monitors"    # Ljava/util/List;

    .line 156
    sget-object v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sPowerMonitors:Ljava/util/List;

    monitor-enter v0

    .line 157
    :try_start_3
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerMonitor;

    .line 162
    .local v2, "monitor":Landroid/os/PowerMonitor;
    invoke-virtual {v2}, Landroid/os/PowerMonitor;->getType()I

    move-result v3

    if-nez v3, :cond_1e

    .line 165
    sget-object v3, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sPowerMonitors:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    .end local v2    # "monitor":Landroid/os/PowerMonitor;
    :cond_1e
    goto :goto_7

    .line 168
    :cond_1f
    monitor-exit v0

    .line 169
    return-void

    .line 168
    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v1
.end method

.method private static blacklist onBatteryChargingChanged(Z)V
    .registers 2
    .param p0, "isBatteryPower"    # Z

    .line 177
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 179
    nop

    .line 181
    if-eqz p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x2

    :goto_9
    sput v0, Landroid/net/http/internal/org/chromium/base/PowerMonitor;->sBatteryPowerStatus:I

    .line 182
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/PowerMonitorJni;->get()Landroid/net/http/internal/org/chromium/base/PowerMonitor$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/base/PowerMonitor$Natives;->onBatteryChargingChanged()V

    .line 183
    return-void
.end method
