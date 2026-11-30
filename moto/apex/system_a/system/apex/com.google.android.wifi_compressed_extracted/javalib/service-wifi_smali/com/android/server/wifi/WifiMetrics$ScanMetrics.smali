.class public Lcom/android/server/wifi/WifiMetrics$ScanMetrics;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field private mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

.field private mClock:Lcom/android/server/wifi/Clock;

.field private mGmsUid:I

.field private final mLock:Ljava/lang/Object;

.field private mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

.field private mSettingsPackages:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/Clock;)V
    .registers 8

    .line 10072
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10057
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    .line 10060
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mSettingsPackages:Ljava/util/List;

    const/4 v0, -0x1

    .line 10061
    iput v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mGmsUid:I

    .line 10065
    new-instance v0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    const/4 v0, 0x2

    .line 10070
    new-array v0, v0, [Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    .line 10073
    iput-object p2, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mClock:Lcom/android/server/wifi/Clock;

    .line 10075
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const/4 v0, 0x0

    .line 10076
    const-string v1, "ScanMetrics"

    if-eqz p2, :cond_61

    .line 10077
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10078
    invoke-virtual {p2, v2, v0}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p2

    .line 10079
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_61

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 10080
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 10081
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Settings package: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 10082
    iget-object v3, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mSettingsPackages:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    .line 10087
    :cond_61
    :try_start_61
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "com.google.android.gms"

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mGmsUid:I

    .line 10088
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "GMS uid: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mGmsUid:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_85} :catch_86

    return-void

    .line 10090
    :catch_86
    const-string p0, "Can\'t get GMS uid"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private log(III)V
    .registers 15

    .line 10225
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    aget-object v0, v0, p1

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_e

    move v5, v3

    goto :goto_13

    :cond_e
    if-ne p1, v3, :cond_12

    move v5, v1

    goto :goto_13

    :cond_12
    move v5, v2

    .line 10239
    :goto_13
    iget-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mTimeStartMillis:J

    sub-long/2addr v6, v8

    .line 10242
    iget p1, v0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mClientUid:I

    const/4 v4, 0x3

    const/4 v8, -0x1

    if-eq p1, v8, :cond_28

    iget v9, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mGmsUid:I

    if-ne p1, v9, :cond_28

    move p0, v4

    goto :goto_55

    .line 10244
    :cond_28
    iget-object p1, v0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mWorkSource:Landroid/os/WorkSource;

    if-eqz p1, :cond_54

    .line 10245
    sget-object v9, Lcom/android/server/wifi/ClientModeImpl;->WIFI_WORK_SOURCE:Landroid/os/WorkSource;

    invoke-virtual {p1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_36

    move p0, v1

    goto :goto_55

    :cond_36
    move p1, v2

    .line 10250
    :goto_37
    iget-object v9, v0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {v9}, Landroid/os/WorkSource;->size()I

    move-result v9

    if-ge p1, v9, :cond_52

    .line 10251
    iget-object v9, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mSettingsPackages:Ljava/util/List;

    iget-object v10, v0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mWorkSource:Landroid/os/WorkSource;

    .line 10252
    invoke-virtual {v10, p1}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v10

    .line 10251
    invoke-interface {v9, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4f

    const/4 p0, 0x4

    goto :goto_55

    :cond_4f
    add-int/lit8 p1, p1, 0x1

    goto :goto_37

    :cond_52
    const/4 p0, 0x5

    goto :goto_55

    :cond_54
    move p0, v3

    .line 10261
    :goto_55
    iget p1, v0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mPackageImportance:I

    if-eq p1, v8, :cond_67

    const/16 v0, 0x64

    if-gt p1, v0, :cond_5f

    move v8, v3

    goto :goto_68

    :cond_5f
    const/16 v0, 0x7d

    if-gt p1, v0, :cond_65

    move v8, v1

    goto :goto_68

    :cond_65
    move v8, v4

    goto :goto_68

    :cond_67
    move v8, v2

    :goto_68
    const/16 v4, 0x145

    long-to-int v9, v6

    move v7, p0

    move v6, p2

    move v10, p3

    .line 10274
    invoke-static/range {v4 .. v10}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIIIIII)V

    return-void
.end method


# virtual methods
.method public logPnoScanEvent(I)V
    .registers 3

    .line 10188
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter p0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_10

    const/4 v0, 0x2

    if-eq p1, v0, :cond_10

    const/4 v0, 0x3

    if-eq p1, v0, :cond_10

    const/4 v0, 0x4

    if-eq p1, v0, :cond_10

    const/4 v0, 0x0

    :cond_10
    const/16 p1, 0x146

    .line 10206
    :try_start_12
    invoke-static {p1, v0}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(II)V

    .line 10209
    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    monitor-exit p0
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public logScanFailed(I)V
    .registers 5

    .line 10216
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 10219
    :try_start_5
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->log(III)V

    .line 10220
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    const/4 v1, 0x0

    aput-object v1, p0, p1

    .line 10221
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public logScanFailedToStart(I)V
    .registers 6

    .line 10156
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 10157
    :try_start_3
    const-string v1, "ScanMetrics"

    const-string v2, "logScanFailedToStart"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 10159
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mTimeStartMillis:J

    .line 10160
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    aput-object v2, v1, p1

    .line 10161
    new-instance v1, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 10163
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->log(III)V

    .line 10164
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    const/4 v1, 0x0

    aput-object v1, p0, p1

    .line 10165
    monitor-exit v0

    return-void

    :catchall_2d
    move-exception p0

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_2d

    throw p0
.end method

.method public logScanStarted(I)V
    .registers 6

    .line 10142
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 10145
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mTimeStartMillis:J

    .line 10146
    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iget-object v2, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    aput-object v2, v1, p1

    .line 10147
    new-instance p1, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    invoke-direct {p1}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    .line 10148
    monitor-exit v0

    return-void

    :catchall_1c
    move-exception p0

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw p0
.end method

.method public logScanSucceeded(II)V
    .registers 5

    .line 10174
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x3

    .line 10177
    :try_start_4
    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->log(III)V

    .line 10179
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mActiveScanStates:[Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    const/4 p2, 0x0

    aput-object p2, p0, p1

    .line 10180
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_e

    throw p0
.end method

.method public setClientUid(I)V
    .registers 3

    .line 10114
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 10115
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mClientUid:I

    .line 10118
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public setImportance(I)V
    .registers 3

    .line 10127
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 10128
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iput p1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mPackageImportance:I

    .line 10134
    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public setWorkSource(Landroid/os/WorkSource;)V
    .registers 4

    .line 10100
    iget-object v0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 10101
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics;->mNextScanState:Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mWorkSource:Landroid/os/WorkSource;

    if-nez v1, :cond_e

    .line 10102
    iput-object p1, p0, Lcom/android/server/wifi/WifiMetrics$ScanMetrics$State;->mWorkSource:Landroid/os/WorkSource;

    goto :goto_e

    :catchall_c
    move-exception p0

    goto :goto_10

    .line 10105
    :cond_e
    :goto_e
    monitor-exit v0

    return-void

    :goto_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_c

    throw p0
.end method
