.class public final synthetic Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public synthetic f$1:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_24

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 11
    .line 12
    iget-object v0, v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0

    .line 19
    :pswitch_12
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 24
    .line 25
    iget-object v0, v0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 26
    .line 27
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrThrowOnConflict(Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 28
    .line 29
    .line 30
    move-result-wide v0

    .line 31
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    nop

    .line 37
    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_12
    .end packed-switch
.end method
