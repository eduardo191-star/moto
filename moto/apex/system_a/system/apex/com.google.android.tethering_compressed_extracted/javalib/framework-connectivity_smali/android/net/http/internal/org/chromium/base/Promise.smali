.class public Landroid/net/http/internal/org/chromium/base/Promise;
.super Ljava/lang/Object;
.source "Promise.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/Promise$PromiseState;,
        Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction;,
        Landroid/net/http/internal/org/chromium/base/Promise$UnhandledRejectionException;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private final blacklist mFulfillCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mRejectCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Exception;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mRejectReason:Ljava/lang/Exception;

.field private blacklist mResult:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private blacklist mState:I

.field private final blacklist mThread:Ljava/lang/Thread;

.field private blacklist mThrowingRejectionHandler:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 27
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 28
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mFulfillCallbacks:Ljava/util/List;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mRejectCallbacks:Ljava/util/List;

    .line 47
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mThread:Ljava/lang/Thread;

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private blacklist checkThread()V
    .registers 1

    .line 309
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    nop

    .line 310
    return-void
.end method

.method private blacklist exceptInner(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 134
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "onReject":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Exception;>;"
    nop

    .line 138
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c

    .line 139
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mRejectReason:Ljava/lang/Exception;

    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->postCallbackToLooper(Landroid/net/http/internal/org/chromium/base/Callback;Ljava/lang/Object;)V

    goto :goto_15

    .line 140
    :cond_c
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    if-nez v0, :cond_15

    .line 141
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mRejectCallbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    :cond_15
    :goto_15
    return-void
.end method

.method public static blacklist fulfilled(Ljava/lang/Object;)Landroid/net/http/internal/org/chromium/base/Promise;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Landroid/net/http/internal/org/chromium/base/Promise<",
            "TT;>;"
        }
    .end annotation

    .line 296
    .local p0, "result":Ljava/lang/Object;, "TT;"
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Promise;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/Promise;-><init>()V

    .line 297
    .local v0, "promise":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/Promise;->fulfill(Ljava/lang/Object;)V

    .line 298
    return-object v0
.end method

.method static synthetic blacklist lambda$andFinally$3(Ljava/lang/Runnable;Ljava/lang/Object;)V
    .registers 2
    .param p0, "runnable"    # Ljava/lang/Runnable;
    .param p1, "unused"    # Ljava/lang/Object;

    .line 214
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic blacklist lambda$then$0(Ljava/lang/Exception;)V
    .registers 3
    .param p0, "reason"    # Ljava/lang/Exception;

    .line 90
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Promise$UnhandledRejectionException;

    const-string v1, "Promise was rejected without a rejection handler."

    invoke-direct {v0, v1, p0}, Landroid/net/http/internal/org/chromium/base/Promise$UnhandledRejectionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method static synthetic blacklist lambda$then$1(Landroid/net/http/internal/org/chromium/base/Promise;Ljava/util/function/Function;Ljava/lang/Object;)V
    .registers 4
    .param p0, "promise"    # Landroid/net/http/internal/org/chromium/base/Promise;
    .param p1, "function"    # Ljava/util/function/Function;
    .param p2, "result"    # Ljava/lang/Object;

    .line 161
    :try_start_0
    invoke-interface {p1, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->fulfill(Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    .line 165
    goto :goto_c

    .line 162
    :catch_8
    move-exception v0

    .line 164
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->reject(Ljava/lang/Exception;)V

    .line 166
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_c
    return-void
.end method

.method static synthetic blacklist lambda$then$2(Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction;Landroid/net/http/internal/org/chromium/base/Promise;Ljava/lang/Object;)V
    .registers 6
    .param p0, "function"    # Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction;
    .param p1, "promise"    # Landroid/net/http/internal/org/chromium/base/Promise;
    .param p2, "result"    # Ljava/lang/Object;

    .line 194
    :try_start_0
    invoke-interface {p0, p2}, Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/Promise;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda3;-><init>(Landroid/net/http/internal/org/chromium/base/Promise;)V

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/base/Promise;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/Promise;->then(Landroid/net/http/internal/org/chromium/base/Callback;Landroid/net/http/internal/org/chromium/base/Callback;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a

    .line 198
    goto :goto_1e

    .line 195
    :catch_1a
    move-exception v0

    .line 197
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p1, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->reject(Ljava/lang/Exception;)V

    .line 199
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1e
    return-void
.end method

.method private blacklist postCallbackToLooper(Landroid/net/http/internal/org/chromium/base/Callback;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TS;>;TS;)V"
        }
    .end annotation

    .line 318
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TS;>;"
    .local p2, "result":Ljava/lang/Object;, "TS;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mHandler:Landroid/os/Handler;

    invoke-interface {p1, p2}, Landroid/net/http/internal/org/chromium/base/Callback;->bind(Ljava/lang/Object;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 319
    return-void
.end method

.method public static blacklist rejected()Landroid/net/http/internal/org/chromium/base/Promise;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Landroid/net/http/internal/org/chromium/base/Promise<",
            "TT;>;"
        }
    .end annotation

    .line 303
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Promise;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/Promise;-><init>()V

    .line 304
    .local v0, "promise":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/Promise;->reject()V

    .line 305
    return-object v0
.end method

.method private blacklist thenInner(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;)V"
        }
    .end annotation

    .line 126
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "onFulfill":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TT;>;"
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    .line 127
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mResult:Ljava/lang/Object;

    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->postCallbackToLooper(Landroid/net/http/internal/org/chromium/base/Callback;Ljava/lang/Object;)V

    goto :goto_14

    .line 128
    :cond_b
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    if-nez v0, :cond_14

    .line 129
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mFulfillCallbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    :cond_14
    :goto_14
    return-void
.end method


# virtual methods
.method public blacklist andFinally(Ljava/lang/Runnable;)Landroid/net/http/internal/org/chromium/base/Promise;
    .registers 3
    .param p1, "runnable"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/net/http/internal/org/chromium/base/Promise<",
            "TT;>;"
        }
    .end annotation

    .line 214
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda4;

    invoke-direct {v0, p1}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Runnable;)V

    .line 215
    .local v0, "asCallback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<*>;"
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->thenInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 216
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->exceptInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 217
    return-object p0
