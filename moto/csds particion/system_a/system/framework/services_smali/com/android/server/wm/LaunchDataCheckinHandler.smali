.class public Lcom/android/server/wm/LaunchDataCheckinHandler;
.super Ljava/lang/Object;
.source "LaunchDataCheckinHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;,
        Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchUploadReceiver;
    }
.end annotation


# static fields
.field private static final CHECKIN_ID:Ljava/lang/String; = "APPLAUNCH"

.field private static final CHECKIN_TAG:Ljava/lang/String; = "ODM_APP_STATS"

.field private static final CHECKIN_VERSION:Ljava/lang/String; = "3.0"

.field private static final DB_NAME:Ljava/lang/String; = "/data/system/launch_data.db"

.field private static final DEBUG:Z

.field private static final MAX_APPS_COUNT:I = 0xa

.field private static final MAX_COUNT:I = 0x1869f

.field private static final MAX_COUNT_FOR_ONE_CATEGORY:I = 0x270f

.field private static final MAX_TIME_VALUE:D = 999999.0

.field private static final MAX_TIME_VALUE_MIN:D = 9999.0

.field private static final REQUEST_CODE:I = 0x3e9

.field private static final TAG:Ljava/lang/String; = "LaunchDataCheckinHandler"

.field private static final UPLOAD_ACTION:Ljava/lang/String; = "com.android.server.am.LAUNCH_UPLOAD_ACTION"

.field private static final UPLOAD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private static final VERSION:I = 0x7

.field private static volatile instance:Lcom/android/server/wm/LaunchDataCheckinHandler;


# instance fields
.field private mAlarmManager:Landroid/app/AlarmManager;

.field private final mContext:Landroid/content/Context;

.field private final mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

.field private mReceiverRegistered:Z

.field private mUploadPendingIntent:Landroid/app/PendingIntent;


