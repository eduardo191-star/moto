.class public final synthetic Lcom/android/server/healthconnect/migration/DataMigrationManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/migration/DataMigrationManager;

.field public synthetic f$1:Ljava/util/Collection;


# virtual methods
.method public final run(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/migration/DataMigrationManager;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager$$ExternalSyntheticLambda0;->f$1:Ljava/util/Collection;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    sget-object v1, Lcom/android/server/healthconnect/migration/DataMigrationManager;->sLock:Ljava/lang/Object;

    .line 9
    .line 10
    monitor-enter v1

    .line 11
    :try_start_a
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_20

    .line 20
    .line 21
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    check-cast v2, Landroid/health/connect/migration/MigrationEntity;

    .line 26
    .line 27
    invoke-virtual {v0, p1, v2}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->migrateEntity(Landroid/database/sqlite/SQLiteDatabase;Landroid/health/connect/migration/MigrationEntity;)V

    .line 28
    .line 29
    .line 30
    goto :goto_e

    .line 31
    :catchall_1e
    move-exception p0

    .line 32
    goto :goto_22

    .line 33
    :cond_20
    monitor-exit v1

    .line 34
    return-void

    .line 35
    :goto_22
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_a .. :try_end_23} :catchall_1e

    .line 36
    throw p0
.end method
