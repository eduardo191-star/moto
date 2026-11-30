.class public Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;
.super Ljava/lang/Object;
.source "LibraryLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MultiProcessMediator"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist LINKER_HISTOGRAM_PREFIX:Ljava/lang/String; = "ChromiumAndroidLinker."


# instance fields
.field private volatile blacklist mCreatedIn:I

.field private volatile blacklist mInitDone:Z

.field private blacklist mLoadAddress:J

.field final synthetic blacklist this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mrecordLoadTimeHistogram(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->recordLoadTimeHistogram(J)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 185
    const-class v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)V
    .registers 3
    .param p1, "this$0"    # Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 185
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mCreatedIn:I

    return-void
.end method

.method private blacklist creationAsString()Ljava/lang/String;
    .registers 2

    .line 374
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mCreatedIn:I

    packed-switch v0, :pswitch_data_12

    .line 382
    goto :goto_f

    .line 380
    :pswitch_6
    const-string v0, "Child"

    return-object v0

    .line 378
    :pswitch_9
    const-string v0, "Zygote"

    return-object v0

    .line 376
    :pswitch_c
    const-string v0, "Browser"

    return-object v0

    .line 383
    :goto_f
    const-string v0, ""

    return-object v0

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private blacklist getLoadAddress()J
    .registers 4

    .line 207
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$fgetmLock(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 208
    :try_start_7
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mLoadAddress:J

    monitor-exit v0

    return-wide v1

    .line 209
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private blacklist recordLoadTimeHistogram(J)V
    .registers 5
    .param p1, "loadTimeMs"    # J

    .line 390
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ChromiumAndroidLinker."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 391
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->creationAsString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "LoadTime2"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 390
    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordTimesHistogram(Ljava/lang/String;J)V

    .line 392
    return-void
.end method


# virtual methods
.method public blacklist ensureInitializedInMainProcess()V
    .registers 7

    .line 217
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mInitDone:Z

    if-eqz v0, :cond_5

    return-void

    .line 218
    :cond_5
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$museChromiumLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 219
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mainProcessIntendsToProvideRelroFd()Z

    move-result v0

    .line 240
    .local v0, "attemptProduceRelro":Z
    if-eqz v0, :cond_16

    .line 241
    const/4 v2, 0x2

    goto :goto_17

    .line 242
    :cond_16
    move v2, v1

    :goto_17
    nop

    .line 243
    .local v2, "preferAddress":I
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v3}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v3

    .line 244
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v0, v2, v4, v5}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->ensureInitialized(ZIJ)V

    .line 247
    .end local v0    # "attemptProduceRelro":Z
    .end local v2    # "preferAddress":I
    :cond_23
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mCreatedIn:I

    .line 248
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mInitDone:Z

    .line 249
    return-void
.end method

.method public blacklist getSharedRelrosAidl()Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;
    .registers 2

    .line 366
    nop

    .line 367
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$museChromiumLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 368
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->getSharedRelrosAidl()Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;

    move-result-object v0

    return-object v0

    .line 370
    :cond_14
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist initInAppZygote()V
    .registers 6

    .line 268
    nop

    .line 269
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$museChromiumLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1d

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mainProcessIntendsToProvideRelroFd()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 270
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    .line 271
    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->ensureInitialized(ZIJ)V

    goto :goto_22

    .line 277
    :cond_1d
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$fputmFallbackToSystemLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;Z)V

    .line 279
    :goto_22
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mCreatedIn:I

    .line 281
    return-void
.end method

.method public blacklist initInChildProcess()V
    .registers 7

    .line 288
    nop

    .line 289
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$museChromiumLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_d

    .line 290
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mInitDone:Z

    .line 291
    return-void

    .line 293
    :cond_d
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mainProcessIntendsToProvideRelroFd()Z

    move-result v0

    .line 302
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    .line 293
    const/4 v3, 0x0

    if-eqz v0, :cond_22

    .line 297
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    .line 301
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->getLoadAddress()J

    move-result-wide v4

    .line 298
    invoke-virtual {v0, v3, v1, v4, v5}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->ensureInitialized(ZIJ)V

    goto :goto_46

    .line 302
    :cond_22
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->isLoadedByZygote()Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_46

    .line 310
    :cond_29
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mCreatedIn:I

    .line 337
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    .line 310
    if-ne v0, v1, :cond_3b

    .line 314
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    .line 318
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->getLoadAddress()J

    move-result-wide v4

    .line 315
    invoke-virtual {v0, v3, v1, v4, v5}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->ensureInitialized(ZIJ)V

    goto :goto_46

    .line 337
    :cond_3b
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    .line 341
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->getLoadAddress()J

    move-result-wide v4

    .line 338
    invoke-virtual {v0, v3, v3, v4, v5}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->ensureInitialized(ZIJ)V

    .line 343
    :goto_46
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mCreatedIn:I

    if-eq v0, v1, :cond_4d

    const/4 v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mCreatedIn:I

    .line 344
    :cond_4d
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mInitDone:Z

    .line 345
    return-void
.end method

.method public blacklist putLoadAddressToBundle(Landroid/os/Bundle;)V
    .registers 3
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 257
    nop

    .line 258
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$museChromiumLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 259
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->putLoadAddressToBundle(Landroid/os/Bundle;)V

    .line 261
    :cond_12
    return-void
.end method

.method public blacklist recordLoadThreadTimeHistogram(J)V
    .registers 5
    .param p1, "threadLoadTimeMs"    # J

    .line 395
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ChromiumAndroidLinker."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 396
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->creationAsString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ThreadLoadTime"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 395
    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/metrics/RecordHistogram;->recordTimesHistogram(Ljava/lang/String;J)V

    .line 398
    return-void
.end method

.method public blacklist takeLoadAddressFromBundle(Landroid/os/Bundle;)V
    .registers 4
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 202
    nop

    .line 203
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->extractLoadAddressFromBundle(Landroid/os/Bundle;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->mLoadAddress:J

    .line 204
    return-void
.end method

.method public blacklist takeSharedRelrosFromAidl(Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;)V
    .registers 3
    .param p1, "relros"    # Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;

    .line 354
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$museChromiumLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 355
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->this$0:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->-$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->takeSharedRelrosFromAidl(Landroid/net/http/internal/org/chromium/base/library_loader/IRelroLibInfo;)V

    .line 357
    :cond_11
    return-void
.end method
