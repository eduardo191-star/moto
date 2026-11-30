.class public final Landroid/net/http/internal/org/chromium/net/Proxy;
.super Ljava/lang/Object;
.source "Proxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;,
        Landroid/net/http/internal/org/chromium/net/Proxy$Callback;,
        Landroid/net/http/internal/org/chromium/net/Proxy$Scheme;
    }
.end annotation


# static fields
.field public static final blacklist HTTP:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final blacklist HTTPS:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final blacklist SCHEME_HTTP:I = 0x0

.field public static final blacklist SCHEME_HTTPS:I = 0x1


# instance fields
.field private final blacklist mCallback:Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mHost:Ljava/lang/String;

.field private final blacklist mPort:I

.field private final blacklist mScheme:I


# direct methods
.method public constructor blacklist <init>(ILjava/lang/String;ILandroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;)V
    .registers 11
    .param p1, "scheme"    # I
    .param p2, "host"    # Ljava/lang/String;
    .param p3, "port"    # I
    .param p4, "callback"    # Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 368
    new-instance v4, Landroid/net/http/internal/org/chromium/net/Proxy$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Landroid/net/http/internal/org/chromium/net/Proxy$$ExternalSyntheticLambda0;-><init>()V

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v5, p4

    .end local p1    # "scheme":I
    .end local p2    # "host":Ljava/lang/String;
    .end local p3    # "port":I
    .end local p4    # "callback":Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
    .local v1, "scheme":I
    .local v2, "host":Ljava/lang/String;
    .local v3, "port":I
    .local v5, "callback":Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/net/Proxy;-><init>(ILjava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;)V

    .line 376
    return-void
.end method

.method public constructor blacklist <init>(ILjava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;)V
    .registers 9
    .param p1, "scheme"    # I
    .param p2, "host"    # Ljava/lang/String;
    .param p3, "port"    # I
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "callback"    # Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 334
    if-eqz p1, :cond_1d

    const/4 v0, 0x1

    if-ne p1, v0, :cond_9

    goto :goto_1d

    .line 335
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Unknown scheme %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 337
    :cond_1d
    :goto_1d
    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_57

    .line 340
    if-ltz p3, :cond_43

    const v0, 0xffff

    if-gt p3, v0, :cond_43

    .line 344
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mScheme:I

    .line 345
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mHost:Ljava/lang/String;

    .line 346
    iput p3, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mPort:I

    .line 347
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 348
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mCallback:Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    .line 349
    return-void

    .line 341
    :cond_43
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 342
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "port must be within [0, 65535] but it was: %d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 338
    :cond_57
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "host cannot be an empty string"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist createHttpProxy(ILjava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;)Landroid/net/http/internal/org/chromium/net/Proxy;
    .registers 11
    .param p0, "scheme"    # I
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "callback"    # Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    .line 314
    new-instance v0, Landroid/net/http/internal/org/chromium/net/Proxy;

    move v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    .end local p0    # "scheme":I
    .end local p1    # "host":Ljava/lang/String;
    .end local p2    # "port":I
    .end local p3    # "executor":Ljava/util/concurrent/Executor;
    .end local p4    # "callback":Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
    .local v1, "scheme":I
    .local v2, "host":Ljava/lang/String;
    .local v3, "port":I
    .local v4, "executor":Ljava/util/concurrent/Executor;
    .local v5, "callback":Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/net/Proxy;-><init>(ILjava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;)V

    return-object v0
.end method

.method static synthetic blacklist lambda$new$0(Ljava/lang/Runnable;)V
    .registers 1
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 373
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 374
    return-void
.end method


# virtual methods
.method public blacklist getCallback()Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 430
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mCallback:Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    return-object v0
.end method

.method public blacklist getExecutor()Ljava/util/concurrent/Executor;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 419
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public blacklist getHost()Ljava/lang/String;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 397
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mHost:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPort()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 408
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mPort:I

    return v0
.end method

.method public blacklist getScheme()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 386
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/Proxy;->mScheme:I

    return v0
.end method
