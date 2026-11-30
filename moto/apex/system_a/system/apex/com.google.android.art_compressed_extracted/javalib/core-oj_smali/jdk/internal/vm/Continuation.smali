.class public Ljdk/internal/vm/Continuation;
.super Ljava/lang/Object;
.source "Continuation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/vm/Continuation$Pinned;,
        Ljdk/internal/vm/Continuation$PreemptStatus;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;

.field private static final blacklist MOUNTED_OFFSET:J

.field private static final blacklist U:Ljdk/internal/misc/Unsafe;


# instance fields
.field private blacklist child:Ljdk/internal/vm/Continuation;

.field private blacklist done:Z

.field private volatile blacklist mounted:Z

.field private blacklist parent:Ljdk/internal/vm/Continuation;

.field private blacklist preempted:Z

.field private final blacklist scope:Ljdk/internal/vm/ContinuationScope;

.field private blacklist scopedValueCache:[Ljava/lang/Object;

.field private final blacklist target:Ljava/lang/Runnable;

.field private final blacklist virtualThreadContext:Ldalvik/system/VirtualThreadContext;

.field private blacklist yieldInfo:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 46
    nop

    .line 47
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljdk/internal/vm/Continuation;->U:Ljdk/internal/misc/Unsafe;

    .line 48
    sget-object v0, Ljdk/internal/vm/Continuation;->U:Ljdk/internal/misc/Unsafe;

    const-class v1, Ljdk/internal/vm/Continuation;

    const-string v2, "mounted"

    invoke-virtual {v0, v1, v2}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljdk/internal/vm/Continuation;->MOUNTED_OFFSET:J

    .line 52
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    .line 57
    invoke-static {}, Ljdk/internal/vm/StackChunk;->init()V

    .line 114
    const/4 v0, 0x2

    :try_start_1d
    invoke-static {v0}, Ljdk/internal/vm/Continuation;->pinnedReason(I)Ljdk/internal/vm/Continuation$Pinned;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_20} :catch_22

    .line 117
    nop

    .line 118
    return-void

    .line 115
    :catch_22
    move-exception v0

    .line 116
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/InternalError;

    invoke-direct {v1, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor blacklist <init>(Ldalvik/system/VirtualThreadContext;)V
    .registers 3
    .param p1, "virtualThreadContext"    # Ldalvik/system/VirtualThreadContext;

    .line 143
    sget-object v0, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0}, Ljava/lang/JavaLangAccess;->virtualThreadContinuationScope()Ljdk/internal/vm/ContinuationScope;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljdk/internal/vm/Continuation;-><init>(Ljdk/internal/vm/ContinuationScope;Ldalvik/system/VirtualThreadContext;)V

    .line 144
    return-void
.end method

.method public constructor blacklist <init>(Ljdk/internal/vm/ContinuationScope;Ldalvik/system/VirtualThreadContext;)V
    .registers 3
    .param p1, "scope"    # Ljdk/internal/vm/ContinuationScope;
    .param p2, "virtualThreadContext"    # Ldalvik/system/VirtualThreadContext;

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    .line 153
    iput-object p2, p0, Ljdk/internal/vm/Continuation;->virtualThreadContext:Ldalvik/system/VirtualThreadContext;

    .line 154
    iput-object p2, p0, Ljdk/internal/vm/Continuation;->target:Ljava/lang/Runnable;

    .line 155
    return-void
.end method

.method private blacklist compareAndSetMounted(ZZ)Z
    .registers 9
    .param p1, "expectedValue"    # Z
    .param p2, "newValue"    # Z

    .line 517
    sget-object v0, Ljdk/internal/vm/Continuation;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v2, Ljdk/internal/vm/Continuation;->MOUNTED_OFFSET:J

    move-object v1, p0

    move v4, p1

    move v5, p2

    .end local p1    # "expectedValue":Z
    .end local p2    # "newValue":Z
    .local v4, "expectedValue":Z
    .local v5, "newValue":Z
    invoke-virtual/range {v0 .. v5}, Ljdk/internal/misc/Unsafe;->compareAndSetBoolean(Ljava/lang/Object;JZZ)Z

    move-result p1

    return p1
