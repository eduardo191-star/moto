.class public final synthetic Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance$$ExternalSyntheticLambda2;->f$0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_42

    .line 6
    .line 7
    .line 8
    check-cast p0, Ljava/lang/Runnable;

    .line 9
    .line 10
    :try_start_9
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_c} :catch_d

    .line 11
    .line 12
    .line 13
    goto :goto_15

    .line 14
    :catch_d
    move-exception p0

    .line 15
    const-string v0, "AppSearchAppOpenEventIn"

    .line 16
    .line 17
    const-string v1, "executeOnSingleThreadedExecutor failed"

    .line 18
    .line 19
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    :goto_15
    return-void

    .line 23
    :pswitch_16
    check-cast p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;

    .line 24
    .line 25
    const-string v0, "AppSearchAppOpenEventIn"

    .line 26
    .line 27
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerSettings;

    .line 28
    .line 29
    :try_start_1c
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mDataDir:Ljava/io/File;

    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :try_end_21
    .catch Ljava/lang/SecurityException; {:try_start_1c .. :try_end_21} :catch_3b

    .line 32
    .line 33
    .line 34
    :try_start_21
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 35
    .line 36
    invoke-virtual {p0, v1}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->loadInto(Lcom/android/server/appsearch/indexer/BaseSettings;)V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_26} :catch_27

    .line 37
    .line 38
    .line 39
    goto :goto_41

    .line 40
    :catch_27
    move-exception p0

    .line 41
    instance-of v2, p0, Ljava/io/FileNotFoundException;

    .line 42
    .line 43
    if-nez v2, :cond_31

    .line 44
    .line 45
    const-string v2, "Failed to load settings from disk"

    .line 46
    .line 47
    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    :cond_31
    const-wide/16 v2, 0x0

    .line 51
    .line 52
    iput-wide v2, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 53
    .line 54
    iput-wide v2, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastAttemptedUpdateTimestampMillis:J

    .line 55
    .line 56
    const/4 p0, 0x0

    .line 57
    iput p0, v1, Lcom/android/server/appsearch/indexer/BaseSettings;->mIndexerForceUpdateEmergencyCounter:I

    .line 58
    .line 59
    goto :goto_41

    .line 60
    :catch_3b
    move-exception p0

    .line 61
    const-string v1, "Failed to create settings directory on disk."

    .line 62
    .line 63
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    .line 65
    .line 66
    :goto_41
    return-void

    .line 67
    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_16
    .end packed-switch
.end method
