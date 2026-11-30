.class Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$1;
.super Ljava/lang/Object;
.source "UwbAdapter.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;


# instance fields
.field final synthetic this$1:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;)V
    .registers 2

    .line 530
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$1;->this$1:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .registers 4

    .line 542
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "startRanging failed "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 543
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$1;->this$1:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/uwb/UwbAdapter;I)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .registers 5

    .line 533
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_2a

    .line 534
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startRainging failed with status "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$1;->this$1:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->convertStatus(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/uwb/UwbAdapter;I)V

    .line 537
    :cond_2a
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "startRanging succeeded."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 530
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$1;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