.end method

.method private static blacklist currentCarrierThread()Ljava/lang/Thread;
    .registers 1

    .line 105
    sget-object v0, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0}, Ljava/lang/JavaLangAccess;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method private blacklist doYield()I
    .registers 4

    .line 338
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->virtualThreadContext:Ldalvik/system/VirtualThreadContext;

    new-instance v1, Ldalvik/system/VirtualThreadParkedStates;

    invoke-direct {v1}, Ldalvik/system/VirtualThreadParkedStates;-><init>()V

    sget-object v2, Ldalvik/system/VirtualThreadParkingError;->INSTANCE:Ldalvik/system/VirtualThreadParkingError;

    invoke-static {v0, v1, v2}, Ljdk/internal/vm/Continuation;->doYieldNative(Ldalvik/system/VirtualThreadContext;Ldalvik/system/VirtualThreadParkedStates;Ldalvik/system/VirtualThreadParkingError;)I

    move-result v0

    return v0
.end method

.method private static native blacklist doYieldNative(Ldalvik/system/VirtualThreadContext;Ldalvik/system/VirtualThreadParkedStates;Ldalvik/system/VirtualThreadParkingError;)I
.end method

.method private static blacklist enter(Ljdk/internal/vm/Continuation;Z)V
    .registers 3
    .param p0, "c"    # Ljdk/internal/vm/Continuation;
    .param p1, "isContinue"    # Z
    .annotation runtime Ljdk/internal/vm/annotation/DontInline;
    .end annotation

    .annotation runtime Ljdk/internal/vm/annotation/Hidden;
    .end annotation

    .line 357
    :try_start_0
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->enter0()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_8

    .line 359
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->finish()V

    .line 360
    nop

    .line 361
    return-void

    .line 359
    :catchall_8
    move-exception v0

    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->finish()V

    .line 360
    throw v0
.end method

.method private blacklist enter0()V
    .registers 2
    .annotation runtime Ljdk/internal/vm/annotation/Hidden;
    .end annotation

    .line 365
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->target:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 366
    return-void
.end method

.method private static native blacklist enterSpecial(Ljdk/internal/vm/Continuation;ZZ)V
.end method

.method private blacklist fence()Z
    .registers 2

    .line 512
    sget-object v0, Ljdk/internal/vm/Continuation;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v0}, Ljdk/internal/misc/Unsafe;->storeFence()V

    .line 513
    const/4 v0, 0x1

    return v0
.end method

.method private blacklist finish()V
    .registers 2

    .line 333
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljdk/internal/vm/Continuation;->done:Z

    .line 334
    nop

    .line 335
    return-void
.end method

.method public static blacklist getCurrentContinuation(Ljdk/internal/vm/ContinuationScope;)Ljdk/internal/vm/Continuation;
    .registers 3
    .param p0, "scope"    # Ljdk/internal/vm/ContinuationScope;

    .line 180
    sget-object v0, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-static {}, Ljdk/internal/vm/Continuation;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/JavaLangAccess;->getContinuation(Ljava/lang/Thread;)Ljdk/internal/vm/Continuation;

    move-result-object v0

    .line 181
    .local v0, "cont":Ljdk/internal/vm/Continuation;
    :goto_a
    if-eqz v0, :cond_13

    iget-object v1, v0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    if-eq v1, p0, :cond_13

    .line 182
    iget-object v0, v0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    goto :goto_a

    .line 183
    :cond_13
    return-object v0
.end method

.method private blacklist innermost()Ljdk/internal/vm/Continuation;
    .registers 3

    .line 239
    move-object v0, p0

    .line 240
    .local v0, "c":Ljdk/internal/vm/Continuation;
    :goto_1
    iget-object v1, v0, Ljdk/internal/vm/Continuation;->child:Ljdk/internal/vm/Continuation;

    if-eqz v1, :cond_8

    .line 241
    iget-object v0, v0, Ljdk/internal/vm/Continuation;->child:Ljdk/internal/vm/Continuation;

    goto :goto_1

    .line 242
    :cond_8
    return-object v0
