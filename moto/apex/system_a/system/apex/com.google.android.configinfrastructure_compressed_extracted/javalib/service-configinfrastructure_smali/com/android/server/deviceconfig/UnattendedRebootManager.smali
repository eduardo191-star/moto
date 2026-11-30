.class final Lcom/android/server/deviceconfig/UnattendedRebootManager;
.super Ljava/lang/Object;
.source "UnattendedRebootManager.java"


# static fields
.field static final ACTION_RESUME_ON_REBOOT_LSKF_CAPTURED:Ljava/lang/String; = "com.android.server.deviceconfig.RESUME_ON_REBOOOT_LSKF_CAPTURED"

.field static final ACTION_TRIGGER_PREPARATION_FALLBACK:Ljava/lang/String; = "com.android.server.deviceconfig.TRIGGER_PREPERATION_FALLBACK"

.field static final ACTION_TRIGGER_REBOOT:Ljava/lang/String; = "com.android.server.deviceconfig.TRIGGER_REBOOT"


# instance fields
.field private final mChargingReceiver:Landroid/content/BroadcastReceiver;

.field private mChargingReceiverRegistered:Z

.field private final mContext:Landroid/content/Context;

.field private final mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

.field private mLskfCaptured:Z

.field private final mRebootTimingConfiguration:Lcom/android/server/deviceconfig/RebootTimingConfiguration;

