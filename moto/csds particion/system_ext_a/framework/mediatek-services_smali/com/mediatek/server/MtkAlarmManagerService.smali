.class public Lcom/mediatek/server/MtkAlarmManagerService;
.super Lcom/android/server/alarm/AlarmManagerService;
.source "MtkAlarmManagerService.java"


# static fields
.field static final POWER_OFF_ALARM_BUFFER_TIME:J = 0x249f0L

.field private static final sIncreasingTimeOrder:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/server/alarm/Alarm;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mNativeData:J

.field private mPowerOffAlarmLock:Ljava/lang/Object;

.field private final mPoweroffAlarms:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/alarm/Alarm;",
            ">;"
        }
    .end annotation
.end field

.field private mWaitThreadlock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 122
    new-instance v0, Lcom/mediatek/server/MtkAlarmManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/mediatek/server/MtkAlarmManagerService$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/MtkAlarmManagerService;->sIncreasingTimeOrder:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;

    .line 126
    invoke-direct {p0, p1}, Lcom/android/server/alarm/AlarmManagerService;-><init>(Landroid/content/Context;)V

    .line 114
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mWaitThreadlock:Ljava/lang/Object;

    .line 115
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPowerOffAlarmLock:Ljava/lang/Object;

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    .line 128
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2f

    .line 129
    sput-boolean v2, Lcom/mediatek/server/MtkAlarmManagerService;->localLOGV:Z

    .line 130
    sput-boolean v1, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_WAKELOCK:Z

    .line 131
    sput-boolean v1, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_BATCH:Z

    .line 132
    sput-boolean v2, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_STANDBY:Z

    .line 133
    sput-boolean v2, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    goto :goto_43

    .line 134
    :cond_2f
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v3, "userdebug"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 135
    sput-boolean v1, Lcom/mediatek/server/MtkAlarmManagerService;->localLOGV:Z

    .line 136
    sput-boolean v1, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_WAKELOCK:Z

    .line 137
    sput-boolean v1, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_BATCH:Z

    .line 138
    sput-boolean v2, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_STANDBY:Z

    .line 139
    sput-boolean v2, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    .line 142
    :cond_43
    :goto_43
    return-void
.end method

