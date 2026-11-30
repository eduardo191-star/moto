.class public Lcom/android/server/wifi/WifiThreadRunner;
.super Ljava/lang/Object;
.source "WifiThreadRunner.java"


# static fields
.field private static final RUN_WITH_SCISSORS_TIMEOUT_MILLIS:I = 0xfa0

.field private static final TAG:Ljava/lang/String; = "WifiThreadRunner"


# instance fields
.field private volatile mDispatchThread:Ljava/lang/Thread;

.field private final mHandler:Landroid/os/Handler;

.field private mTimeoutsAreErrors:Z

.field public mVerboseLoggingEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$0oUQ_-sKfNW7UQz5TgnEqH6N-4U(Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiThreadRunner;->lambda$prepareForAutoDispatch$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$qq_vEkoYJBK-bfv3yHQ6PhtIMAs(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Ljava/util/function/Supplier;)V
    .registers 2

    .line 92
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .registers 4

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mTimeoutsAreErrors:Z

    const/4 v1, 0x0

    .line 54
    iput-object v1, p0, Lcom/android/server/wifi/WifiThreadRunner;->mDispatchThread:Ljava/lang/Thread;

    .line 58
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mVerboseLoggingEnabled:Z

    .line 61
    iput-object p1, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static getScissorsTimeoutThreshold()J
    .registers 2

    .line 0
    const-wide/16 v0, 0xfa0

    return-wide v0
.end method

.method private synthetic lambda$prepareForAutoDispatch$1()V
    .registers 2

    .line 200
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mDispatchThread:Ljava/lang/Thread;

    return-void
.end method

.method private runWithScissors(Landroid/os/Handler;Ljava/lang/Runnable;JZLjava/lang/String;)Z
    .registers 10

    if-eqz p2, :cond_36

    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-ltz v0, :cond_2f

    .line 331
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_17

    .line 332
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return v2

    .line 336
    :cond_17
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mDispatchThread:Ljava/lang/Thread;

    if-ne v0, p0, :cond_23

    .line 337
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return v2

    :cond_23
    move-object p0, p2

    move-object p2, p1

    .line 341
    new-instance p1, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;-><init>(Ljava/lang/Runnable;)V

    .line 342
    invoke-virtual/range {p1 .. p6}, Lcom/android/server/wifi/WifiThreadRunner$BlockingRunnable;->postAndWait(Landroid/os/Handler;JZLjava/lang/String;)Z

    move-result p0

    return p0

    .line 328
    :cond_2f
    const-string p0, "timeout must be non-negative"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 325
    :cond_36
    const-string p0, "runnable must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public call(Ljava/util/function/Supplier;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    const/4 v0, 0x0

    .line 115
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 12

    .line 90
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 91
    iget-object v2, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, p1}, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Ljava/util/function/Supplier;)V

    const-wide/16 v4, 0xfa0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/WifiThreadRunner;->runWithScissors(Landroid/os/Handler;Ljava/lang/Runnable;JZLjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 95
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    return-object p0

    .line 97
    :cond_1a
    iget-boolean p0, v1, Lcom/android/server/wifi/WifiThreadRunner;->mVerboseLoggingEnabled:Z

    const-string p1, "WifiThreadRunner.call() timed out!"

    if-eqz p0, :cond_47

    .line 98
    new-instance p0, Ljava/lang/Throwable;

    const-string p3, "Caller thread Stack trace:"

    invoke-direct {p0, p3}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 99
    new-instance p3, Ljava/lang/Throwable;

    const-string v0, "Wifi thread Stack trace:"

    invoke-direct {p3, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 100
    iget-object v0, v1, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 101
    const-string v0, "WifiThreadRunner"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    invoke-static {v0, p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    :cond_47
    iget-boolean p0, v1, Lcom/android/server/wifi/WifiThreadRunner;->mTimeoutsAreErrors:Z

    if-nez p0, :cond_4c

    return-object p2

    .line 105
    :cond_4c
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getHandler()Landroid/os/Handler;
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public final hasCallbacks(Ljava/lang/Runnable;)Z
    .registers 2

    .line 261
    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method public post(Ljava/lang/Runnable;)Z
    .registers 3

    const/4 v0, 0x0

    .line 222
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public post(Ljava/lang/Runnable;Ljava/lang/String;)Z
    .registers 5

    .line 213
    iget-object v0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    .line 214
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "KEY_RUNNER_HANDLER_SIGNATURE"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    move-result p0

    return p0
.end method

.method public postDelayed(Ljava/lang/Runnable;JLjava/lang/String;Ljava/lang/Object;)Z
    .registers 8

    .line 239
    iget-object v0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object p1

    .line 240
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "KEY_RUNNER_HANDLER_SIGNATURE"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iput-object p5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 242
    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-result p0

    return p0
.end method

.method public prepareForAutoDispatch()V
    .registers 3

    .line 199
    iget-object v0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiThreadRunner$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiThreadRunner;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final removeCallbacks(Ljava/lang/Object;)V
    .registers 2

    .line 271
    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public final removeCallbacks(Ljava/lang/Runnable;)V
    .registers 2

    .line 251
    iget-object p0, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public run(Ljava/lang/Runnable;)Z
    .registers 3

    const/4 v0, 0x0

    .line 146
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiThreadRunner;->run(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public run(Ljava/lang/Runnable;Ljava/lang/String;)Z
    .registers 10

    .line 127
    iget-object v1, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    const-wide/16 v3, 0xfa0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v6, p2

    .line 128
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiThreadRunner;->runWithScissors(Landroid/os/Handler;Ljava/lang/Runnable;JZLjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    .line 133
    :cond_10
    new-instance p0, Ljava/lang/Throwable;

    const-string p1, "Caller thread Stack trace:"

    invoke-direct {p0, p1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 134
    const-string p1, "WifiThreadRunner"

    const-string p2, "WifiThreadRunner.run() timed out!"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 135
    iget-boolean p0, v0, Lcom/android/server/wifi/WifiThreadRunner;->mTimeoutsAreErrors:Z

    if-nez p0, :cond_24

    const/4 p0, 0x0

    return p0

    .line 136
    :cond_24
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public runAtFront(Ljava/lang/Runnable;Ljava/lang/String;)Z
    .registers 10

    .line 158
    iget-object v1, p0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    const-wide/16 v3, 0xfa0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v6, p2

    .line 159
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiThreadRunner;->runWithScissors(Landroid/os/Handler;Ljava/lang/Runnable;JZLjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    .line 164
    :cond_10
    new-instance p0, Ljava/lang/Throwable;

    const-string p1, "Caller thread Stack trace:"

    invoke-direct {p0, p1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 165
    new-instance p1, Ljava/lang/Throwable;

    const-string p2, "Wifi thread Stack trace:"

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 166
    iget-object p2, v0, Lcom/android/server/wifi/WifiThreadRunner;->mHandler:Landroid/os/Handler;

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 167
    const-string p2, "WifiThreadRunner"

    const-string v1, "WifiThreadRunner.run() timed out!"

    invoke-static {p2, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 168
    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    iget-boolean p0, v0, Lcom/android/server/wifi/WifiThreadRunner;->mTimeoutsAreErrors:Z

    if-nez p0, :cond_3f

    const/4 p0, 0x0

    return p0

    .line 170
    :cond_3f
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setTimeoutsAreErrors(Z)V
    .registers 4

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setTimeoutsAreErrors "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiThreadRunner"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiThreadRunner;->mTimeoutsAreErrors:Z

    return-void
.end method
