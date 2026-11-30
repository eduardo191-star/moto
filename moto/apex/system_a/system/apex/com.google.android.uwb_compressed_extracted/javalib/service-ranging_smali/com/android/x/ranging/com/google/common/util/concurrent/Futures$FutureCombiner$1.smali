.class Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner$1;
.super Ljava/lang/Object;
.source "Futures.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;

.field final synthetic val$combiner:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;Ljava/lang/Runnable;)V
    .registers 3

    .line 733
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner$1;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner;

    iput-object p2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner$1;->val$combiner:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 1

    .line 733
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner$1;->call()Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method public call()Ljava/lang/Void;
    .registers 1

    .line 737
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures$FutureCombiner$1;->val$combiner:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x0

    return-object p0
.end method