.method private addPoweroffAlarmLocked(Lcom/android/server/alarm/Alarm;)I
    .registers 12
    .param p1, "alarm"    # Lcom/android/server/alarm/Alarm;

    .line 264
    iget-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    .line 265
    .local v0, "alarmList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/alarm/Alarm;>;"
    sget-object v1, Lcom/mediatek/server/MtkAlarmManagerService;->sIncreasingTimeOrder:Ljava/util/Comparator;

    invoke-static {v0, p1, v1}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result v1

    .line 267
    .local v1, "index":I
    if-gez v1, :cond_e

    .line 268
    rsub-int/lit8 v2, v1, 0x0

    add-int/lit8 v1, v2, -0x1

    .line 271
    :cond_e
    sget-boolean v2, Lcom/mediatek/server/MtkAlarmManagerService;->localLOGV:Z

    const-string v3, "AlarmManager"

    if-eqz v2, :cond_34

    .line 272
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Adding alarm "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " at "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    :cond_34
    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 276
    sget-boolean v2, Lcom/mediatek/server/MtkAlarmManagerService;->localLOGV:Z

    if-eqz v2, :cond_b0

    .line 278
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "alarms: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " type: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p1, Lcom/android/server/alarm/Alarm;->type:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    const/4 v2, 0x0

    .line 280
    .local v2, "position":I
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_66
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/alarm/Alarm;

    .line 281
    .local v5, "a":Lcom/android/server/alarm/Alarm;
    new-instance v6, Landroid/text/format/Time;

    invoke-direct {v6}, Landroid/text/format/Time;-><init>()V

    .line 282
    .local v6, "time":Landroid/text/format/Time;
    iget-wide v7, v5, Lcom/android/server/alarm/Alarm;->origWhen:J

    invoke-virtual {v6, v7, v8}, Landroid/text/format/Time;->set(J)V

    .line 283
    const-string v7, "%b %d %I:%M:%S %p"

    invoke-virtual {v6, v7}, Landroid/text/format/Time;->format(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 284
    .local v7, "timeStr":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v5, Lcom/android/server/alarm/Alarm;->operation:Landroid/app/PendingIntent;

    .line 285
    invoke-virtual {v9}, Landroid/app/PendingIntent;->getTargetPackage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 284
    invoke-static {v3, v8}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    nop

    .end local v5    # "a":Lcom/android/server/alarm/Alarm;
    .end local v6    # "time":Landroid/text/format/Time;
    .end local v7    # "timeStr":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    .line 287
    goto :goto_66

    .line 291
    .end local v2    # "position":I
    :cond_b0
    return v1
.end method

.method private removePoweroffAlarmLocked(Ljava/lang/String;)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;

    .line 295
    iget-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    .line 296
    .local v0, "alarmList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/alarm/Alarm;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gtz v1, :cond_9

    .line 297
    return-void

    .line 301
    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 303
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/alarm/Alarm;>;"
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    .line 304
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/alarm/Alarm;

    .line 305
    .local v2, "alarm":Lcom/android/server/alarm/Alarm;
    iget-object v3, v2, Lcom/android/server/alarm/Alarm;->operation:Landroid/app/PendingIntent;

    invoke-virtual {v3}, Landroid/app/PendingIntent;->getTargetPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 306
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 308
    .end local v2    # "alarm":Lcom/android/server/alarm/Alarm;
    :cond_28
    goto :goto_d

    .line 309
    :cond_29
    return-void
.end method

.method private resetPoweroffAlarm(Lcom/android/server/alarm/Alarm;)V
    .registers 20
    .param p1, "alarm"    # Lcom/android/server/alarm/Alarm;

    .line 316
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/android/server/alarm/Alarm;->operation:Landroid/app/PendingIntent;

    invoke-virtual {v2}, Landroid/app/PendingIntent;->getTargetPackage()Ljava/lang/String;

    move-result-object v2

    .line 317
    .local v2, "setPackageName":Ljava/lang/String;
    iget-wide v3, v1, Lcom/android/server/alarm/Alarm;->origWhen:J

    .line 320
    .local v3, "latestTime":J
    iget-wide v5, v0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    const-string v6, "AlarmManager"

    if-eqz v5, :cond_bf

    iget-wide v7, v0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    const-wide/16 v9, -0x1

    cmp-long v5, v7, v9

    if-eqz v5, :cond_bf

    .line 321
    const-string v5, "com.android.deskclock"

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, " set Prop 2"

    const-string v8, "mBootPackage = "

    const-wide/16 v9, 0x3e8

    if-eqz v5, :cond_56

    .line 323
    sget-boolean v5, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v5, :cond_48

    .line 324
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    :cond_48
    iget-wide v11, v0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    div-long v14, v3, v9

    rem-long v7, v3, v9

    mul-long/2addr v7, v9

    mul-long v16, v7, v9

    const/4 v13, 0x7

    invoke-static/range {v11 .. v17}, Lcom/mediatek/server/MtkAlarmManagerService;->set(JIJJ)I

    goto :goto_a4

    .line 330
    :cond_56
    const-string v5, "com.mediatek.sqa8.aging"

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_84

    .line 331
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    iget-wide v11, v0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    div-long v14, v3, v9

    rem-long v7, v3, v9

    mul-long/2addr v7, v9

    mul-long v16, v7, v9

    const/4 v13, 0x7

    invoke-static/range {v11 .. v17}, Lcom/mediatek/server/MtkAlarmManagerService;->set(JIJJ)I

    goto :goto_a4

    .line 336
    :cond_84
    sget-boolean v5, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v5, :cond_a4

    .line 337
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "unknown package ("

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ") to set power off alarm"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    :cond_a4
    :goto_a4
    sget-boolean v5, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v5, :cond_c8

    .line 343
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "reset power off alarm is "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c8

    .line 348
    :cond_bf
    sget-boolean v5, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v5, :cond_c8

    .line 349
    const-string v5, " do not set alarm to RTC when fd close "

    invoke-static {v6, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    :cond_c8
    :goto_c8
    return-void
.end method

.method private updatePoweroffAlarm(J)V
    .registers 9
    .param p1, "nowRTC"    # J

    .line 229
    iget-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPowerOffAlarmLock:Ljava/lang/Object;

    monitor-enter v0

    .line 230
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_d

    .line 231
    monitor-exit v0

    return-void

    .line 234
    :cond_d
    iget-object v1, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/alarm/Alarm;

    iget-wide v3, v1, Lcom/android/server/alarm/Alarm;->origWhen:J

    cmp-long v1, v3, p1

    if-lez v1, :cond_1e

    .line 235
    monitor-exit v0

    return-void

    .line 238
    :cond_1e
    iget-object v1, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 240
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/alarm/Alarm;>;"
    :goto_24
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    .line 242
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/alarm/Alarm;

    .line 244
    .local v3, "alarm":Lcom/android/server/alarm/Alarm;
    iget-wide v4, v3, Lcom/android/server/alarm/Alarm;->origWhen:J

    cmp-long v4, v4, p1

    if-lez v4, :cond_37

    .line 246
    goto :goto_46

    .line 249
    :cond_37
    sget-boolean v4, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v4, :cond_42

    .line 250
    const-string v4, "AlarmManager"

    const-string v5, "power off alarm update deleted"

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    :cond_42
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 255
    .end local v3    # "alarm":Lcom/android/server/alarm/Alarm;
    goto :goto_24

    .line 257
    :cond_46
    :goto_46
    iget-object v3, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_59

    .line 258
    iget-object v3, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/alarm/Alarm;

    invoke-direct {p0, v2}, Lcom/mediatek/server/MtkAlarmManagerService;->resetPoweroffAlarm(Lcom/android/server/alarm/Alarm;)V

    .line 260
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/alarm/Alarm;>;"
    :cond_59
    monitor-exit v0

    .line 261
    return-void

    .line 260
    :catchall_5b
    move-exception v1

    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_3 .. :try_end_5d} :catchall_5b

    throw v1
.end method


# virtual methods
.method public cancelPoweroffAlarmImpl(Ljava/lang/String;)V
    .registers 11
    .param p1, "name"    # Ljava/lang/String;

    .line 361
    sget-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v0, :cond_1c

    .line 362
    const-string v0, "AlarmManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remove power off alarm pacakge name "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :cond_1c
    iget-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPowerOffAlarmLock:Ljava/lang/Object;

    monitor-enter v0

    .line 367
    :try_start_1f
    invoke-direct {p0, p1}, Lcom/mediatek/server/MtkAlarmManagerService;->removePoweroffAlarmLocked(Ljava/lang/String;)V

    .line 370
    iget-wide v1, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_44

    iget-wide v1, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-eqz v1, :cond_44

    .line 371
    const-string v1, "com.android.deskclock"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    .line 372
    iget-wide v2, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x7

    invoke-static/range {v2 .. v8}, Lcom/mediatek/server/MtkAlarmManagerService;->set(JIJJ)I

    .line 375
    :cond_44
    iget-object v1, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_58

    .line 376
    iget-object v1, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/alarm/Alarm;

    invoke-direct {p0, v1}, Lcom/mediatek/server/MtkAlarmManagerService;->resetPoweroffAlarm(Lcom/android/server/alarm/Alarm;)V

    .line 378
    :cond_58
    monitor-exit v0

    .line 379
    return-void

    .line 378
    :catchall_5a
    move-exception v1

    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_1f .. :try_end_5c} :catchall_5a

    throw v1
