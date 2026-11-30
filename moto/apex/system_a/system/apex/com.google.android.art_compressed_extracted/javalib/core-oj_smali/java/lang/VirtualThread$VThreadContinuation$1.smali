.class Ljava/lang/VirtualThread$VThreadContinuation$1;
.super Ljava/lang/Object;
.source "VirtualThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/lang/VirtualThread$VThreadContinuation;->wrap(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)Ldalvik/system/VirtualThreadContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist val$task:Ljava/lang/Runnable;

.field final synthetic blacklist val$vthread:Ljava/lang/VirtualThread;


# direct methods
.method constructor blacklist <init>(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Ljava/lang/VirtualThread$VThreadContinuation$1;->val$vthread:Ljava/lang/VirtualThread;

    iput-object p2, p0, Ljava/lang/VirtualThread$VThreadContinuation$1;->val$task:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 3
    .annotation runtime Ljdk/internal/vm/annotation/Hidden;
    .end annotation

    .line 233
    iget-object v0, p0, Ljava/lang/VirtualThread$VThreadContinuation$1;->val$vthread:Ljava/lang/VirtualThread;

    iget-object v1, p0, Ljava/lang/VirtualThread$VThreadContinuation$1;->val$task:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Ljava/lang/VirtualThread;->-$$Nest$mrun(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)V

    .line 234
    return-void
.end method