.end method

.method public blacklist except(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 120
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "onReject":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Exception;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 121
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/Promise;->exceptInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 122
    return-void
.end method

.method public blacklist fulfill(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 225
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "result":Ljava/lang/Object;, "TT;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 226
    nop

    .line 228
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    .line 229
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mResult:Ljava/lang/Object;

    .line 231
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mFulfillCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/Callback;

    .line 232
    .local v1, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TT;>;"
    invoke-direct {p0, v1, p1}, Landroid/net/http/internal/org/chromium/base/Promise;->postCallbackToLooper(Landroid/net/http/internal/org/chromium/base/Callback;Ljava/lang/Object;)V

    .line 233
    .end local v1    # "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TT;>;"
    goto :goto_f

    .line 235
    :cond_1f
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mFulfillCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 236
    return-void
.end method

.method public blacklist getResult()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 288
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    nop

    .line 291
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mResult:Ljava/lang/Object;

    return-object v0
.end method

.method public blacklist isFulfilled()Z
    .registers 3

    .line 265
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 266
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    return v1
.end method

.method public blacklist isPending()Z
    .registers 2

    .line 277
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 278
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    if-nez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public blacklist isRejected()Z
    .registers 3

    .line 271
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 272
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist reject()V
    .registers 2

    .line 260
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->reject(Ljava/lang/Exception;)V

    .line 261
    return-void
.end method

.method public blacklist reject(Ljava/lang/Exception;)V
    .registers 4
    .param p1, "reason"    # Ljava/lang/Exception;

    .line 246
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 247
    nop

    .line 249
    const/4 v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mState:I

    .line 250
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mRejectReason:Ljava/lang/Exception;

    .line 252
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mRejectCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/Callback;

    .line 253
    .local v1, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Exception;>;"
    invoke-direct {p0, v1, p1}, Landroid/net/http/internal/org/chromium/base/Promise;->postCallbackToLooper(Landroid/net/http/internal/org/chromium/base/Callback;Ljava/lang/Object;)V

    .line 254
    .end local v1    # "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Exception;>;"
    goto :goto_f

    .line 255
    :cond_1f
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mRejectCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 256
    return-void
.end method

.method public blacklist then(Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction;)Landroid/net/http/internal/org/chromium/base/Promise;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RT:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction<",
            "TT;TRT;>;)",
            "Landroid/net/http/internal/org/chromium/base/Promise<",
            "TRT;>;"
        }
    .end annotation

    .line 180
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "function":Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction;, "Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction<TT;TRT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 183
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Promise;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/Promise;-><init>()V

    .line 188
    .local v0, "promise":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TRT;>;"
    new-instance v1, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1, v0}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda5;-><init>(Landroid/net/http/internal/org/chromium/base/Promise$AsyncFunction;Landroid/net/http/internal/org/chromium/base/Promise;)V

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/base/Promise;->thenInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 202
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/base/Promise;)V

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/base/Promise;->exceptInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 204
    return-object v0
.end method

.method public blacklist then(Ljava/util/function/Function;)Landroid/net/http/internal/org/chromium/base/Promise;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RT:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "TT;TRT;>;)",
            "Landroid/net/http/internal/org/chromium/base/Promise<",
            "TRT;>;"
        }
    .end annotation

    .line 150
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "function":Ljava/util/function/Function;, "Ljava/util/function/Function<TT;TRT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 153
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Promise;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/Promise;-><init>()V

    .line 158
    .local v0, "promise":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TRT;>;"
    new-instance v1, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p1}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/base/Promise;Ljava/util/function/Function;)V

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/base/Promise;->thenInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 169
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/base/Promise;)V

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/base/Promise;->exceptInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 171
    return-object v0
.end method

.method public blacklist then(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;)V"
        }
    .end annotation

    .line 75
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "onFulfill":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TT;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 79
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mThrowingRejectionHandler:Z

    if-eqz v0, :cond_b

    .line 80
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/Promise;->thenInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 81
    return-void

    .line 84
    :cond_b
    nop

    .line 88
    new-instance v0, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/Promise$$ExternalSyntheticLambda0;-><init>()V

    .line 94
    .local v0, "onReject":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Exception;>;"
    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/Promise;->then(Landroid/net/http/internal/org/chromium/base/Callback;Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 95
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/Promise;->mThrowingRejectionHandler:Z

    .line 96
    return-void
.end method

.method public blacklist then(Landroid/net/http/internal/org/chromium/base/Callback;Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Exception;",
            ">;)V"
        }
    .end annotation

    .line 108
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/Promise;, "Landroid/net/http/internal/org/chromium/base/Promise<TT;>;"
    .local p1, "onFulfill":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TT;>;"
    .local p2, "onReject":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Exception;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/Promise;->checkThread()V

    .line 109
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/Promise;->thenInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 110
    invoke-direct {p0, p2}, Landroid/net/http/internal/org/chromium/base/Promise;->exceptInner(Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 111
    return-void
.end method
