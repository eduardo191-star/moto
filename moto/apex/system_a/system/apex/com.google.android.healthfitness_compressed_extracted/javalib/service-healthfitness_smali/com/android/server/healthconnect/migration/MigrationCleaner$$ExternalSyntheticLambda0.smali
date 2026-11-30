.class public final synthetic Lcom/android/server/healthconnect/migration/MigrationCleaner$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/migration/MigrationStateManager$StateChangedListener;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/migration/MigrationCleaner;


# virtual methods
.method public final onChanged(I)V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationCleaner$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/migration/MigrationCleaner;

    .line 2
    .line 3
    const/4 v0, 0x5

    .line 4
    if-ne p1, v0, :cond_22

    .line 5
    .line 6
    const-string p1, "MigrationCleaner"

    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/MigrationCleaner;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 9
    .line 10
    :try_start_9
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/MigrationCleaner;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_e} :catch_f

    .line 13
    .line 14
    .line 15
    goto :goto_15

    .line 16
    :catch_f
    move-exception v1

    .line 17
    const-string v2, "Error clearing MigrationEntityHelper"

    .line 18
    .line 19
    invoke-static {p1, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    :goto_15
    :try_start_15
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationCleaner;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 23
    .line 24
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_1a} :catch_1b

    .line 25
    .line 26
    .line 27
    goto :goto_21

    .line 28
    :catch_1b
    move-exception p0

    .line 29
    const-string v0, "Error clearing PriorityMigrationHelper"

    .line 30
    .line 31
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 32
    .line 33
    .line 34
    :goto_21
    return-void

    .line 35
    :cond_22
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    return-void
.end method
