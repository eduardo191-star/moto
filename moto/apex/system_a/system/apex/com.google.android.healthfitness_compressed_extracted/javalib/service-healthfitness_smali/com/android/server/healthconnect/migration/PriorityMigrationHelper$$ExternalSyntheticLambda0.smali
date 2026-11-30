.class public final synthetic Lcom/android/server/healthconnect/migration/PriorityMigrationHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Integer;

    .line 4
    .line 5
    check-cast p2, Ljava/util/List;

    .line 6
    .line 7
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_46

    .line 12
    .line 13
    new-instance v0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 16
    .line 17
    .line 18
    new-instance v1, Landroid/content/ContentValues;

    .line 19
    .line 20
    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 21
    .line 22
    .line 23
    const-string v2, "category"

    .line 24
    .line 25
    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 26
    .line 27
    .line 28
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    new-instance p2, Lcom/android/server/healthconnect/storage/utils/StorageUtils$$ExternalSyntheticLambda2;

    .line 33
    .line 34
    const/4 v2, 0x1

    .line 35
    invoke-direct {p2, v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils$$ExternalSyntheticLambda2;-><init>(I)V

    .line 36
    .line 37
    .line 38
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    const-string p2, ","

    .line 43
    .line 44
    invoke-static {p2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    check-cast p1, Ljava/lang/String;

    .line 53
    .line 54
    const-string p2, "priority_order"

    .line 55
    .line 56
    invoke-virtual {v1, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    sget-object p1, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->UNIQUE_COLUMN_INFO:Ljava/util/List;

    .line 60
    .line 61
    const-string p2, "pre_migration_category_priority_table"

    .line 62
    .line 63
    invoke-direct {v0, p2, v1, p1}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 64
    .line 65
    .line 66
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 67
    .line 68
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 69
    .line 70
    .line 71
    :cond_46
    return-void
.end method
