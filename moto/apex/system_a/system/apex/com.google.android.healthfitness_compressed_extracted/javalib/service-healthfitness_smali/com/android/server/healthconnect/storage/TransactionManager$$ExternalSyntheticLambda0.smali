.class public final synthetic Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/storage/TransactionManager;

.field public synthetic f$1:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_30

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 9
    .line 10
    check-cast p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 11
    .line 12
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrIgnoreOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :pswitch_12
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 22
    .line 23
    check-cast p1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrReplaceOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_1f
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 33
    .line 34
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/TransactionManager$$ExternalSyntheticLambda0;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 35
    .line 36
    check-cast p1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 37
    .line 38
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getDeleteCommand()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    invoke-virtual {p0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_1f
        :pswitch_12
    .end packed-switch
.end method
