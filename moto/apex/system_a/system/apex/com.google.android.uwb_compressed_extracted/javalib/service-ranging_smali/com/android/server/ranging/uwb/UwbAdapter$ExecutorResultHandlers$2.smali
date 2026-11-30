.class Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$2;
.super Ljava/lang/Object;
.source "UwbAdapter.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;


# instance fields
.field final synthetic this$1:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;)V
    .registers 2

    .line 547
    iput-object p1, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$2;->this$1:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .registers 4

    .line 557
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "stopRanging failed "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 559
    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$2;->this$1:Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;

    iget-object p0, p0, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers;->this$0:Lcom/android/server/ranging/uwb/UwbAdapter;

    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/uwb/UwbAdapter;I)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Integer;)V
    .registers 4

    .line 550
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1b

    .line 551
    invoke-static {}, Lcom/android/server/ranging/uwb/UwbAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stopRanging failed with status "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 547
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/uwb/UwbAdapter$ExecutorResultHandlers$2;->onSuccess(Ljava/lang/Integer;)V

    return-void
.end method
