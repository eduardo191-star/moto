.class Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$1;
.super Ljava/lang/Object;
.source "RttAdapter.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;


# instance fields
.field final synthetic this$1:Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;)V
    .registers 2

    .line 358
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$1;->this$1:Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .registers 4

    .line 366
    invoke-static {}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "startRanging failed "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 367
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$1;->this$1:Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/rtt/RttAdapter;I)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 358
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/rtt/RttAdapter$ExecutorResultHandlers$1;->onSuccess(Ljava/lang/Void;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Void;)V
    .registers 2

    .line 361
    invoke-static {}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "startRanging succeeded."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
