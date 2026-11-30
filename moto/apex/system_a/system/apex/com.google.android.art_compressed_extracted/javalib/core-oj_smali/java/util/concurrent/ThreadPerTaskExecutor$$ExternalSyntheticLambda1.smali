.class public final synthetic Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/concurrent/Callable;

.field public final synthetic blacklist f$1:Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/concurrent/Callable;Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/Callable;

    iput-object p2, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/Callable;

    iget-object v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->lambda$invokeAny$0(Ljava/util/concurrent/Callable;Ljava/util/concurrent/ThreadPerTaskExecutor$AnyResultHolder;)V

    return-void
.end method
