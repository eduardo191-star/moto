.class Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$1;
.super Lcom/android/permission/jarjar/com/android/internal/infra/IAndroidFuture$Stub;
.source "AndroidFuture.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->writeToParcel(Landroid/os/Parcel;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;


# direct methods
.method constructor <init>(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V
    .registers 2

    .line 528
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$1;->this$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-direct {p0}, Lcom/android/permission/jarjar/com/android/internal/infra/IAndroidFuture$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public complete(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V
    .registers 5

    .line 533
    :try_start_0
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$1;->this$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-virtual {p1}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_16

    :catchall_b
    move-exception v0

    .line 535
    iget-object v1, p0, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$1;->this$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-virtual {v1, v0}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->unwrapExecutionException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    move-result v0

    :goto_16
    if-nez v0, :cond_37

    .line 538
    invoke-static {}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Remote result "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " ignored, as local future is already completed: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$1;->this$0:Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_37
    return-void
.end method
