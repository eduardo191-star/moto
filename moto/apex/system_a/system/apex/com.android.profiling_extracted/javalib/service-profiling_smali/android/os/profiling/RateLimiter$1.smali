.class Landroid/os/profiling/RateLimiter$1;
.super Ljava/lang/Object;
.source "RateLimiter.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Landroid/os/profiling/RateLimiter;


# direct methods
.method constructor <init>(Landroid/os/profiling/RateLimiter;)V
    .registers 2

    .line 244
    iput-object p1, p0, Landroid/os/profiling/RateLimiter$1;->this$0:Landroid/os/profiling/RateLimiter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 247
    iget-object v0, p0, Landroid/os/profiling/RateLimiter$1;->this$0:Landroid/os/profiling/RateLimiter;

    invoke-virtual {v0}, Landroid/os/profiling/RateLimiter;->persistToDisk()V

    .line 248
    iget-object p0, p0, Landroid/os/profiling/RateLimiter$1;->this$0:Landroid/os/profiling/RateLimiter;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/profiling/RateLimiter;->-$$Nest$fputmPersistScheduled(Landroid/os/profiling/RateLimiter;Z)V

    return-void
.end method