.end method

.method private blacklist isEmpty()Z
    .registers 2

    .line 383
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->virtualThreadContext:Ldalvik/system/VirtualThreadContext;

    iget-object v0, v0, Ldalvik/system/VirtualThreadContext;->parkedStates:Ldalvik/system/VirtualThreadParkedStates;

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private blacklist isStarted()Z
    .registers 2

    .line 371
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->virtualThreadContext:Ldalvik/system/VirtualThreadContext;

    iget-object v0, v0, Ldalvik/system/VirtualThreadContext;->parkedStates:Ldalvik/system/VirtualThreadParkedStates;

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static synthetic blacklist lambda$getStackTrace$0(I)[Ljava/lang/StackTraceElement;
    .registers 2
    .param p0, "x$0"    # I

    .line 223
    new-array v0, p0, [Ljava/lang/StackTraceElement;

    return-object v0
.end method

.method static synthetic blacklist lambda$getStackTrace$1(Ljava/util/stream/Stream;)[Ljava/lang/StackTraceElement;
    .registers 3
    .param p0, "s"    # Ljava/util/stream/Stream;

    .line 223
    new-instance v0, Ljdk/internal/vm/Continuation$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ljdk/internal/vm/Continuation$$ExternalSyntheticLambda0;-><init>()V

    .line 222
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/Continuation$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Ljdk/internal/vm/Continuation$$ExternalSyntheticLambda1;-><init>()V

    .line 223
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/StackTraceElement;

    return-object v0
.end method

.method private blacklist mount()V
    .registers 3

    .line 246
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljdk/internal/vm/Continuation;->compareAndSetMounted(ZZ)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 248
    return-void

    .line 247
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Mounted!!!!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist onPinned0(I)V
    .registers 3
    .param p1, "reason"    # I

    .line 447
    invoke-static {p1}, Ljdk/internal/vm/Continuation;->pinnedReason(I)Ljdk/internal/vm/Continuation$Pinned;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljdk/internal/vm/Continuation;->onPinned(Ljdk/internal/vm/Continuation$Pinned;)V

    .line 448
    return-void
.end method

.method private static blacklist pinnedReason(I)Ljdk/internal/vm/Continuation$Pinned;
    .registers 4
    .param p0, "reason"    # I

    .line 94
    packed-switch p0, :pswitch_data_26

    .line 100
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown pinned reason: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 99
    :pswitch_1a
    sget-object v0, Ljdk/internal/vm/Continuation$Pinned;->UNSUPPORTED_FRAME:Ljdk/internal/vm/Continuation$Pinned;

    goto :goto_25

    .line 97
    :pswitch_1d
    sget-object v0, Ljdk/internal/vm/Continuation$Pinned;->MONITOR:Ljdk/internal/vm/Continuation$Pinned;

    goto :goto_25

    .line 96
    :pswitch_20
    sget-object v0, Ljdk/internal/vm/Continuation$Pinned;->NATIVE:Ljdk/internal/vm/Continuation$Pinned;

    goto :goto_25

    .line 95
    :pswitch_23
    sget-object v0, Ljdk/internal/vm/Continuation$Pinned;->CRITICAL_SECTION:Ljdk/internal/vm/Continuation$Pinned;

    .line 94
    :goto_25
    return-object v0

    :pswitch_data_26
    .packed-switch 0x2
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method private blacklist postYieldCleanup()V
    .registers 1

    .line 330
    return-void
.end method

.method private blacklist setMounted(Z)V
    .registers 2
    .param p1, "newValue"    # Z

    .line 521
    iput-boolean p1, p0, Ljdk/internal/vm/Continuation;->mounted:Z

    .line 522
    return-void
.end method

.method private blacklist unmount()V
    .registers 2

    .line 251
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljdk/internal/vm/Continuation;->setMounted(Z)V

    .line 252
    return-void
.end method

.method public static blacklist wrapWalk(Ljdk/internal/vm/Continuation;Ljdk/internal/vm/ContinuationScope;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 6
    .param p0, "inner"    # Ljdk/internal/vm/Continuation;
    .param p1, "scope"    # Ljdk/internal/vm/ContinuationScope;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljdk/internal/vm/Continuation;",
            "Ljdk/internal/vm/ContinuationScope;",
            "Ljava/util/function/Supplier<",
            "TR;>;)TR;"
        }
    .end annotation

    .line 229
    .local p2, "walk":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TR;>;"
    move-object v0, p0

    .local v0, "c":Ljdk/internal/vm/Continuation;
    :goto_1
    if-eqz v0, :cond_10

    :try_start_3
    iget-object v1, v0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    if-eq v1, p1, :cond_10

    .line 230
    invoke-direct {v0}, Ljdk/internal/vm/Continuation;->mount()V

    .line 229
    iget-object v1, v0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    move-object v0, v1

    goto :goto_1

    .line 233
    .end local v0    # "c":Ljdk/internal/vm/Continuation;
    :catchall_e
    move-exception v0

    goto :goto_22

    .line 231
    :cond_10
    invoke-interface {p2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    .line 233
    move-object v1, p0

    .local v1, "c":Ljdk/internal/vm/Continuation;
    :goto_15
    if-eqz v1, :cond_21

    iget-object v2, v1, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    if-eq v2, p1, :cond_21

    .line 234
    invoke-direct {v1}, Ljdk/internal/vm/Continuation;->unmount()V

    .line 233
    iget-object v1, v1, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    goto :goto_15

    .line 231
    .end local v1    # "c":Ljdk/internal/vm/Continuation;
    :cond_21
    return-object v0

    .line 233
    :goto_22
    move-object v1, p0

    .restart local v1    # "c":Ljdk/internal/vm/Continuation;
    :goto_23
    if-eqz v1, :cond_2f

    iget-object v2, v1, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    if-eq v2, p1, :cond_2f

    .line 234
    invoke-direct {v1}, Ljdk/internal/vm/Continuation;->unmount()V

    .line 233
    iget-object v1, v1, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    goto :goto_23

    .line 235
    .end local v1    # "c":Ljdk/internal/vm/Continuation;
    :cond_2f
    throw v0
.end method

.method public static blacklist yield(Ljdk/internal/vm/ContinuationScope;)Z
    .registers 6
    .param p0, "scope"    # Ljdk/internal/vm/ContinuationScope;
    .annotation runtime Ljdk/internal/vm/annotation/Hidden;
    .end annotation

    .line 395
    sget-object v0, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-static {}, Ljdk/internal/vm/Continuation;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/JavaLangAccess;->getContinuation(Ljava/lang/Thread;)Ljdk/internal/vm/Continuation;

    move-result-object v0

    .line 397
    .local v0, "cont":Ljdk/internal/vm/Continuation;
    move-object v1, v0

    .local v1, "c":Ljdk/internal/vm/Continuation;
    :goto_b
    if-eqz v1, :cond_14

    iget-object v2, v1, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    if-eq v2, p0, :cond_14

    iget-object v1, v1, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    goto :goto_b

    .line 399
    :cond_14
    if-eqz v1, :cond_1c

    .line 402
    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Ljdk/internal/vm/Continuation;->yield0(Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)Z

    move-result v2

    return v2

    .line 400
    :cond_1c
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Not in scope "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private blacklist yield0(Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)Z
    .registers 7
    .param p1, "scope"    # Ljdk/internal/vm/ContinuationScope;
    .param p2, "child"    # Ljdk/internal/vm/Continuation;
    .annotation runtime Ljdk/internal/vm/annotation/Hidden;
    .end annotation

    .line 410
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljdk/internal/vm/Continuation;->preempted:Z

    .line 412
    iget-object v1, p0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    if-eq p1, v1, :cond_9

    .line 413
    iput-object p1, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    .line 414
    :cond_9
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->doYield()I

    move-result v1

    .line 415
    .local v1, "res":I
    sget-object v2, Ljdk/internal/vm/Continuation;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2}, Ljdk/internal/misc/Unsafe;->storeFence()V

    .line 417
    nop

    .line 418
    nop

    .line 420
    const/4 v2, 0x0

    if-eqz p2, :cond_33

    .line 421
    if-eqz v1, :cond_20

    .line 422
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, p2, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    goto :goto_30

    .line 423
    :cond_20
    iget-object v3, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    if-eqz v3, :cond_2a

    .line 424
    nop

    .line 425
    iget-object v3, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    iput-object v3, p2, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    goto :goto_30

    .line 427
    :cond_2a
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, p2, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    .line 429
    :goto_30
    iput-object v2, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    goto :goto_4c

    .line 431
    :cond_33
    if-nez v1, :cond_41

    iget-object v3, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    if-eqz v3, :cond_41

    .line 432
    iget-object v3, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 434
    :cond_41
    iput-object v2, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    .line 436
    if-nez v1, :cond_49

    .line 437
    invoke-virtual {p0}, Ljdk/internal/vm/Continuation;->onContinue()V

    goto :goto_4c

    .line 439
    :cond_49
    invoke-direct {p0, v1}, Ljdk/internal/vm/Continuation;->onPinned0(I)V

    .line 441
    :goto_4c
    nop

    .line 443
    if-nez v1, :cond_50

    const/4 v0, 0x1

    :cond_50
    return v0
.end method


# virtual methods
.method public blacklist getParent()Ljdk/internal/vm/Continuation;
    .registers 2

    .line 167
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    return-object v0
.end method

.method public blacklist getScope()Ljdk/internal/vm/ContinuationScope;
    .registers 2

    .line 163
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    return-object v0
.end method

.method public blacklist getStackTrace()[Ljava/lang/StackTraceElement;
    .registers 3

    .line 221
    sget-object v0, Ljava/lang/StackWalker$Option;->SHOW_REFLECT_FRAMES:Ljava/lang/StackWalker$Option;

    invoke-static {v0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljdk/internal/vm/Continuation;->stackWalker(Ljava/util/Set;)Ljava/lang/StackWalker;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/Continuation$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Ljdk/internal/vm/Continuation$$ExternalSyntheticLambda2;-><init>()V

    .line 222
    invoke-virtual {v0, v1}, Ljava/lang/StackWalker;->walk(Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/StackTraceElement;

    .line 221
    return-object v0
.end method

.method public blacklist getVirtualThreadContext()Ldalvik/system/VirtualThreadContext;
    .registers 2

    .line 171
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->virtualThreadContext:Ldalvik/system/VirtualThreadContext;

    return-object v0
.end method

.method public blacklist isDone()Z
    .registers 2

    .line 469
    iget-boolean v0, p0, Ljdk/internal/vm/Continuation;->done:Z

    return v0
.end method

.method public blacklist isPreempted()Z
    .registers 2

    .line 477
    iget-boolean v0, p0, Ljdk/internal/vm/Continuation;->preempted:Z

    return v0
.end method

.method protected blacklist onContinue()V
    .registers 1

    .line 462
    return-void
.end method

.method protected blacklist onPinned(Ljdk/internal/vm/Continuation$Pinned;)V
    .registers 5
    .param p1, "reason"    # Ljdk/internal/vm/Continuation$Pinned;

    .line 455
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Pinned: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final blacklist run()V
    .registers 8

    .line 259
    nop

    :goto_1
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->mount()V

    .line 263
    iget-boolean v0, p0, Ljdk/internal/vm/Continuation;->done:Z

    if-nez v0, :cond_ce

    .line 266
    invoke-static {}, Ljdk/internal/vm/Continuation;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    .line 267
    .local v0, "t":Ljava/lang/Thread;
    iget-object v1, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    if-eqz v1, :cond_21

    .line 268
    iget-object v1, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    sget-object v2, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v2, v0}, Ljava/lang/JavaLangAccess;->getContinuation(Ljava/lang/Thread;)Ljdk/internal/vm/Continuation;

    move-result-object v2

    if-ne v1, v2, :cond_1b

    goto :goto_29

    .line 269
    :cond_1b
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 271
    :cond_21
    sget-object v1, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v1, v0}, Ljava/lang/JavaLangAccess;->getContinuation(Ljava/lang/Thread;)Ljdk/internal/vm/Continuation;

    move-result-object v1

    iput-object v1, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    .line 272
    :goto_29
    sget-object v1, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v1, v0, p0}, Ljava/lang/JavaLangAccess;->setContinuation(Ljava/lang/Thread;Ljdk/internal/vm/Continuation;)V

    .line 275
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_30
    iget-object v3, p0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    sget-object v4, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v4}, Ljava/lang/JavaLangAccess;->virtualThreadContinuationScope()Ljdk/internal/vm/ContinuationScope;

    move-result-object v4

    const/4 v5, 0x0

    if-ne v3, v4, :cond_3d

    move v3, v1

    goto :goto_3e

    :cond_3d
    move v3, v5

    .line 277
    .local v3, "isVirtualThread":Z
    :goto_3e
    if-eqz v3, :cond_9d

    .line 280
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->isStarted()Z

    move-result v4

    if-nez v4, :cond_4c

    .line 281
    invoke-static {p0, v5, v3}, Ljdk/internal/vm/Continuation;->enterSpecial(Ljdk/internal/vm/Continuation;ZZ)V

    goto :goto_50

    .line 287
    .end local v3    # "isVirtualThread":Z
    :catchall_4a
    move-exception v3

    goto :goto_a5

    .line 283
    .restart local v3    # "isVirtualThread":Z
    :cond_4c
    nop

    .line 284
    invoke-static {p0, v1, v3}, Ljdk/internal/vm/Continuation;->enterSpecial(Ljdk/internal/vm/Continuation;ZZ)V
    :try_end_50
    .catchall {:try_start_30 .. :try_end_50} :catchall_4a

    .line 287
    .end local v3    # "isVirtualThread":Z
    :goto_50
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->fence()Z

    .line 289
    nop

    .line 290
    :try_start_54
    sget-object v3, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-static {}, Ljdk/internal/vm/Continuation;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v4

    iget-object v5, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    invoke-virtual {v3, v4, v5}, Ljava/lang/JavaLangAccess;->setContinuation(Ljava/lang/Thread;Ljdk/internal/vm/Continuation;)V

    .line 291
    iget-object v3, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    if-eqz v3, :cond_6a

    .line 292
    iget-object v3, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    iput-object v2, v3, Ljdk/internal/vm/Continuation;->child:Ljdk/internal/vm/Continuation;

    goto :goto_6a

    .line 306
    :catchall_68
    move-exception v3

    goto :goto_71

    .line 294
    :cond_6a
    :goto_6a
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->postYieldCleanup()V

    .line 296
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->unmount()V
    :try_end_70
    .catchall {:try_start_54 .. :try_end_70} :catchall_68

    .line 306
    goto :goto_79

    :goto_71
    nop

    .local v3, "e":Ljava/lang/Throwable;
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 307
    .end local v3    # "e":Ljava/lang/Throwable;
    nop

    .line 310
    :goto_79
    nop

    .line 311
    iget-object v1, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    if-eqz v1, :cond_84

    iget-object v1, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    iget-object v3, p0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    if-ne v1, v3, :cond_85

    :cond_84
    goto :goto_98

    .line 316
    :cond_85
    iget-object v1, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    iput-object p0, v1, Ljdk/internal/vm/Continuation;->child:Ljdk/internal/vm/Continuation;

    .line 317
    iget-object v1, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    iget-object v3, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    check-cast v3, Ljdk/internal/vm/ContinuationScope;

    invoke-direct {v1, v3, p0}, Ljdk/internal/vm/Continuation;->yield0(Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)Z

    .line 318
    iget-object v1, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    iput-object v2, v1, Ljdk/internal/vm/Continuation;->child:Ljdk/internal/vm/Continuation;

    .line 320
    .end local v0    # "t":Ljava/lang/Thread;
    goto/16 :goto_1

    .line 312
    .restart local v0    # "t":Ljava/lang/Thread;
    :goto_98
    iput-object v2, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    .line 313
    iput-object v2, p0, Ljdk/internal/vm/Continuation;->yieldInfo:Ljava/lang/Object;

    .line 314
    return-void

    .line 278
    .local v3, "isVirtualThread":Z
    :cond_9d
    :try_start_9d
    new-instance v4, Ljava/lang/IllegalStateException;

    const-string v5, "Scope isn\'t a Virtual Thread Scope"

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "t":Ljava/lang/Thread;
    .end local p0    # "this":Ljdk/internal/vm/Continuation;
    throw v4
    :try_end_a5
    .catchall {:try_start_9d .. :try_end_a5} :catchall_4a

    .line 287
    .end local v3    # "isVirtualThread":Z
    .restart local v0    # "t":Ljava/lang/Thread;
    .restart local p0    # "this":Ljdk/internal/vm/Continuation;
    :goto_a5
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->fence()Z

    .line 289
    nop

    .line 290
    :try_start_a9
    sget-object v4, Ljdk/internal/vm/Continuation;->JLA:Ljava/lang/JavaLangAccess;

    invoke-static {}, Ljdk/internal/vm/Continuation;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v5

    iget-object v6, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    invoke-virtual {v4, v5, v6}, Ljava/lang/JavaLangAccess;->setContinuation(Ljava/lang/Thread;Ljdk/internal/vm/Continuation;)V

    .line 291
    iget-object v4, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    if-eqz v4, :cond_bf

    .line 292
    iget-object v4, p0, Ljdk/internal/vm/Continuation;->parent:Ljdk/internal/vm/Continuation;

    iput-object v2, v4, Ljdk/internal/vm/Continuation;->child:Ljdk/internal/vm/Continuation;

    goto :goto_bf

    .line 306
    :catchall_bd
    move-exception v2

    goto :goto_c6

    .line 294
    :cond_bf
    :goto_bf
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->postYieldCleanup()V

    .line 296
    invoke-direct {p0}, Ljdk/internal/vm/Continuation;->unmount()V
    :try_end_c5
    .catchall {:try_start_a9 .. :try_end_c5} :catchall_bd

    .line 306
    goto :goto_cd

    :goto_c6
    nop

    .local v2, "e":Ljava/lang/Throwable;
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    .line 307
    .end local v2    # "e":Ljava/lang/Throwable;
    :goto_cd
    throw v3

    .line 264
    .end local v0    # "t":Ljava/lang/Thread;
    :cond_ce
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Continuation terminated"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist stackWalker()Ljava/lang/StackWalker;
    .registers 2

    .line 191
    const-class v0, Ljava/lang/StackWalker$Option;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljdk/internal/vm/Continuation;->stackWalker(Ljava/util/Set;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method public blacklist stackWalker(Ljava/util/Set;)Ljava/lang/StackWalker;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;)",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 200
    .local p1, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    iget-object v0, p0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    invoke-virtual {p0, p1, v0}, Ljdk/internal/vm/Continuation;->stackWalker(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method public blacklist stackWalker(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;
    .registers 4
    .param p2, "scope"    # Ljdk/internal/vm/ContinuationScope;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;",
            "Ljdk/internal/vm/ContinuationScope;",
            ")",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 212
    .local p1, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " scope: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljdk/internal/vm/Continuation;->scope:Ljdk/internal/vm/ContinuationScope;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist tryPreempt(Ljava/lang/Thread;)Ljdk/internal/vm/Continuation$PreemptStatus;
    .registers 4
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 542
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not implemented"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