.field private final mSimPinReplayManager:Lcom/android/server/deviceconfig/SimPinReplayManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmChargingReceiver(Lcom/android/server/deviceconfig/UnattendedRebootManager;)Landroid/content/BroadcastReceiver;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mChargingReceiver:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/deviceconfig/UnattendedRebootManager;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmChargingReceiverRegistered(Lcom/android/server/deviceconfig/UnattendedRebootManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mChargingReceiverRegistered:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLskfCaptured(Lcom/android/server/deviceconfig/UnattendedRebootManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mLskfCaptured:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;Lcom/android/server/deviceconfig/SimPinReplayManager;Lcom/android/server/deviceconfig/RebootTimingConfiguration;)V
    .registers 6

    .line 220
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Lcom/android/server/deviceconfig/UnattendedRebootManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager$1;-><init>(Lcom/android/server/deviceconfig/UnattendedRebootManager;)V

    iput-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mChargingReceiver:Landroid/content/BroadcastReceiver;

    .line 221
    iput-object p1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    .line 222
    iput-object p2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    .line 223
    iput-object p3, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mSimPinReplayManager:Lcom/android/server/deviceconfig/SimPinReplayManager;

    .line 224
    iput-object p4, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mRebootTimingConfiguration:Lcom/android/server/deviceconfig/RebootTimingConfiguration;

    .line 226
    new-instance p2, Lcom/android/server/deviceconfig/UnattendedRebootManager$2;

    invoke-direct {p2, p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager$2;-><init>(Lcom/android/server/deviceconfig/UnattendedRebootManager;)V

    new-instance p3, Landroid/content/IntentFilter;

    const-string p4, "com.android.server.deviceconfig.RESUME_ON_REBOOOT_LSKF_CAPTURED"

    invoke-direct {p3, p4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 p4, 0x2

    invoke-virtual {p1, p2, p3, p4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 237
    new-instance p2, Lcom/android/server/deviceconfig/UnattendedRebootManager$3;

    invoke-direct {p2, p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager$3;-><init>(Lcom/android/server/deviceconfig/UnattendedRebootManager;)V

    new-instance p3, Landroid/content/IntentFilter;

    const-string p4, "com.android.server.deviceconfig.TRIGGER_REBOOT"

    invoke-direct {p3, p4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 p4, 0x4

    invoke-virtual {p1, p2, p3, p4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 246
    new-instance p2, Lcom/android/server/deviceconfig/UnattendedRebootManager$4;

    invoke-direct {p2, p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager$4;-><init>(Lcom/android/server/deviceconfig/UnattendedRebootManager;)V

    new-instance p0, Landroid/content/IntentFilter;

    const-string p3, "com.android.server.deviceconfig.TRIGGER_PREPERATION_FALLBACK"

    invoke-direct {p0, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2, p0, p4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private getRebootFrequencyDays()I
    .registers 1

    .line 416
    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mRebootTimingConfiguration:Lcom/android/server/deviceconfig/RebootTimingConfiguration;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->getRebootFrequencyDays()I

    move-result p0

    return p0
.end method

.method private static isCharging(Landroid/content/Context;)Z
    .registers 2

    .line 455
    const-string v0, "batterymanager"

    .line 456
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryManager;

    .line 457
    invoke-virtual {p0}, Landroid/os/BatteryManager;->isCharging()Z

    move-result p0

    return p0
.end method

.method private static isDeviceSecure(Landroid/content/Context;)Z
    .registers 2

    .line 445
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-nez p0, :cond_13

    .line 448
    const-string p0, "UnattendedRebootManager"

    const-string v0, "Keyguard manager is null, proceeding with RoR anyway."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    .line 451
    :cond_13
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result p0

    return p0
.end method

.method private static isNetworkConnected(Landroid/content/Context;)Z
    .registers 3

    .line 461
    const-class v0, Landroid/net/ConnectivityManager;

    .line 462
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    const/4 v0, 0x0

    if-nez p0, :cond_13

    .line 464
    const-string p0, "UnattendedRebootManager"

    const-string v1, "ConnectivityManager is null"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 467
    :cond_13
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    .line 469
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    if-eqz p0, :cond_2f

    const/16 v1, 0xc

    .line 471
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v1

    if-eqz v1, :cond_2f

    const/16 v1, 0x10

    .line 472
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_2f

    const/4 p0, 0x1

    return p0

    :cond_2f
    return v0
.end method

.method private isPreparedForUnattendedReboot()Z
    .registers 5

    .line 422
    const-string v0, "UnattendedRebootManager"

    :try_start_2
    iget-object v1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-interface {v1, v2}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->isPreparedForUnattendedUpdate(Landroid/content/Context;)Z

    move-result v1

    .line 423
    iget-boolean v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mLskfCaptured:Z

    if-eq v1, v2, :cond_25

    .line 424
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isPrepared != mLskfCaptured. Received "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_22} :catch_23

    return v1

    :catch_23
    move-exception v1

    goto :goto_26

    :cond_25
    return v1

    .line 428
    :goto_26
    invoke-virtual {v1}, Ljava/io/IOException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    iget-boolean p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mLskfCaptured:Z

    return p0
.end method

.method private triggerRebootOnCharging()V
    .registers 4

    .line 434
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mChargingReceiverRegistered:Z

    if-nez v0, :cond_16

    const/4 v0, 0x1

    .line 435
    iput-boolean v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mChargingReceiverRegistered:Z

    .line 436
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mChargingReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.os.action.CHARGING"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x2

    invoke-virtual {v0, p0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_16
    return-void
.end method


# virtual methods
.method public prepareUnattendedReboot()V
    .registers 6

    .line 281
    const-string v0, "Preparing for Unattended Reboot"

    const-string v1, "UnattendedRebootManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->isDeviceSecure(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 286
    :cond_10
    invoke-direct {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->isPreparedForUnattendedReboot()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 287
    const-string p0, "Unattended reboot has already been prepared, skip"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 290
    :cond_1c
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.android.server.deviceconfig.RESUME_ON_REBOOOT_LSKF_CAPTURED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x44000000    # 512.0f

    const/4 v4, 0x0

    .line 291
    invoke-static {v0, v4, v2, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 298
    :try_start_2c
    iget-object v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object v3, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    const-string v4, ""

    .line 299
    invoke-virtual {v0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v0

    .line 298
    invoke-interface {v2, v3, v4, v0}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->prepareForUnattendedUpdate(Landroid/content/Context;Ljava/lang/String;Landroid/content/IntentSender;)V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_39} :catch_3a

    goto :goto_53

    :catch_3a
    move-exception v0

    .line 301
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "prepareForUnattendedReboot failed with exception"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    :goto_53
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->cancelPrepareForUnattendedRebootFallbackAlarm(Landroid/content/Context;)V

    return-void
.end method

.method public scheduleReboot()V
    .registers 8

    .line 310
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mRebootTimingConfiguration:Lcom/android/server/deviceconfig/RebootTimingConfiguration;

    .line 311
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->getRebootWindowStartEndHour()Ljava/util/Optional;

    move-result-object v0

    .line 312
    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 v0, 0x0

    goto :goto_1c

    :cond_e
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 316
    :goto_1c
    iget-object v1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    .line 317
    invoke-interface {v1}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->now()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    .line 318
    invoke-interface {v2}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->zoneId()Ljava/time/ZoneId;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v1

    .line 319
    invoke-virtual {v1}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v1

    .line 320
    invoke-direct {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->getRebootFrequencyDays()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v1

    const/16 v2, 0xc

    .line 321
    invoke-virtual {v1, v0, v2}, Ljava/time/LocalDate;->atTime(II)Ljava/time/LocalDateTime;

    move-result-object v0

    .line 322
    iget-object v1, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    invoke-interface {v1}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->zoneId()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/LocalDateTime;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v1

    .line 323
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Scheduling unattended reboot at time "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UnattendedRebootManager"

    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    iget-object v3, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    .line 326
    invoke-interface {v3}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->now()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v3

    iget-object v5, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    invoke-interface {v5}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->zoneId()Ljava/time/ZoneId;

    move-result-object v5

    invoke-static {v3, v5}, Ljava/time/LocalDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object v3

    .line 325
    invoke-virtual {v0, v3}, Ljava/time/LocalDateTime;->isBefore(Ljava/time/chrono/ChronoLocalDateTime;)Z

    move-result v0

    if-eqz v0, :cond_8b

    .line 327
    const-string p0, "Reboot time has already passed."

    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 331
    :cond_8b
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0, v1, v2}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->setRebootAlarm(Landroid/content/Context;J)V

    return-void
.end method

.method tryRebootOrSchedule()V
    .registers 7

    .line 336
    const-string v0, "Attempting unattended reboot"

    const-string v1, "UnattendedRebootManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    invoke-direct {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->getRebootFrequencyDays()I

    move-result v0

    .line 340
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v3, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    invoke-interface {v3}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toDays(J)J

    move-result-wide v2

    int-to-long v4, v0

    cmp-long v2, v2, v4

    if-gez v2, :cond_39

    .line 341
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Device has already been rebooted in that last "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " days."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->scheduleReboot()V

    return-void

    .line 346
    :cond_39
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->isDeviceSecure(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4e

    .line 347
    const-string v0, "Device is not secure. Proceed with regular reboot"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->regularReboot(Landroid/content/Context;)V

    return-void

    .line 352
    :cond_4e
    invoke-direct {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->isPreparedForUnattendedReboot()Z

    move-result v0

    if-nez v0, :cond_60

    .line 353
    const-string v0, "Lskf is not captured, reschedule reboot."

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->prepareUnattendedReboot()V

    .line 355
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->scheduleReboot()V

    return-void

    .line 360
    :cond_60
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_75

    .line 361
    const-string v0, "Network is not connected, reschedule reboot."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object p0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->triggerRebootOnNetworkAvailable(Landroid/content/Context;)V

    return-void

    .line 366
    :cond_75
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    .line 367
    invoke-interface {v0}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->now()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    .line 368
    invoke-interface {v2}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->zoneId()Ljava/time/ZoneId;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0

    .line 369
    invoke-virtual {v0}, Ljava/time/ZonedDateTime;->toLocalDateTime()Ljava/time/LocalDateTime;

    move-result-object v0

    .line 370
    invoke-virtual {v0}, Ljava/time/LocalDateTime;->getHour()I

    move-result v0

    .line 373
    iget-object v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mRebootTimingConfiguration:Lcom/android/server/deviceconfig/RebootTimingConfiguration;

    .line 374
    invoke-virtual {v2, v0}, Lcom/android/server/deviceconfig/RebootTimingConfiguration;->isHourWithinRebootHourWindow(I)Z

    move-result v0

    if-nez v0, :cond_a5

    .line 381
    const-string v0, "Reboot requested outside of reboot window, reschedule reboot."

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->prepareUnattendedReboot()V

    .line 383
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->scheduleReboot()V

    return-void

    .line 392
    :cond_a5
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    .line 393
    invoke-interface {v0, v2}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->requiresChargingForReboot(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_bb

    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    .line 394
    invoke-static {v0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->isCharging(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_bb

    .line 395
    invoke-direct {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->triggerRebootOnCharging()V

    return-void

    .line 400
    :cond_bb
    const-string v0, "Rebooting device to apply device config flags."

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    :try_start_c0
    iget-object v0, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mInjector:Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;

    iget-object v2, p0, Lcom/android/server/deviceconfig/UnattendedRebootManager;->mContext:Landroid/content/Context;

    const-string v3, "unattended,flaginfra"

    const/4 v4, 0x0

    invoke-interface {v0, v2, v3, v4}, Lcom/android/server/deviceconfig/UnattendedRebootManagerInjector;->rebootAndApply(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v0

    if-eqz v0, :cond_d8

    .line 405
    const-string v0, "Unattended reboot failed, reschedule reboot."

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->scheduleReboot()V
    :try_end_d5
    .catch Ljava/io/IOException; {:try_start_c0 .. :try_end_d5} :catch_d6

    return-void

    :catch_d6
    move-exception v0

    goto :goto_d9

    :cond_d8
    return-void

    .line 409
    :goto_d9
    invoke-virtual {v0}, Ljava/io/IOException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/UnattendedRebootManager;->scheduleReboot()V

    return-void
.end method
