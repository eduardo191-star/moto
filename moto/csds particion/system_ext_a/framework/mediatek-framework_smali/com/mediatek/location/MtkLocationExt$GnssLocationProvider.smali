.class public Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;
.super Ljava/lang/Object;
.source "MtkLocationExt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/location/MtkLocationExt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GnssLocationProvider"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;,
        Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$GpsTimeSyncObserver;
    }
.end annotation


# static fields
.field private static final blacklist EVENT_GPS_TIME_SYNC_CHANGED:I = 0x4

.field private static final blacklist EVENT_SEND_BLUESKY_BROADCAST:I = 0x5


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mGpsHandler:Landroid/os/Handler;

.field private blacklist mGpsTimeSyncObserver:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$GpsTimeSyncObserver;

.field private blacklist mGpsTimerThread:Ljava/lang/Thread;

.field private blacklist mGpsToastHandler:Landroid/os/Handler;

.field private final blacklist mHandler:Landroid/os/Handler;

.field private blacklist mIsGpsTimeSyncRunning:Z

.field private blacklist mLocationListener:Landroid/location/LocationListener;

.field private blacklist mLocationManager:Landroid/location/LocationManager;

.field private blacklist mPassiveLocationListener:Landroid/location/LocationListener;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGpsHandler(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGpsTimerThread(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Ljava/lang/Thread;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsTimerThread:Ljava/lang/Thread;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmGpsToastHandler(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsToastHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLocationListener(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Landroid/location/LocationListener;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationListener:Landroid/location/LocationListener;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLocationManager(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Landroid/location/LocationManager;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsGpsTimeSyncRunning(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mIsGpsTimeSyncRunning:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdoSystemTimeSyncByGps(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;ZJ)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->doSystemTimeSyncByGps(ZJ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetGpsTimeSyncState(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->getGpsTimeSyncState()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$msetGpsTimeSyncFlag(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->setGpsTimeSyncFlag(Z)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mIsGpsTimeSyncRunning:Z

    .line 193
    new-instance v0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$2;

    invoke-direct {v0, p0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$2;-><init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)V

    iput-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mPassiveLocationListener:Landroid/location/LocationListener;

    .line 252
    new-instance v0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$4;

    invoke-direct {v0, p0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$4;-><init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)V

    iput-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsToastHandler:Landroid/os/Handler;

    .line 259
    new-instance v0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$5;

    invoke-direct {v0, p0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$5;-><init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)V

    iput-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationListener:Landroid/location/LocationListener;

    .line 79
    const-string v0, "MtkLocationExt"

    const-string v1, "GnssLocationProvider()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    iput-object p1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mContext:Landroid/content/Context;

    .line 81
    iput-object p2, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mHandler:Landroid/os/Handler;

    .line 82
    new-instance v0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;

    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$MyHandler;-><init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsHandler:Landroid/os/Handler;

    .line 84
    invoke-direct {p0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->registerIntentReceiver()V

    .line 86
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mContext:Landroid/content/Context;

    .line 87
    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationManager:Landroid/location/LocationManager;

    .line 88
    new-instance v0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$GpsTimeSyncObserver;

    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsHandler:Landroid/os/Handler;

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$GpsTimeSyncObserver;-><init>(Landroid/os/Handler;I)V

    iput-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsTimeSyncObserver:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$GpsTimeSyncObserver;

    .line 90
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsTimeSyncObserver:Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$GpsTimeSyncObserver;

    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$GpsTimeSyncObserver;->observe(Landroid/content/Context;)V

    .line 91
    return-void
.end method

.method private blacklist doSystemTimeSyncByGps(ZJ)V
    .registers 11
    .param p1, "hasLatLong"    # Z
    .param p2, "timestamp"    # J

    .line 205
    if-eqz p1, :cond_3a

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Auto-sync time with GPS: timestamp = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkLocationExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 208
    .local v0, "c":Ljava/util/Calendar;
    invoke-virtual {v0, p2, p3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 209
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    .line 210
    .local v1, "when":J
    const-wide/16 v3, 0x3e8

    div-long v3, v1, v3

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-gez v3, :cond_33

    .line 211
    invoke-static {v1, v2}, Landroid/os/SystemClock;->setCurrentTimeMillis(J)Z

    .line 213
    :cond_33
    iget-object v3, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationManager:Landroid/location/LocationManager;

    iget-object v4, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mPassiveLocationListener:Landroid/location/LocationListener;

    invoke-virtual {v3, v4}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 215
    .end local v0    # "c":Ljava/util/Calendar;
    .end local v1    # "when":J
    :cond_3a
    return-void
.end method

.method private blacklist getGpsTimeSyncState()Z
    .registers 4

    .line 141
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "auto_time_gps"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1
    :try_end_d
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_1 .. :try_end_d} :catch_11

    if-lez v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 142
    :catch_11
    move-exception v1

    .line 143
    .local v1, "snfe":Landroid/provider/Settings$SettingNotFoundException;
    return v0
.end method

.method private blacklist registerIntentReceiver()V
    .registers 8

    .line 94
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 95
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$1;

    invoke-direct {v2, p0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$1;-><init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;)V

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mHandler:Landroid/os/Handler;

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 108
    return-void
.end method

.method private blacklist setGpsTimeSyncFlag(Z)V
    .registers 10
    .param p1, "flag"    # Z

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setGpsTimeSyncFlag: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkLocationExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    if-eqz p1, :cond_27

    .line 185
    iget-object v2, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationManager:Landroid/location/LocationManager;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mPassiveLocationListener:Landroid/location/LocationListener;

    const-string v3, "passive"

    const-wide/16 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    goto :goto_2e

    .line 189
    :cond_27
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationManager:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mPassiveLocationListener:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 191
    :goto_2e
    return-void
.end method


# virtual methods
.method public blacklist onGpsTimeChanged(Z)V
    .registers 4
    .param p1, "enable"    # Z

    .line 171
    if-eqz p1, :cond_12

    .line 172
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mContext:Landroid/content/Context;

    const v1, 0x805007b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x2bf20

    invoke-virtual {p0, v1, v0}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->startUsingGpsWithTimeout(ILjava/lang/String;)V

    goto :goto_1b

    .line 175
    :cond_12
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsTimerThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1b

    .line 176
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsTimerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 179
    :cond_1b
    :goto_1b
    invoke-direct {p0, p1}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->setGpsTimeSyncFlag(Z)V

    .line 180
    return-void
.end method

.method public blacklist startUsingGpsWithTimeout(ILjava/lang/String;)V
    .registers 11
    .param p1, "milliseconds"    # I
    .param p2, "timeoutMsg"    # Ljava/lang/String;

    .line 220
    iget-boolean v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mIsGpsTimeSyncRunning:Z

    const-string v1, "MtkLocationExt"

    const/4 v2, 0x1

    if-ne v0, v2, :cond_d

    .line 221
    const-string v0, "WARNING: Gps Time Sync is already run"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    return-void

    .line 224
    :cond_d
    iput-boolean v2, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mIsGpsTimeSyncRunning:Z

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "start using GPS for GPS time sync timeout="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " timeoutMsg="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    iget-object v2, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationManager:Landroid/location/LocationManager;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mLocationListener:Landroid/location/LocationListener;

    const-string v3, "gps"

    const-wide/16 v4, 0x3e8

    invoke-virtual/range {v2 .. v7}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 231
    new-instance v0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider$3;-><init>(Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;ILjava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsTimerThread:Ljava/lang/Thread;

    .line 249
    iget-object v0, p0, Lcom/mediatek/location/MtkLocationExt$GnssLocationProvider;->mGpsTimerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 250
    return-void
.end method
