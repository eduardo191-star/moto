.class Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$RunnableTask;
.super Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;
.source "RealtimeScheduler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RunnableTask"
.end annotation


# instance fields
.field private final mRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;J)V
    .registers 4

    .line 145
    invoke-direct {p0, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$Task;-><init>(J)V

    .line 146
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$RunnableTask;->mRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public post(Landroid/os/Handler;)V
    .registers 2

    .line 156
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/RealtimeScheduler$RunnableTask;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