# direct methods
.method public static synthetic $r8$lambda$jAwzBiLOu0zqNALUhGIbqd5hcWU(Lcom/android/server/wm/LaunchDataCheckinHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->lambda$handleUpload$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUpload(Lcom/android/server/wm/LaunchDataCheckinHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->handleUpload()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 32
    const-string v0, "LaunchDataCheckinHandler"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/wm/LaunchDataCheckinHandler;->DEBUG:Z

    .line 46
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/LaunchDataCheckinHandler;->UPLOAD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mReceiverRegistered:Z

    .line 56
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->ensureDbDirExists()V

    .line 57
    if-eqz p1, :cond_15

    .line 60
    iput-object p1, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mContext:Landroid/content/Context;

    .line 61
    new-instance v0, Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-direct {v0, p1}, Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    .line 62
    return-void

    .line 58
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Context cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private computePreviousDayMidnight()J
    .registers 4

    .line 199
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 200
    .local v0, "cal":Ljava/util/Calendar;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 201
    const/16 v1, 0xb

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 202
    const/16 v1, 0xc

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 203
    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 204
    const/16 v1, 0xe

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 205
    const/4 v1, 0x6

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 206
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    return-wide v1
.end method

.method private doDailyUpload()V
    .registers 13

    .line 130
    const-string v0, "Failed to delete uploaded data: "

    const-string v1, "Cleared launch_info table after successful upload"

    const-string v2, "DELETE FROM launch_info"

    const-string v3, "LaunchDataCheckinHandler"

    const/4 v4, 0x0

    .line 131
    .local v4, "uploadSuccess":Z
    const/4 v5, 0x0

    .line 134
    .local v5, "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_a
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->purgeBeforeToday()V

    .line 137
    iget-object v6, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6

    move-object v5, v6

    .line 140
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->queryTop10Packages()Ljava/util/List;

    move-result-object v6

    .line 141
    .local v6, "top10Pkgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_83

    .line 142
    const-string v7, "No launch records to upload"

    invoke-static {v3, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_23} :catch_80
    .catchall {:try_start_a .. :try_end_23} :catchall_7d

    .line 143
    const/4 v4, 0x1

    .line 165
    if-eqz v4, :cond_6e

    .line 166
    const/4 v7, 0x0

    .line 168
    .local v7, "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_27
    iget-object v8, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v8}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v8

    move-object v7, v8

    .line 169
    invoke-virtual {v7, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 170
    invoke-static {v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_34} :catch_40
    .catchall {:try_start_27 .. :try_end_34} :catchall_3e

    .line 174
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 175
    :goto_3a
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_6e

    .line 174
    :catchall_3e
    move-exception v0

    goto :goto_62

    .line 171
    :catch_40
    move-exception v1

    nop

    .line 172
    .local v1, "e":Ljava/lang/Exception;
    :try_start_42
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_58
    .catchall {:try_start_42 .. :try_end_58} :catchall_3e

    .line 174
    nop

    .end local v1    # "e":Ljava/lang/Exception;
    if-eqz v7, :cond_6e

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 175
    goto :goto_3a

    .line 174
    :goto_62
    if-eqz v7, :cond_6d

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 175
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 177
    :cond_6d
    throw v0

    .line 181
    .end local v7    # "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :cond_6e
    :goto_6e
    if-eqz v5, :cond_79

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_79

    .line 182
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 186
    :cond_79
    invoke-virtual {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->scheduleMidnightUpload()V

    .line 144
    return-void

    .line 165
    .end local v6    # "top10Pkgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_7d
    move-exception v6

    goto/16 :goto_18a

    .line 161
    :catch_80
    move-exception v6

    goto/16 :goto_11c

    .line 148
    .restart local v6    # "top10Pkgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_83
    :try_start_83
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_87
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 149
    .local v8, "pkg":Ljava/lang/String;
    new-instance v9, Lcom/android/server/wm/ComponentLaunchStats;

    invoke-direct {v9, v8}, Lcom/android/server/wm/ComponentLaunchStats;-><init>(Ljava/lang/String;)V

    .line 152
    .local v9, "stats":Lcom/android/server/wm/ComponentLaunchStats;
    invoke-virtual {v9, v5}, Lcom/android/server/wm/ComponentLaunchStats;->computeStats(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-direct {p0, v10, v11, v8, v9}, Lcom/android/server/wm/LaunchDataCheckinHandler;->sendStatsPackage(JLjava/lang/String;Lcom/android/server/wm/ComponentLaunchStats;)V

    .line 156
    .end local v8    # "pkg":Ljava/lang/String;
    .end local v9    # "stats":Lcom/android/server/wm/ComponentLaunchStats;
    goto :goto_87

    .line 158
    :cond_a3
    const/4 v4, 0x1

    .line 159
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Successfully uploaded stats for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " packages"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_c1} :catch_80
    .catchall {:try_start_83 .. :try_end_c1} :catchall_7d

    .line 165
    nop

    .end local v6    # "top10Pkgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v4, :cond_10c

    .line 166
    const/4 v6, 0x0

    .line 168
    .local v6, "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_c5
    iget-object v7, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    move-object v6, v7

    .line 169
    invoke-virtual {v6, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 170
    invoke-static {v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_c5 .. :try_end_d2} :catch_de
    .catchall {:try_start_c5 .. :try_end_d2} :catchall_dc

    .line 174
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 175
    :goto_d8
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_10c

    .line 174
    :catchall_dc
    move-exception v0

    goto :goto_100

    .line 171
    :catch_de
    move-exception v1

    nop

    .line 172
    .restart local v1    # "e":Ljava/lang/Exception;
    :try_start_e0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_f6
    .catchall {:try_start_e0 .. :try_end_f6} :catchall_dc

    .line 174
    nop

    .end local v1    # "e":Ljava/lang/Exception;
    if-eqz v6, :cond_10c

    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_10c

    .line 175
    goto :goto_d8

    .line 174
    :goto_100
    if-eqz v6, :cond_10b

    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_10b

    .line 175
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 177
    :cond_10b
    throw v0

    .line 181
    .end local v6    # "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :cond_10c
    :goto_10c
    if-eqz v5, :cond_117

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_117

    .line 182
    :goto_114
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 186
    :cond_117
    invoke-virtual {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->scheduleMidnightUpload()V

    .line 187
    goto/16 :goto_189

    .line 161
    :goto_11c
    nop

    .line 162
    .local v6, "e":Ljava/lang/Exception;
    :try_start_11d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Critical error during daily upload: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_135
    .catchall {:try_start_11d .. :try_end_135} :catchall_7d

    .line 165
    nop

    .end local v6    # "e":Ljava/lang/Exception;
    if-eqz v4, :cond_180

    .line 166
    const/4 v6, 0x0

    .line 168
    .local v6, "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_139
    iget-object v7, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    move-object v6, v7

    .line 169
    invoke-virtual {v6, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 170
    invoke-static {v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_146
    .catch Ljava/lang/Exception; {:try_start_139 .. :try_end_146} :catch_152
    .catchall {:try_start_139 .. :try_end_146} :catchall_150

    .line 174
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_180

    .line 175
    :goto_14c
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_180

    .line 174
    :catchall_150
    move-exception v0

    goto :goto_174

    .line 171
    :catch_152
    move-exception v1

    nop

    .line 172
    .restart local v1    # "e":Ljava/lang/Exception;
    :try_start_154
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_16a
    .catchall {:try_start_154 .. :try_end_16a} :catchall_150

    .line 174
    nop

    .end local v1    # "e":Ljava/lang/Exception;
    if-eqz v6, :cond_180

    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_180

    .line 175
    goto :goto_14c

    .line 174
    :goto_174
    if-eqz v6, :cond_17f

    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_17f

    .line 175
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 177
    :cond_17f
    throw v0

    .line 181
    .end local v6    # "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :cond_180
    :goto_180
    if-eqz v5, :cond_117

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_117

    .line 182
    goto :goto_114

    .line 188
    :goto_189
    return-void

    .line 165
    :goto_18a
    if-eqz v4, :cond_1d4

    .line 166
    const/4 v7, 0x0

    .line 168
    .restart local v7    # "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_18d
    iget-object v8, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v8}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v8

    move-object v7, v8

    .line 169
    invoke-virtual {v7, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 170
    invoke-static {v3, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19a
    .catch Ljava/lang/Exception; {:try_start_18d .. :try_end_19a} :catch_1a6
    .catchall {:try_start_18d .. :try_end_19a} :catchall_1a4

    .line 174
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_1d4

    .line 175
    :goto_1a0
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_1d4

    .line 174
    :catchall_1a4
    move-exception v0

    goto :goto_1c8

    .line 171
    :catch_1a6
    move-exception v1

    nop

    .line 172
    .restart local v1    # "e":Ljava/lang/Exception;
    :try_start_1a8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1be
    .catchall {:try_start_1a8 .. :try_end_1be} :catchall_1a4

    .line 174
    nop

    .end local v1    # "e":Ljava/lang/Exception;
    if-eqz v7, :cond_1d4

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_1d4

    .line 175
    goto :goto_1a0

    .line 174
    :goto_1c8
    if-eqz v7, :cond_1d3

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_1d3

    .line 175
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 177
    :cond_1d3
    throw v0

    .line 181
    .end local v7    # "writableDb":Landroid/database/sqlite/SQLiteDatabase;
    :cond_1d4
    :goto_1d4
    if-eqz v5, :cond_1df

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_1df

    .line 182
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 186
    :cond_1df
    invoke-virtual {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->scheduleMidnightUpload()V

    .line 187
    throw v6
.end method

.method private ensureDbDirExists()V
    .registers 6

    .line 72
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 73
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "LaunchDataCheckinHandler"

    if-nez v1, :cond_28

    .line 74
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    .line 75
    .local v1, "created":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ensureDbDirExists: directory created = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    .end local v1    # "created":Z
    goto :goto_2d

    .line 77
    :cond_28
    const-string v1, "ensureDbDirExists: directory already exists"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    :goto_2d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Directory writable: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    return-void
.end method

.method private ensureReceiverRegistered()V
    .registers 5

    .line 85
    iget-boolean v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mReceiverRegistered:Z

    if-nez v0, :cond_20

    .line 86
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.android.server.am.LAUNCH_UPLOAD_ACTION"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 87
    .local v0, "filter":Landroid/content/IntentFilter;
    iget-object v1, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchUploadReceiver;

    invoke-direct {v2}, Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchUploadReceiver;-><init>()V

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 88
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mReceiverRegistered:Z

    .line 89
    const-string v1, "LaunchDataCheckinHandler"

    const-string v2, "LaunchUploadReceiver registered"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_20
    return-void
.end method

.method private getAlarmManager()Landroid/app/AlarmManager;
    .registers 3

    .line 104
    iget-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mAlarmManager:Landroid/app/AlarmManager;

    if-nez v0, :cond_10

    .line 105
    iget-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mContext:Landroid/content/Context;

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    iput-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mAlarmManager:Landroid/app/AlarmManager;

    .line 107
    :cond_10
    iget-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mAlarmManager:Landroid/app/AlarmManager;

    return-object v0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/android/server/wm/LaunchDataCheckinHandler;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/android/server/wm/LaunchDataCheckinHandler;

    monitor-enter v0

    .line 65
    :try_start_3
    sget-object v1, Lcom/android/server/wm/LaunchDataCheckinHandler;->instance:Lcom/android/server/wm/LaunchDataCheckinHandler;

    if-nez v1, :cond_11

    .line 66
    new-instance v1, Lcom/android/server/wm/LaunchDataCheckinHandler;

    invoke-direct {v1, p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/server/wm/LaunchDataCheckinHandler;->instance:Lcom/android/server/wm/LaunchDataCheckinHandler;

    goto :goto_11

    .line 64
    .end local p0    # "context":Landroid/content/Context;
    :catchall_f
    move-exception p0

    goto :goto_15

    .line 68
    .restart local p0    # "context":Landroid/content/Context;
    :cond_11
    :goto_11
    sget-object v1, Lcom/android/server/wm/LaunchDataCheckinHandler;->instance:Lcom/android/server/wm/LaunchDataCheckinHandler;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    monitor-exit v0

    return-object v1

    .line 64
    .end local p0    # "context":Landroid/content/Context;
    :goto_15
    monitor-exit v0

    throw p0
.end method

.method private getUploadIntent()Landroid/app/PendingIntent;
    .registers 5

    .line 94
    iget-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mUploadPendingIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_17

    .line 95
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.server.am.LAUNCH_UPLOAD_ACTION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 96
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mContext:Landroid/content/Context;

    const/16 v2, 0x3e9

    const/high16 v3, 0xc000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mUploadPendingIntent:Landroid/app/PendingIntent;

    .line 100
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_17
    iget-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mUploadPendingIntent:Landroid/app/PendingIntent;

    return-object v0
.end method

.method private handleUpload()V
    .registers 3

    .line 124
    sget-object v0, Lcom/android/server/wm/LaunchDataCheckinHandler;->UPLOAD_EXECUTOR:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/server/wm/LaunchDataCheckinHandler$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wm/LaunchDataCheckinHandler$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wm/LaunchDataCheckinHandler;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 127
    const-string v0, "LaunchDataCheckinHandler"

    const-string v1, "checkin completed."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    return-void
.end method

.method private synthetic lambda$handleUpload$0()V
    .registers 1

    .line 125
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->doDailyUpload()V

    .line 126
    return-void
.end method

.method private purgeBeforeToday()V
    .registers 7

    .line 191
    iget-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 192
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->computePreviousDayMidnight()J

    move-result-wide v1

    .line 194
    .local v1, "previousDayMidnight":J
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "launch_info"

    const-string v5, "time < ?"

    invoke-virtual {v0, v4, v5, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 195
    .local v3, "deletedRows":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Purged "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " rows before: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "LaunchDataCheckinHandler"

    invoke-static {v5, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    return-void
.end method

.method private queryTop10Packages()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 285
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 286
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 289
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v2, "SELECT package, (SUM(CASE WHEN type = \'cold\' THEN 1 ELSE 0 END) + SUM(CASE WHEN type = \'warm\' THEN 1 ELSE 0 END)) AS total FROM launch_info WHERE type IN (\'cold\', \'warm\') GROUP BY package ORDER BY total DESC LIMIT 10"

    .line 298
    .local v2, "sql":Ljava/lang/String;
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 300
    .local v3, "cursor":Landroid/database/Cursor;
    :goto_14
    :try_start_14
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_25

    .line 301
    const/4 v4, 0x0

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_22
    .catchall {:try_start_14 .. :try_end_22} :catchall_23

    goto :goto_14

    .line 304
    :catchall_23
    move-exception v4

    goto :goto_2a

    :cond_25
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 305
    nop

    .line 307
    return-object v0

    .line 304
    :goto_2a
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 305
    throw v4
.end method

.method private sendStatsPackage(JLjava/lang/String;Lcom/android/server/wm/ComponentLaunchStats;)V
    .registers 15
    .param p1, "now"    # J
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "stats"    # Lcom/android/server/wm/ComponentLaunchStats;

    .line 378
    const-string v0, "LaunchDataCheckinHandler"

    :try_start_2
    new-instance v7, Lcom/motorola/android/provider/CheckinEvent;

    const-string v2, "ODM_APP_STATS"

    const-string v3, "APPLAUNCH"

    const-string v4, "3.0"

    move-object v1, v7

    move-wide v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/motorola/android/provider/CheckinEvent;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    move-object v1, v7

    .line 380
    .local v1, "event":Lcom/motorola/android/provider/CheckinEvent;
    const-string v2, "pkg_name"

    invoke-virtual {v1, v2, p3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getColdCount()I

    move-result v2

    const v3, 0x1869f

    if-lez v2, :cond_31

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getColdCount()I

    move-result v2

    if-ge v2, v3, :cond_31

    .line 382
    const-string v2, "cold_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getColdCount()I

    move-result v4

    invoke-virtual {v1, v2, v4}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    goto :goto_31

    .line 459
    .end local v1    # "event":Lcom/motorola/android/provider/CheckinEvent;
    :catchall_2e
    move-exception v1

    goto/16 :goto_2a8

    .line 384
    .restart local v1    # "event":Lcom/motorola/android/provider/CheckinEvent;
    :cond_31
    :goto_31
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMax()I

    move-result v2

    const-wide v4, 0x412e847e00000000L    # 999999.0

    if-lez v2, :cond_4e

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMax()I

    move-result v2

    int-to-double v6, v2

    cmpg-double v2, v6, v4

    if-gez v2, :cond_4e

    .line 385
    const-string v2, "cold_max"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMax()I

    move-result v6

    invoke-virtual {v1, v2, v6}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 387
    :cond_4e
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMin()I

    move-result v2

    const-wide v6, 0x40c3878000000000L    # 9999.0

    if-lez v2, :cond_6b

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMin()I

    move-result v2

    int-to-double v8, v2

    cmpg-double v2, v8, v6

    if-gez v2, :cond_6b

    .line 388
    const-string v2, "cold_min"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMin()I

    move-result v8

    invoke-virtual {v1, v2, v8}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 390
    :cond_6b
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecCold()I

    move-result v2

    const/16 v8, 0x270f

    if-lez v2, :cond_82

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecCold()I

    move-result v2

    if-ge v2, v8, :cond_82

    .line 391
    const-string v2, "cold_1s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecCold()I

    move-result v9

    invoke-virtual {v1, v2, v9}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 393
    :cond_82
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecCold()I

    move-result v2

    if-lez v2, :cond_97

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecCold()I

    move-result v2

    if-ge v2, v8, :cond_97

    .line 394
    const-string v2, "cold_2s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecCold()I

    move-result v9

    invoke-virtual {v1, v2, v9}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 396
    :cond_97
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecCold()I

    move-result v2

    if-lez v2, :cond_ac

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecCold()I

    move-result v2

    if-ge v2, v8, :cond_ac

    .line 397
    const-string v2, "cold_3s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecCold()I

    move-result v9

    invoke-virtual {v1, v2, v9}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 399
    :cond_ac
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecCold()I

    move-result v2

    if-lez v2, :cond_c1

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecCold()I

    move-result v2

    if-ge v2, v8, :cond_c1

    .line 400
    const-string v2, "cold_4s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecCold()I

    move-result v9

    invoke-virtual {v1, v2, v9}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 402
    :cond_c1
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecCold()I

    move-result v2

    if-lez v2, :cond_d6

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecCold()I

    move-result v2

    if-ge v2, v8, :cond_d6

    .line 403
    const-string v2, "cold_5s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecCold()I

    move-result v9

    invoke-virtual {v1, v2, v9}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 405
    :cond_d6
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveCold()I

    move-result v2

    if-lez v2, :cond_eb

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveCold()I

    move-result v2

    if-ge v2, v8, :cond_eb

    .line 406
    const-string v2, "cold_mt_5s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveCold()I

    move-result v9

    invoke-virtual {v1, v2, v9}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 408
    :cond_eb
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getWarmCount()I

    move-result v2

    if-lez v2, :cond_100

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getWarmCount()I

    move-result v2

    if-ge v2, v3, :cond_100

    .line 409
    const-string v2, "warm_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getWarmCount()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 411
    :cond_100
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMax()I

    move-result v2

    if-lez v2, :cond_118

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMax()I

    move-result v2

    int-to-double v2, v2

    cmpg-double v2, v2, v4

    if-gez v2, :cond_118

    .line 412
    const-string v2, "warm_max"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMax()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 414
    :cond_118
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMin()I

    move-result v2

    if-lez v2, :cond_130

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMin()I

    move-result v2

    int-to-double v2, v2

    cmpg-double v2, v2, v6

    if-gez v2, :cond_130

    .line 415
    const-string v2, "warm_min"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMin()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 417
    :cond_130
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecHot()I

    move-result v2

    if-lez v2, :cond_145

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecHot()I

    move-result v2

    if-ge v2, v8, :cond_145

    .line 418
    const-string v2, "hot_1s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecHot()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 420
    :cond_145
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecHot()I

    move-result v2

    if-lez v2, :cond_15a

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecHot()I

    move-result v2

    if-ge v2, v8, :cond_15a

    .line 421
    const-string v2, "hot_2s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecHot()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 423
    :cond_15a
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecHot()I

    move-result v2

    if-lez v2, :cond_16f

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecHot()I

    move-result v2

    if-ge v2, v8, :cond_16f

    .line 424
    const-string v2, "hot_3s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecHot()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 426
    :cond_16f
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecHot()I

    move-result v2

    if-lez v2, :cond_184

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecHot()I

    move-result v2

    if-ge v2, v8, :cond_184

    .line 427
    const-string v2, "hot_4s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecHot()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 429
    :cond_184
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecHot()I

    move-result v2

    if-lez v2, :cond_199

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecHot()I

    move-result v2

    if-ge v2, v8, :cond_199

    .line 430
    const-string v2, "hot_5s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecHot()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 432
    :cond_199
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveHot()I

    move-result v2

    if-lez v2, :cond_1ae

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveHot()I

    move-result v2

    if-ge v2, v8, :cond_1ae

    .line 433
    const-string v2, "hot_mt_5s_n"

    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveHot()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/motorola/android/provider/CheckinEvent;->setValue(Ljava/lang/String;I)V

    .line 436
    :cond_1ae
    iget-object v2, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/motorola/android/provider/CheckinEvent;->publish(Ljava/lang/Object;)V

    .line 438
    sget-boolean v2, Lcom/android/server/wm/LaunchDataCheckinHandler;->DEBUG:Z

    if-eqz v2, :cond_2a7

    .line 439
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Sending stats for package: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", cold_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 440
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getColdCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_max = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 441
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMax()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_min = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->coldMin()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", warm_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getWarmCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", warm_max = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMax()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", warm_min = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->warmMin()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_1s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecCold()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_2s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 447
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecCold()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_3s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 448
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecCold()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_4s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 449
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecCold()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_5s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 450
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecCold()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", cold_mt_5s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveCold()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", hot_1s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getOneSecHot()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", hot_2s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getTwoSecHot()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", hot_3s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getThreeSecHot()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", hot_4s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 455
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFourSecHot()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", hot_5s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getFiveSecHot()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", hot_mt_5s_n = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
    invoke-virtual {p4}, Lcom/android/server/wm/ComponentLaunchStats;->getMoreThanFiveHot()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 439
    invoke-static {v0, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2a7
    .catchall {:try_start_2 .. :try_end_2a7} :catchall_2e

    .line 461
    .end local v1    # "event":Lcom/motorola/android/provider/CheckinEvent;
    :cond_2a7
    goto :goto_2ae

    .line 459
    :goto_2a8
    nop

    .line 460
    .local v1, "e":Ljava/lang/Throwable;
    const-string v2, "Exception posting check-in data"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 462
    .end local v1    # "e":Ljava/lang/Throwable;
    :goto_2ae
    return-void
.end method


# virtual methods
.method public recordLaunch(Ljava/lang/String;JLjava/lang/String;J)V
    .registers 11
    .param p1, "pkgName"    # Ljava/lang/String;
    .param p2, "timestamp"    # J
    .param p4, "type"    # Ljava/lang/String;
    .param p5, "durationMs"    # J

    .line 111
    if-eqz p1, :cond_a

    const-string v0, "com.motorola.launcher3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    goto :goto_32

    .line 113
    :cond_b
    iget-object v0, p0, Lcom/android/server/wm/LaunchDataCheckinHandler;->mDbHelper:Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 114
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 116
    :try_start_14
    const-string v1, "INSERT INTO launch_info (package, time, type, duration) VALUES (?, ?, ?, ?)"

    .line 117
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {p1, v2, p4, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 116
    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 118
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_28
    .catchall {:try_start_14 .. :try_end_28} :catchall_2d

    .line 120
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 121
    nop

    .line 122
    return-void

    .line 120
    :catchall_2d
    move-exception v1

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 121
    throw v1

    .line 111
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_32
    return-void
.end method

.method public scheduleMidnightUpload()V
    .registers 8

    .line 211
    const-string v0, "LaunchDataCheckinHandler"

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 212
    .local v1, "calendar":Ljava/util/Calendar;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 213
    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 214
    const/16 v2, 0xc

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 215
    const/16 v2, 0xd

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 216
    const/16 v2, 0xe

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 217
    const/4 v2, 0x6

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4}, Ljava/util/Calendar;->add(II)V

    .line 218
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    .line 220
    .local v4, "triggerAtMillis":J
    :try_start_2b
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->ensureReceiverRegistered()V

    .line 221
    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->getAlarmManager()Landroid/app/AlarmManager;

    move-result-object v2

    invoke-direct {p0}, Lcom/android/server/wm/LaunchDataCheckinHandler;->getUploadIntent()Landroid/app/PendingIntent;

    move-result-object v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 222
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Next upload scheduled via AlarmManager at: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_4d} :catch_4e

    .line 225
    goto :goto_54

    .line 223
    :catch_4e
    move-exception v2

    .line 224
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "Failed to schedule midnight upload"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_54
    return-void
.end method
