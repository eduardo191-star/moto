.class final Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;
.super Ljava/lang/Object;
.source "CronetUrlRequestContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CronetInitializedInfoLogger"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private final blacklist mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

.field private final blacklist mCronetLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

.field private final blacklist mStartUptimeMillis:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 203
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;JJ)V
    .registers 8
    .param p1, "cronetLogger"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;
    .param p2, "cronetInitializationRef"    # J
    .param p4, "startUptimeMillis"    # J

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 206
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    .line 211
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    .line 212
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    iput-wide p2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->cronetInitializationRef:J

    .line 213
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->source:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 214
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ImplVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->cronetImplVersion:Ljava/lang/String;

    .line 215
    iput-wide p4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mStartUptimeMillis:J

    .line 216
    return-void
.end method

.method private blacklist getElapsedTime()I
    .registers 5

    .line 245
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mStartUptimeMillis:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    .line 246
    .local v0, "elapsedTime":I
    nop

    .line 247
    return v0
.end method

.method private blacklist maybeLog()V
    .registers 3

    .line 237
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    iget v0, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->engineCreationLatencyMillis:I

    if-ltz v0, :cond_15

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    iget v0, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->engineAsyncLatencyMillis:I

    if-gez v0, :cond_d

    goto :goto_15

    .line 241
    :cond_d
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;->logCronetInitializedInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;)V

    .line 242
    return-void

    .line 239
    :cond_15
    :goto_15
    return-void
.end method


# virtual methods
.method public blacklist onInitThreadDone()V
    .registers 4

    .line 228
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->getElapsedTime()I

    move-result v0

    .line 229
    .local v0, "elapsedTime":I
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    monitor-enter v1

    .line 230
    nop

    .line 231
    :try_start_8
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    iput v0, v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->engineAsyncLatencyMillis:I

    .line 232
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->maybeLog()V

    .line 233
    monitor-exit v1

    .line 234
    return-void

    .line 233
    :goto_11
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_13

    throw v2

    :catchall_13
    move-exception v2

    goto :goto_11
.end method

.method public blacklist onUserThreadDone()V
    .registers 4

    .line 219
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->getElapsedTime()I

    move-result v0

    .line 220
    .local v0, "elapsedTime":I
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    monitor-enter v1

    .line 221
    nop

    .line 222
    :try_start_8
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->mCronetInitializedInfo:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    iput v0, v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->engineCreationLatencyMillis:I

    .line 223
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->maybeLog()V

    .line 224
    monitor-exit v1

    .line 225
    return-void

    .line 224
    :goto_11
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_13

    throw v2

    :catchall_13
    move-exception v2

    goto :goto_11
.end method
