.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$TransformFuture;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;
.source "AbstractTransformFuture.java"


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Lcom/android/x/ranging/com/google/common/base/Function;)V
    .registers 3

    .line 252
    invoke-direct {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method doTransform(Lcom/android/x/ranging/com/google/common/base/Function;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 258
    invoke-interface {p1, p2}, Lcom/android/x/ranging/com/google/common/base/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method bridge synthetic doTransform(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 248
    check-cast p1, Lcom/android/x/ranging/com/google/common/base/Function;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractTransformFuture$TransformFuture;->doTransform(Lcom/android/x/ranging/com/google/common/base/Function;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method setResult(Ljava/lang/Object;)V
    .registers 2

    .line 263
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->set(Ljava/lang/Object;)Z

    return-void
.end method
