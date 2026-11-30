.class public Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;
.super Ljava/lang/Object;
.source "TnDeviceStorageMonitorServiceExImpl.java"

# interfaces
.implements Lcom/android/server/storage/ITnDeviceStorageMonitorServiceEx;


# static fields
.field public static final TAG:Ljava/lang/String; = "TnDeviceStorageMonitorServiceExImpl"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mLatestSend3GWarningTime:J

.field private mLatestSend500MWarningTime:J

.field private mLowStorageWarningAlwaysObserver:Landroid/database/ContentObserver;

.field private mLowStorageWarningAlwaysShow:Z

.field private mNextSend3GWarningTime:J

.field private mNextSend500MWarningTime:J


# direct methods
.method static bridge synthetic -$$Nest$fgetmLowStorageWarningAlwaysShow(Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLowStorageWarningAlwaysShow:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmLowStorageWarningAlwaysShow(Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLowStorageWarningAlwaysShow:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLowStorageWarningAlwaysShow:Z

    .line 42
    iput-object p1, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mContext:Landroid/content/Context;

    .line 43
    return-void
.end method


# virtual methods
.method public checkLowStorage(J)Z
    .registers 18
    .param p1, "usableBytes"    # J

    .line 73
    move-object v0, p0

    move-wide/from16 v1, p1

    iget-object v3, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "sys_storage_threshold_3g_bytes"

    sget-wide v5, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->MOTO_LOW_STORAGE_WARNING_3G:J

    invoke-static {v3, v4, v5, v6}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v3

    .line 74
    .local v3, "cur3G":J
    iget-object v5, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "sys_storage_threshold_500_bytes"

    sget-wide v7, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->MOTO_LOW_STORAGE_WARNING_500M:J

    invoke-static {v5, v6, v7, v8}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v5

    .line 75
    .local v5, "cur500M":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 76
    .local v7, "curTime":J
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "checkLowStorage  usableBytes="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " cur3G ="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " cur500M="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "TnDeviceStorageMonitorServiceExImpl"

    invoke-static {v10, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    cmp-long v9, v1, v5

    const-string v11, " millisecond ."

    const/4 v14, 0x0

    if-gtz v9, :cond_9c

    .line 78
    iget-wide v12, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend500MWarningTime:J

    cmp-long v12, v7, v12

    if-gez v12, :cond_7a

    .line 79
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Skip this low storage 500M warning,next time after "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v12, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend500MWarningTime:J

    sub-long/2addr v12, v7

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    return v14

    .line 82
    :cond_7a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iput-wide v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLatestSend500MWarningTime:J

    .line 83
    iget-wide v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLatestSend500MWarningTime:J

    const-wide/32 v12, 0x5265c00

    add-long/2addr v10, v12

    iput-wide v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend500MWarningTime:J

    .line 84
    iget-object v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const-string v11, "low_storage_warning_next_time_500m"

    iget-wide v12, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend500MWarningTime:J

    invoke-static {v10, v11, v12, v13}, Landroid/provider/Settings$Global;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z

    .line 86
    const-string v10, "type_500M"

    invoke-virtual {p0, v10}, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->updateBroadCastsForMoto(Ljava/lang/String;)V

    .line 87
    const/4 v9, 0x1

    return v9

    .line 88
    :cond_9c
    cmp-long v12, v1, v3

    if-gtz v12, :cond_f0

    .line 89
    iget-boolean v12, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLowStorageWarningAlwaysShow:Z

    if-nez v12, :cond_aa

    .line 90
    const-string v9, "Skip this low storage 3G warning,don\'t show again. "

    invoke-static {v10, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    return v14

    .line 93
    :cond_aa
    iget-wide v12, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend3GWarningTime:J

    cmp-long v12, v7, v12

    if-gez v12, :cond_ce

    .line 94
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Skip this low storage 3G warning,next time after "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v12, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend3GWarningTime:J

    sub-long/2addr v12, v7

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    return v14

    .line 97
    :cond_ce
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iput-wide v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLatestSend3GWarningTime:J

    .line 98
    iget-wide v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLatestSend3GWarningTime:J

    const-wide/32 v12, 0x5265c00

    add-long/2addr v10, v12

    iput-wide v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend3GWarningTime:J

    .line 99
    iget-object v10, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const-string v11, "low_storage_warning_next_time_3g"

    iget-wide v12, v0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend3GWarningTime:J

    invoke-static {v10, v11, v12, v13}, Landroid/provider/Settings$Global;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z

    .line 102
    const-string v10, "type_3G"

    invoke-virtual {p0, v10}, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->updateBroadCastsForMoto(Ljava/lang/String;)V

    .line 103
    const/4 v9, 0x1

    return v9

    .line 107
    :cond_f0
    return v14
.end method

.method public initContentObserver(Landroid/content/Context;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;

    .line 47
    iget-object v0, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 48
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    const-string v1, "low_storage_warning_next_time_3g"

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend3GWarningTime:J

    .line 50
    const-string v1, "low_storage_warning_next_time_500m"

    invoke-static {v0, v1, v2, v3}, Landroid/provider/Settings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mNextSend500MWarningTime:J

    .line 53
    const-string v1, "low_storage_warning_always_status"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_23

    const/4 v3, 0x1

    goto :goto_24

    :cond_23
    move v3, v2

    :goto_24
    iput-boolean v3, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLowStorageWarningAlwaysShow:Z

    .line 56
    new-instance v3, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4, v0}, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl$1;-><init>(Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    iput-object v3, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLowStorageWarningAlwaysObserver:Landroid/database/ContentObserver;

    .line 65
    nop

    .line 66
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mLowStorageWarningAlwaysObserver:Landroid/database/ContentObserver;

    .line 65
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 70
    return-void
.end method

.method public updateBroadCastsForMoto(Ljava/lang/String;)V
    .registers 5
    .param p1, "lowStorageType"    # Ljava/lang/String;

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "show low storage for  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnDeviceStorageMonitorServiceExImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    new-instance v0, Landroid/content/Intent;

    const-string v1, "journey.intent.action.DEVICE_STORAGE_ESPECIALLY_LOW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 113
    const/high16 v1, 0x5200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 116
    .local v0, "especiallylowIntent":Landroid/content/Intent;
    const-string v1, "low_storage_warning_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    iget-object v1, p0, Lcom/android/server/storage/TnDeviceStorageMonitorServiceExImpl;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 118
    return-void
.end method
