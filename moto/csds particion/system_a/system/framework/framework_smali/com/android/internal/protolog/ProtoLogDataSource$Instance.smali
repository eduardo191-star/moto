.class public Lcom/android/internal/protolog/ProtoLogDataSource$Instance;
.super Landroid/tracing/perfetto/DataSourceInstance;
.source "ProtoLogDataSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/protolog/ProtoLogDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Instance"
.end annotation


# instance fields
.field private final blacklist mConfig:Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

.field private final blacklist mOnFlush:Ljava/lang/Runnable;

.field private final blacklist mOnStart:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mOnStop:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmConfig(Lcom/android/internal/protolog/ProtoLogDataSource$Instance;)Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    .registers 1

    iget-object p0, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mConfig:Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/tracing/perfetto/DataSource;ILcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;Ljava/util/function/Consumer;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V
    .registers 7
    .param p2, "instanceIdx"    # I
    .param p3, "config"    # Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    .param p5, "onFlush"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/tracing/perfetto/DataSource<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$Instance;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;",
            ">;I",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;",
            "Ljava/lang/Runnable;",
            "Ljava/util/function/Consumer<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;",
            ">;)V"
        }
    .end annotation

    .line 280
    .local p1, "dataSource":Landroid/tracing/perfetto/DataSource;, "Landroid/tracing/perfetto/DataSource<Lcom/android/internal/protolog/ProtoLogDataSource$Instance;Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;>;"
    .local p4, "onStart":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;>;"
    .local p6, "onStop":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;>;"
    invoke-direct {p0, p1, p2}, Landroid/tracing/perfetto/DataSourceInstance;-><init>(Landroid/tracing/perfetto/DataSource;I)V

    .line 281
    iput-object p4, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mOnStart:Ljava/util/function/Consumer;

    .line 282
    iput-object p5, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mOnFlush:Ljava/lang/Runnable;

    .line 283
    iput-object p6, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mOnStop:Ljava/util/function/Consumer;

    .line 284
    iput-object p3, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mConfig:Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    .line 285
    return-void
.end method


# virtual methods
.method public blacklist onFlush(Landroid/tracing/perfetto/FlushCallbackArguments;)V
    .registers 3
    .param p1, "args"    # Landroid/tracing/perfetto/FlushCallbackArguments;

    .line 294
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mOnFlush:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 295
    return-void
.end method

.method public blacklist onStart(Landroid/tracing/perfetto/StartCallbackArguments;)V
    .registers 4
    .param p1, "args"    # Landroid/tracing/perfetto/StartCallbackArguments;

    .line 289
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mOnStart:Ljava/util/function/Consumer;

    iget-object v1, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mConfig:Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 290
    return-void
.end method

.method public blacklist onStop(Landroid/tracing/perfetto/StopCallbackArguments;)V
    .registers 4
    .param p1, "args"    # Landroid/tracing/perfetto/StopCallbackArguments;

    .line 299
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mOnStop:Ljava/util/function/Consumer;

    iget-object v1, p0, Lcom/android/internal/protolog/ProtoLogDataSource$Instance;->mConfig:Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 300
    return-void
.end method
