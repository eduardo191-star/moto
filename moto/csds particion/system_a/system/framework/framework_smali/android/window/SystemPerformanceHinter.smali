.class public Landroid/window/SystemPerformanceHinter;
.super Ljava/lang/Object;
.source "SystemPerformanceHinter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/window/SystemPerformanceHinter$DisplayRootProvider;,
        Landroid/window/SystemPerformanceHinter$NoOpHighPerfSession;,
        Landroid/window/SystemPerformanceHinter$HighPerfSession;,
        Landroid/window/SystemPerformanceHinter$HintFlags;
    }
.end annotation


# static fields
.field public static final blacklist HINT_ADPF:I = 0x4

.field public static final blacklist HINT_ALL:I = 0x7

.field private static final blacklist HINT_GLOBAL:I = 0x5

.field private static final blacklist HINT_NO_OP:I = 0x0

.field private static final blacklist HINT_PER_DISPLAY:I = 0x2

.field public static final blacklist HINT_SF:I = 0x3

.field public static final blacklist HINT_SF_EARLY_WAKEUP:I = 0x1

.field public static final blacklist HINT_SF_FRAME_RATE:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "SystemPerformanceHinter"


# instance fields
.field private final blacklist mActiveSessions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/window/SystemPerformanceHinter$HighPerfSession;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mAdpfSession:Landroid/os/PerformanceHintManager$Session;

.field private blacklist mDisplayRootProvider:Landroid/window/SystemPerformanceHinter$DisplayRootProvider;

.field private final blacklist mPerfHintManager:Landroid/os/PerformanceHintManager;

.field public blacklist mTraceTag:J

