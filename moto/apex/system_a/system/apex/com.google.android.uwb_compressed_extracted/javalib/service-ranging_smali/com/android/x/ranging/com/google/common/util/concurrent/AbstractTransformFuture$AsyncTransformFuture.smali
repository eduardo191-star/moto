.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$AsyncTransformFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;
.source "AbstractTransformFuture.java"


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;)V
    .registers 3

    .line 222
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method doTransform(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 3

    .line 229
    invoke-interface {p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;->apply(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    .line 230
    const-string p2, "AsyncFunction.apply returned null instead of a Future. Did you mean to return immediateFuture(null)? %s"

    invoke-static {p0, p2, p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method bridge synthetic doTransform(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 216
    check-cast p1, Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$AsyncTransformFuture;->doTransform(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method setResult(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)V
    .registers 2

    .line 240
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setFuture(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Z

    return-void
.end method

.method bridge synthetic setResult(Ljava/lang/Object;)V
    .registers 2

    .line 216
    check-cast p1, Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$AsyncTransformFuture;->setResult(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)V

    return-void
.end method
