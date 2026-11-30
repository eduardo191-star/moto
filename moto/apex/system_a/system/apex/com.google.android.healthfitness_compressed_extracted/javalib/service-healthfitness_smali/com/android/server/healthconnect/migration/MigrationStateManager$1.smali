.class public final Lcom/android/server/healthconnect/migration/MigrationStateManager$1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic this$0:Lcom/android/server/healthconnect/migration/MigrationStateManager;

.field public synthetic val$context:Landroid/content/Context;


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager$1;->this$0:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mMigrationBroadcastScheduler:Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager$1;->val$context:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {v1, p0, v0}, Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;->scheduleNewJobs(Landroid/content/Context;Lcom/android/server/healthconnect/migration/MigrationStateManager;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_a
    move-exception p0

    .line 12
    const-string v0, "MigrationStateManager"

    .line 13
    .line 14
    const-string v1, "Migration broadcast schedule failed"

    .line 15
    .line 16
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    return-void
.end method