.field private final blacklist mTransaction:Landroid/view/SurfaceControl$Transaction;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActiveSessions(Landroid/window/SystemPerformanceHinter;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mendSession(Landroid/window/SystemPerformanceHinter;Landroid/window/SystemPerformanceHinter$HighPerfSession;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/window/SystemPerformanceHinter;->endSession(Landroid/window/SystemPerformanceHinter$HighPerfSession;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mstartSession(Landroid/window/SystemPerformanceHinter;Landroid/window/SystemPerformanceHinter$HighPerfSession;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/window/SystemPerformanceHinter;->startSession(Landroid/window/SystemPerformanceHinter$HighPerfSession;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/window/SystemPerformanceHinter$DisplayRootProvider;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "displayRootProvider"    # Landroid/window/SystemPerformanceHinter$DisplayRootProvider;

    .line 176
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/window/SystemPerformanceHinter;-><init>(Landroid/content/Context;Landroid/window/SystemPerformanceHinter$DisplayRootProvider;Ljava/util/function/Supplier;)V

    .line 177
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/window/SystemPerformanceHinter$DisplayRootProvider;Ljava/util/function/Supplier;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "displayRootProvider"    # Landroid/window/SystemPerformanceHinter$DisplayRootProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/window/SystemPerformanceHinter$DisplayRootProvider;",
            "Ljava/util/function/Supplier<",
            "Landroid/view/SurfaceControl$Transaction;",
            ">;)V"
        }
    .end annotation

    .line 185
    .local p3, "transactionSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Landroid/view/SurfaceControl$Transaction;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 161
    const-wide/16 v0, 0x1000

    iput-wide v0, p0, Landroid/window/SystemPerformanceHinter;->mTraceTag:J

    .line 164
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    .line 186
    iput-object p2, p0, Landroid/window/SystemPerformanceHinter;->mDisplayRootProvider:Landroid/window/SystemPerformanceHinter$DisplayRootProvider;

    .line 187
    const-class v0, Landroid/os/PerformanceHintManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PerformanceHintManager;

    iput-object v0, p0, Landroid/window/SystemPerformanceHinter;->mPerfHintManager:Landroid/os/PerformanceHintManager;

    .line 188
    if-eqz p3, :cond_23

    .line 189
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceControl$Transaction;

    goto :goto_28

    .line 190
    :cond_23
    new-instance v0, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v0}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    :goto_28
    iput-object v0, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    .line 191
    return-void
.end method

.method private blacklist asyncTraceBegin(II)V
    .registers 9
    .param p1, "flag"    # I
    .param p2, "displayId"    # I

    .line 381
    packed-switch p1, :pswitch_data_4a

    .line 385
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PerfHint-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    .line 384
    :pswitch_17
    const-string v0, "PerfHint-adpf"

    goto :goto_1f

    .line 383
    :pswitch_1a
    const-string v0, "PerfHint-framerate"

    goto :goto_1f

    .line 382
    :pswitch_1d
    const-string v0, "PerfHint-early_wakeup"

    .line 385
    :goto_1f
    nop

    .line 387
    .local v0, "prefix":Ljava/lang/String;
    const/4 v1, -0x1

    if-eq p2, v1, :cond_3b

    .line 388
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3c

    :cond_3b
    move-object v1, v0

    .line 389
    .local v1, "name":Ljava/lang/String;
    :goto_3c
    iget-wide v2, p0, Landroid/window/SystemPerformanceHinter;->mTraceTag:J

    .line 390
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    xor-int/2addr v4, p1

    .line 389
    const-string v5, "SystemPerformanceHinter"

    invoke-static {v2, v3, v5, v1, v4}, Landroid/os/Trace;->asyncTraceForTrackBegin(JLjava/lang/String;Ljava/lang/String;I)V

    .line 391
    return-void

    nop

    :pswitch_data_4a
    .packed-switch 0x1
        :pswitch_1d
        :pswitch_1a
        :pswitch_3
        :pswitch_17
    .end packed-switch
.end method

.method private blacklist asyncTraceEnd(I)V
    .registers 6
    .param p1, "flag"    # I

    .line 394
    iget-wide v0, p0, Landroid/window/SystemPerformanceHinter;->mTraceTag:J

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    xor-int/2addr v2, p1

    const-string v3, "SystemPerformanceHinter"

    invoke-static {v0, v1, v3, v2}, Landroid/os/Trace;->asyncTraceForTrackEnd(JLjava/lang/String;I)V

    .line 395
    return-void
.end method

.method private blacklist calculateActiveHintFlags(I)I
    .registers 5
    .param p1, "filterFlags"    # I

    .line 357
    const/4 v0, 0x0

    .line 358
    .local v0, "flags":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1b

    .line 359
    iget-object v2, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/window/SystemPerformanceHinter$HighPerfSession;

    invoke-static {v2}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgethintFlags(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v2

    and-int/2addr v2, p1

    or-int/2addr v0, v2

    .line 358
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 361
    .end local v1    # "i":I
    :cond_1b
    return v0
.end method

.method private blacklist calculateActiveHintFlagsForDisplay(II)I
    .registers 7
    .param p1, "filterFlags"    # I
    .param p2, "displayId"    # I

    .line 370
    const/4 v0, 0x0

    .line 371
    .local v0, "flags":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget-object v2, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_29

    .line 372
    iget-object v2, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/window/SystemPerformanceHinter$HighPerfSession;

    .line 373
    .local v2, "session":Landroid/window/SystemPerformanceHinter$HighPerfSession;
    invoke-static {v2}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v3

    if-ne v3, p2, :cond_26

    .line 374
    iget-object v3, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/window/SystemPerformanceHinter$HighPerfSession;

    invoke-static {v3}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgethintFlags(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v3

    and-int/2addr v3, p1

    or-int/2addr v0, v3

    .line 371
    .end local v2    # "session":Landroid/window/SystemPerformanceHinter$HighPerfSession;
    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 377
    .end local v1    # "i":I
    :cond_29
    return v0
.end method

.method private blacklist endSession(Landroid/window/SystemPerformanceHinter$HighPerfSession;)V
    .registers 12
    .param p1, "session"    # Landroid/window/SystemPerformanceHinter$HighPerfSession;

    .line 291
    invoke-virtual {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->asyncTraceEnd()Z

    move-result v0

    .line 292
    .local v0, "isTraceEnabled":Z
    const/4 v1, 0x5

    invoke-direct {p0, v1}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlags(I)I

    move-result v2

    .line 293
    .local v2, "oldGlobalFlags":I
    invoke-static {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v3

    const/4 v4, 0x2

    invoke-direct {p0, v4, v3}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlagsForDisplay(II)I

    move-result v3

    .line 295
    .local v3, "oldPerDisplayFlags":I
    iget-object v5, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 296
    invoke-direct {p0, v1}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlags(I)I

    move-result v1

    .line 297
    .local v1, "newGlobalFlags":I
    invoke-static {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v5

    invoke-direct {p0, v4, v5}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlagsForDisplay(II)I

    move-result v5

    .line 300
    .local v5, "newPerDisplayFlags":I
    const/4 v6, 0x0

    .line 302
    .local v6, "transactionChanged":Z
    invoke-direct {p0, v3, v5, v4}, Landroid/window/SystemPerformanceHinter;->nowDisabled(III)Z

    move-result v7

    if-eqz v7, :cond_45

    .line 303
    iget-object v7, p0, Landroid/window/SystemPerformanceHinter;->mDisplayRootProvider:Landroid/window/SystemPerformanceHinter$DisplayRootProvider;

    invoke-static {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v8

    invoke-interface {v7, v8}, Landroid/window/SystemPerformanceHinter$DisplayRootProvider;->getRootForDisplay(I)Landroid/view/SurfaceControl;

    move-result-object v7

    .line 305
    .local v7, "displaySurfaceControl":Landroid/view/SurfaceControl;
    iget-object v8, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    const/4 v9, 0x0

    invoke-virtual {v8, v7, v9}, Landroid/view/SurfaceControl$Transaction;->setFrameRateSelectionStrategy(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 310
    iget-object v8, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v8, v7, v9, v9}, Landroid/view/SurfaceControl$Transaction;->setFrameRateCategory(Landroid/view/SurfaceControl;IZ)Landroid/view/SurfaceControl$Transaction;

    .line 312
    const/4 v6, 0x1

    .line 313
    if-eqz v0, :cond_45

    .line 314
    invoke-direct {p0, v4}, Landroid/window/SystemPerformanceHinter;->asyncTraceEnd(I)V

    .line 319
    .end local v7    # "displaySurfaceControl":Landroid/view/SurfaceControl;
    :cond_45
    const/4 v7, 0x1

    invoke-direct {p0, v2, v1, v7}, Landroid/window/SystemPerformanceHinter;->nowDisabled(III)Z

    move-result v8

    if-eqz v8, :cond_57

    .line 320
    iget-object v8, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v8}, Landroid/view/SurfaceControl$Transaction;->setEarlyWakeupEnd()Landroid/view/SurfaceControl$Transaction;

    .line 321
    const/4 v6, 0x1

    .line 322
    if-eqz v0, :cond_57

    .line 323
    invoke-direct {p0, v7}, Landroid/window/SystemPerformanceHinter;->asyncTraceEnd(I)V

    .line 326
    :cond_57
    const/4 v7, 0x4

    invoke-direct {p0, v2, v1, v7}, Landroid/window/SystemPerformanceHinter;->nowDisabled(III)Z

    move-result v8

    if-eqz v8, :cond_68

    .line 327
    iget-object v8, p0, Landroid/window/SystemPerformanceHinter;->mAdpfSession:Landroid/os/PerformanceHintManager$Session;

    invoke-virtual {v8, v4}, Landroid/os/PerformanceHintManager$Session;->sendHint(I)V

    .line 328
    if-eqz v0, :cond_68

    .line 329
    invoke-direct {p0, v7}, Landroid/window/SystemPerformanceHinter;->asyncTraceEnd(I)V

    .line 332
    :cond_68
    if-eqz v6, :cond_6f

    .line 333
    iget-object v4, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v4}, Landroid/view/SurfaceControl$Transaction;->applyAsyncUnsafe()V

    .line 335
    :cond_6f
    return-void
.end method

.method private blacklist nowDisabled(III)Z
    .registers 5
    .param p1, "oldFlags"    # I
    .param p2, "newFlags"    # I
    .param p3, "checkFlags"    # I

    .line 350
    and-int v0, p1, p3

    if-eqz v0, :cond_a

    and-int v0, p2, p3

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private blacklist nowEnabled(III)Z
    .registers 5
    .param p1, "oldFlags"    # I
    .param p2, "newFlags"    # I
    .param p3, "checkFlags"    # I

    .line 342
    and-int v0, p1, p3

    if-nez v0, :cond_a

    and-int v0, p2, p3

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private blacklist startSession(Landroid/window/SystemPerformanceHinter$HighPerfSession;)V
    .registers 14
    .param p1, "session"    # Landroid/window/SystemPerformanceHinter$HighPerfSession;

    .line 241
    invoke-virtual {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->asyncTraceBegin()Z

    move-result v0

    .line 242
    .local v0, "isTraceEnabled":Z
    const/4 v1, 0x5

    invoke-direct {p0, v1}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlags(I)I

    move-result v2

    .line 243
    .local v2, "oldGlobalFlags":I
    invoke-static {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v3

    const/4 v4, 0x2

    invoke-direct {p0, v4, v3}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlagsForDisplay(II)I

    move-result v3

    .line 245
    .local v3, "oldPerDisplayFlags":I
    iget-object v5, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    invoke-direct {p0, v1}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlags(I)I

    move-result v5

    .line 247
    .local v5, "newGlobalFlags":I
    invoke-static {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v6

    invoke-direct {p0, v4, v6}, Landroid/window/SystemPerformanceHinter;->calculateActiveHintFlagsForDisplay(II)I

    move-result v6

    .line 250
    .local v6, "newPerDisplayFlags":I
    const/4 v7, 0x0

    .line 252
    .local v7, "transactionChanged":Z
    invoke-direct {p0, v3, v6, v4}, Landroid/window/SystemPerformanceHinter;->nowEnabled(III)Z

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v8, :cond_4a

    .line 253
    iget-object v8, p0, Landroid/window/SystemPerformanceHinter;->mDisplayRootProvider:Landroid/window/SystemPerformanceHinter$DisplayRootProvider;

    invoke-static {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v11

    invoke-interface {v8, v11}, Landroid/window/SystemPerformanceHinter$DisplayRootProvider;->getRootForDisplay(I)Landroid/view/SurfaceControl;

    move-result-object v8

    .line 255
    .local v8, "displaySurfaceControl":Landroid/view/SurfaceControl;
    iget-object v11, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v11, v8, v10}, Landroid/view/SurfaceControl$Transaction;->setFrameRateSelectionStrategy(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 260
    iget-object v11, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v11, v8, v1, v9}, Landroid/view/SurfaceControl$Transaction;->setFrameRateCategory(Landroid/view/SurfaceControl;IZ)Landroid/view/SurfaceControl$Transaction;

    .line 262
    const/4 v7, 0x1

    .line 263
    if-eqz v0, :cond_4a

    .line 264
    invoke-static {p1}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v1

    invoke-direct {p0, v4, v1}, Landroid/window/SystemPerformanceHinter;->asyncTraceBegin(II)V

    .line 269
    .end local v8    # "displaySurfaceControl":Landroid/view/SurfaceControl;
    :cond_4a
    invoke-direct {p0, v2, v5, v10}, Landroid/window/SystemPerformanceHinter;->nowEnabled(III)Z

    move-result v1

    const/4 v4, -0x1

    if-eqz v1, :cond_5c

    .line 270
    iget-object v1, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->setEarlyWakeupStart()Landroid/view/SurfaceControl$Transaction;

    .line 271
    const/4 v7, 0x1

    .line 272
    if-eqz v0, :cond_5c

    .line 273
    invoke-direct {p0, v10, v4}, Landroid/window/SystemPerformanceHinter;->asyncTraceBegin(II)V

    .line 276
    :cond_5c
    const/4 v1, 0x4

    invoke-direct {p0, v2, v5, v1}, Landroid/window/SystemPerformanceHinter;->nowEnabled(III)Z

    move-result v8

    if-eqz v8, :cond_6d

    .line 277
    iget-object v8, p0, Landroid/window/SystemPerformanceHinter;->mAdpfSession:Landroid/os/PerformanceHintManager$Session;

    invoke-virtual {v8, v9}, Landroid/os/PerformanceHintManager$Session;->sendHint(I)V

    .line 278
    if-eqz v0, :cond_6d

    .line 279
    invoke-direct {p0, v1, v4}, Landroid/window/SystemPerformanceHinter;->asyncTraceBegin(II)V

    .line 282
    :cond_6d
    if-eqz v7, :cond_74

    .line 283
    iget-object v1, p0, Landroid/window/SystemPerformanceHinter;->mTransaction:Landroid/view/SurfaceControl$Transaction;

    invoke-virtual {v1}, Landroid/view/SurfaceControl$Transaction;->applyAsyncUnsafe()V

    .line 285
    :cond_74
    return-void
.end method


# virtual methods
.method public blacklist createSession(IILjava/lang/String;)Landroid/window/SystemPerformanceHinter$HighPerfSession;
    .registers 7
    .param p1, "hintFlags"    # I
    .param p2, "displayId"    # I
    .param p3, "reason"    # Ljava/lang/String;

    .line 205
    if-eqz p1, :cond_6c

    .line 208
    iget-object v0, p0, Landroid/window/SystemPerformanceHinter;->mDisplayRootProvider:Landroid/window/SystemPerformanceHinter$DisplayRootProvider;

    if-nez v0, :cond_13

    and-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_b

    goto :goto_13

    .line 209
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Using SF frame rate hints requires a valid display root provider"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 212
    :cond_13
    :goto_13
    iget-object v0, p0, Landroid/window/SystemPerformanceHinter;->mAdpfSession:Landroid/os/PerformanceHintManager$Session;

    if-nez v0, :cond_24

    and-int/lit8 v0, p1, 0x4

    if-nez v0, :cond_1c

    goto :goto_24

    .line 213
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Using ADPF hints requires an ADPF session"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 215
    :cond_24
    :goto_24
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_66

    .line 216
    iget-object v0, p0, Landroid/window/SystemPerformanceHinter;->mDisplayRootProvider:Landroid/window/SystemPerformanceHinter$DisplayRootProvider;

    invoke-interface {v0, p2}, Landroid/window/SystemPerformanceHinter$DisplayRootProvider;->getRootForDisplay(I)Landroid/view/SurfaceControl;

    move-result-object v0

    if-nez v0, :cond_66

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No display root for displayId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemPerformanceHinter"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PerfHint-NoDisplayRoot: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->instant(JLjava/lang/String;)V

    .line 221
    new-instance v0, Landroid/window/SystemPerformanceHinter$NoOpHighPerfSession;

    invoke-direct {v0, p0}, Landroid/window/SystemPerformanceHinter$NoOpHighPerfSession;-><init>(Landroid/window/SystemPerformanceHinter;)V

    return-object v0

    .line 224
    :cond_66
    new-instance v0, Landroid/window/SystemPerformanceHinter$HighPerfSession;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/window/SystemPerformanceHinter$HighPerfSession;-><init>(Landroid/window/SystemPerformanceHinter;IILjava/lang/String;)V

    return-object v0

    .line 206
    :cond_6c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not allow empty hint flags"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 8
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 401
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 402
    .local v0, "innerPrefix":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "SystemPerformanceHinter"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 403
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "Active sessions ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "):"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 404
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_56
    iget-object v2, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_a3

    .line 405
    iget-object v2, p0, Landroid/window/SystemPerformanceHinter;->mActiveSessions:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/window/SystemPerformanceHinter$HighPerfSession;

    .line 406
    .local v2, "s":Landroid/window/SystemPerformanceHinter$HighPerfSession;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  reason="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetreason(Landroid/window/SystemPerformanceHinter$HighPerfSession;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " flags="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgethintFlags(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " display="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgetdisplayId(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 404
    .end local v2    # "s":Landroid/window/SystemPerformanceHinter$HighPerfSession;
    add-int/lit8 v1, v1, 0x1

    goto :goto_56

    .line 410
    .end local v1    # "i":I
    :cond_a3
    return-void
.end method

.method public blacklist setAdpfSession(Landroid/os/PerformanceHintManager$Session;)V
    .registers 2
    .param p1, "adpfSession"    # Landroid/os/PerformanceHintManager$Session;

    .line 199
    iput-object p1, p0, Landroid/window/SystemPerformanceHinter;->mAdpfSession:Landroid/os/PerformanceHintManager$Session;

    .line 200
    return-void
.end method

.method public blacklist startSession(IILjava/lang/String;)Landroid/window/SystemPerformanceHinter$HighPerfSession;
    .registers 6
    .param p1, "hintFlags"    # I
    .param p2, "displayId"    # I
    .param p3, "reason"    # Ljava/lang/String;

    .line 232
    invoke-virtual {p0, p1, p2, p3}, Landroid/window/SystemPerformanceHinter;->createSession(IILjava/lang/String;)Landroid/window/SystemPerformanceHinter$HighPerfSession;

    move-result-object v0

    .line 233
    .local v0, "session":Landroid/window/SystemPerformanceHinter$HighPerfSession;
    invoke-static {v0}, Landroid/window/SystemPerformanceHinter$HighPerfSession;->-$$Nest$fgethintFlags(Landroid/window/SystemPerformanceHinter$HighPerfSession;)I

    move-result v1

    if-eqz v1, :cond_d

    .line 234
    invoke-direct {p0, v0}, Landroid/window/SystemPerformanceHinter;->startSession(Landroid/window/SystemPerformanceHinter$HighPerfSession;)V

    .line 236
    :cond_d
    return-object v0
.end method