.end method

.method protected configLogTag(Ljava/io/PrintWriter;[Ljava/lang/String;I)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I

    .line 385
    array-length v0, p2

    const-string v1, "  Invalid argument!"

    if-lt p3, v0, :cond_9

    .line 386
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_38

    .line 388
    :cond_9
    const-string v0, "on"

    aget-object v2, p2, p3

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 389
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->localLOGV:Z

    .line 390
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_BATCH:Z

    .line 391
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    .line 392
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_WAKELOCK:Z

    .line 393
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_STANDBY:Z

    goto :goto_38

    .line 394
    :cond_1f
    const-string v0, "off"

    aget-object v2, p2, p3

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 395
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->localLOGV:Z

    .line 396
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_BATCH:Z

    .line 397
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    .line 398
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_WAKELOCK:Z

    .line 399
    sput-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_STANDBY:Z

    goto :goto_38

    .line 401
    :cond_35
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 404
    :goto_38
    return-void
.end method

.method protected dumpWithargs(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;

    .line 409
    const/4 v0, 0x0

    .line 410
    .local v0, "opti":I
    :goto_1
    array-length v1, p2

    if-ge v0, v1, :cond_59

    .line 411
    aget-object v1, p2, v0

    .line 412
    .local v1, "opt":Ljava/lang/String;
    if-eqz v1, :cond_59

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_59

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2d

    if-eq v2, v3, :cond_18

    .line 413
    goto :goto_59

    .line 415
    :cond_18
    add-int/lit8 v0, v0, 0x1

    .line 416
    const-string v2, "-h"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 417
    const-string v2, "alarm manager dump options:"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 418
    const-string v2, "  log  [on/off]"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 419
    const-string v2, "  Example:"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 420
    const-string v2, "  $adb shell dumpsys alarm log on"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 421
    const-string v2, "  $adb shell dumpsys alarm log off"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 422
    return-void

    .line 424
    :cond_3c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown argument: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; use -h for help"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 426
    .end local v1    # "opt":Ljava/lang/String;
    goto :goto_1

    .line 428
    :cond_59
    :goto_59
    array-length v1, p2

    if-ge v0, v1, :cond_6c

    .line 429
    aget-object v1, p2, v0

    .line 430
    .local v1, "cmd":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    .line 431
    const-string v2, "log"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6c

    .line 432
    invoke-virtual {p0, p1, p2, v0}, Lcom/mediatek/server/MtkAlarmManagerService;->configLogTag(Ljava/io/PrintWriter;[Ljava/lang/String;I)V

    .line 433
    return-void

    .line 437
    .end local v1    # "cmd":Ljava/lang/String;
    :cond_6c
    return-void
.end method

.method protected isPowerOffAlarmType(I)Z
    .registers 3
    .param p1, "type"    # I

    .line 156
    const/4 v0, 0x7

    if-eq p1, v0, :cond_5

    .line 157
    const/4 v0, 0x0

    return v0

    .line 159
    :cond_5
    const/4 v0, 0x1

    return v0
.end method

.method public onStart()V
    .registers 3

    .line 146
    invoke-super {p0}, Lcom/android/server/alarm/AlarmManagerService;->onStart()V

    .line 147
    iget-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mInjector:Lcom/android/server/alarm/AlarmManagerService$Injector;

    if-eqz v0, :cond_f

    .line 148
    iget-object v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mInjector:Lcom/android/server/alarm/AlarmManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/alarm/AlarmManagerService$Injector;->getNativeData()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    .line 150
    :cond_f
    return-void
.end method

.method protected schedulePoweroffAlarm(IJJLandroid/app/PendingIntent;Landroid/app/IAlarmListener;Ljava/lang/String;Landroid/os/WorkSource;Landroid/app/AlarmManager$AlarmClockInfo;Ljava/lang/String;)Z
    .registers 41
    .param p1, "type"    # I
    .param p2, "triggerAtTime"    # J
    .param p4, "interval"    # J
    .param p6, "operation"    # Landroid/app/PendingIntent;
    .param p7, "directReceiver"    # Landroid/app/IAlarmListener;
    .param p8, "listenerTag"    # Ljava/lang/String;
    .param p9, "workSource"    # Landroid/os/WorkSource;
    .param p10, "alarmClock"    # Landroid/app/AlarmManager$AlarmClockInfo;
    .param p11, "callingPackage"    # Ljava/lang/String;

    .line 170
    move-object/from16 v1, p0

    const/4 v0, 0x7

    move/from16 v15, p1

    if-ne v15, v0, :cond_f2

    .line 171
    iget-wide v2, v1, Lcom/mediatek/server/MtkAlarmManagerService;->mNativeData:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    const/4 v14, 0x0

    if-nez v0, :cond_18

    .line 172
    const-string v0, "AlarmManager"

    const-string v2, "alarm driver not open ,return!"

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    return v14

    .line 176
    :cond_18
    sget-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v0, :cond_38

    .line 177
    const-string v0, "AlarmManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "alarm set type 7 , package name "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {p6 .. p6}, Landroid/app/PendingIntent;->getTargetPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    :cond_38
    invoke-virtual/range {p6 .. p6}, Landroid/app/PendingIntent;->getTargetPackage()Ljava/lang/String;

    move-result-object v22

    .line 182
    .local v22, "packageName":Ljava/lang/String;
    const/16 v23, 0x0

    .line 183
    .local v23, "setPackageName":Ljava/lang/String;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 184
    .local v12, "nowTime":J
    const-wide/32 v2, 0x249f0

    sub-long v10, p2, v2

    .line 186
    .end local p2    # "triggerAtTime":J
    .local v10, "triggerAtTime":J
    cmp-long v0, v10, v12

    if-gez v0, :cond_72

    .line 188
    sget-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v0, :cond_71

    .line 189
    const-string v0, "AlarmManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PowerOff alarm set time is wrong! nowTime = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ; triggerAtTime = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    :cond_71
    return v14

    .line 196
    :cond_72
    sget-boolean v0, Lcom/mediatek/server/MtkAlarmManagerService;->DEBUG_ALARM_CLOCK:Z

    if-eqz v0, :cond_98

    .line 197
    const-string v0, "AlarmManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PowerOff alarm TriggerTime = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " now = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    :cond_98
    iget-object v4, v1, Lcom/mediatek/server/MtkAlarmManagerService;->mPowerOffAlarmLock:Ljava/lang/Object;

    monitor-enter v4

    .line 201
    :try_start_9b
    invoke-virtual/range {p6 .. p6}, Landroid/app/PendingIntent;->getTargetPackage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/server/MtkAlarmManagerService;->removePoweroffAlarmLocked(Ljava/lang/String;)V

    .line 202
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v18

    .line 203
    .local v18, "poweroffAlarmUserId":I
    new-instance v0, Lcom/android/server/alarm/Alarm;
    :try_end_a8
    .catchall {:try_start_9b .. :try_end_a8} :catchall_e7

    const/16 v20, 0x0

    const/16 v21, -0x1

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const/16 v16, 0x0

    move-object v2, v0

    move/from16 v3, p1

    move-object/from16 v24, v4

    move-wide v4, v10

    move-wide/from16 v25, v10

    .end local v10    # "triggerAtTime":J
    .local v25, "triggerAtTime":J
    move-wide/from16 v10, p4

    move-wide/from16 v27, v12

    .end local v12    # "nowTime":J
    .local v27, "nowTime":J
    move-object/from16 v12, p6

    move-object/from16 v13, p7

    move-object/from16 v14, p8

    move-object/from16 v15, p9

    move-object/from16 v17, p10

    move-object/from16 v19, p11

    :try_start_ca
    invoke-direct/range {v2 .. v21}, Lcom/android/server/alarm/Alarm;-><init>(IJJJJLandroid/app/PendingIntent;Landroid/app/IAlarmListener;Ljava/lang/String;Landroid/os/WorkSource;ILandroid/app/AlarmManager$AlarmClockInfo;ILjava/lang/String;Landroid/os/Bundle;I)V

    .line 207
    .local v0, "alarm":Lcom/android/server/alarm/Alarm;
    invoke-direct {v1, v0}, Lcom/mediatek/server/MtkAlarmManagerService;->addPoweroffAlarmLocked(Lcom/android/server/alarm/Alarm;)I

    .line 208
    iget-object v2, v1, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_e4

    .line 209
    iget-object v2, v1, Lcom/mediatek/server/MtkAlarmManagerService;->mPoweroffAlarms:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/alarm/Alarm;

    invoke-direct {v1, v2}, Lcom/mediatek/server/MtkAlarmManagerService;->resetPoweroffAlarm(Lcom/android/server/alarm/Alarm;)V

    .line 211
    .end local v0    # "alarm":Lcom/android/server/alarm/Alarm;
    .end local v18    # "poweroffAlarmUserId":I
    :cond_e4
    monitor-exit v24

    .line 212
    const/4 v0, 0x0

    .end local p1    # "type":I
    .local v0, "type":I
    goto :goto_f6

    .line 211
    .end local v0    # "type":I
    .end local v25    # "triggerAtTime":J
    .end local v27    # "nowTime":J
    .restart local v10    # "triggerAtTime":J
    .restart local v12    # "nowTime":J
    .restart local p1    # "type":I
    :catchall_e7
    move-exception v0

    move-object/from16 v24, v4

    move-wide/from16 v25, v10

    move-wide/from16 v27, v12

    .end local v10    # "triggerAtTime":J
    .end local v12    # "nowTime":J
    .restart local v25    # "triggerAtTime":J
    .restart local v27    # "nowTime":J
    :goto_ee
    monitor-exit v24
    :try_end_ef
    .catchall {:try_start_ca .. :try_end_ef} :catchall_f0

    throw v0

    :catchall_f0
    move-exception v0

    goto :goto_ee

    .line 170
    .end local v22    # "packageName":Ljava/lang/String;
    .end local v23    # "setPackageName":Ljava/lang/String;
    .end local v25    # "triggerAtTime":J
    .end local v27    # "nowTime":J
    .restart local p2    # "triggerAtTime":J
    :cond_f2
    move/from16 v0, p1

    move-wide/from16 v25, p2

    .line 215
    .end local p1    # "type":I
    .end local p2    # "triggerAtTime":J
    .restart local v0    # "type":I
    .restart local v25    # "triggerAtTime":J
    :goto_f6
    const/4 v2, 0x1

    return v2
.end method

.method protected updatePoweroffAlarmtoNowRtc()V
    .registers 3

    .line 221
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 222
    .local v0, "nowRTC":J
    invoke-direct {p0, v0, v1}, Lcom/mediatek/server/MtkAlarmManagerService;->updatePoweroffAlarm(J)V

    .line 223
    return-void
.end method
