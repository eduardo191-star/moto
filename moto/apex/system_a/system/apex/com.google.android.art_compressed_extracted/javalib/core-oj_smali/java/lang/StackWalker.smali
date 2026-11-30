.class public final Ljava/lang/StackWalker;
.super Ljava/lang/Object;
.source "StackWalker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/StackWalker$Option;,
        Ljava/lang/StackWalker$ExtendedOption;,
        Ljava/lang/StackWalker$StackFrame;
    }
.end annotation


# static fields
.field static final blacklist DEFAULT_EMPTY_OPTION:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist DEFAULT_WALKER:Ljava/lang/StackWalker;


# instance fields
.field private final blacklist contScope:Ljdk/internal/vm/ContinuationScope;

.field private final blacklist continuation:Ljdk/internal/vm/Continuation;

.field private final blacklist estimateDepth:I

.field private final blacklist extendedOption:Ljava/lang/StackWalker$ExtendedOption;

.field private final blacklist options:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;"
        }
    .end annotation
.end field

.field final blacklist retainClassRef:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 297
    const-class v0, Ljava/lang/StackWalker$Option;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    sput-object v0, Ljava/lang/StackWalker;->DEFAULT_EMPTY_OPTION:Ljava/util/EnumSet;

    .line 299
    new-instance v0, Ljava/lang/StackWalker;

    sget-object v1, Ljava/lang/StackWalker;->DEFAULT_EMPTY_OPTION:Ljava/util/EnumSet;

    invoke-direct {v0, v1}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;)V

    sput-object v0, Ljava/lang/StackWalker;->DEFAULT_WALKER:Ljava/lang/StackWalker;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/EnumSet;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;)V"
        }
    .end annotation

    .line 480
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    .end local p1    # "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .local v1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    .line 481
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/EnumSet;I)V
    .registers 9
    .param p2, "estimateDepth"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;I)V"
        }
    .end annotation

    .line 489
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .end local p1    # "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .end local p2    # "estimateDepth":I
    .local v1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .local v2, "estimateDepth":I
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    .line 490
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V
    .registers 7
    .param p2, "estimateDepth"    # I
    .param p3, "extendedOption"    # Ljava/lang/StackWalker$ExtendedOption;
    .param p4, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .param p5, "continuation"    # Ljdk/internal/vm/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;I",
            "Ljava/lang/StackWalker$ExtendedOption;",
            "Ljdk/internal/vm/ContinuationScope;",
            "Ljdk/internal/vm/Continuation;",
            ")V"
        }
    .end annotation

    .line 504
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 505
    iput-object p1, p0, Ljava/lang/StackWalker;->options:Ljava/util/Set;

    .line 506
    iput p2, p0, Ljava/lang/StackWalker;->estimateDepth:I

    .line 507
    iput-object p3, p0, Ljava/lang/StackWalker;->extendedOption:Ljava/lang/StackWalker$ExtendedOption;

    .line 508
    sget-object v0, Ljava/lang/StackWalker$Option;->RETAIN_CLASS_REFERENCE:Ljava/lang/StackWalker$Option;

    invoke-virtual {p0, v0}, Ljava/lang/StackWalker;->hasOption(Ljava/lang/StackWalker$Option;)Z

    move-result v0

    iput-boolean v0, p0, Ljava/lang/StackWalker;->retainClassRef:Z

    .line 509
    iput-object p4, p0, Ljava/lang/StackWalker;->contScope:Ljdk/internal/vm/ContinuationScope;

    .line 510
    iput-object p5, p0, Ljava/lang/StackWalker;->continuation:Ljdk/internal/vm/Continuation;

    .line 511
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/EnumSet;ILjdk/internal/vm/ContinuationScope;)V
    .registers 10
    .param p2, "estimateDepth"    # I
    .param p3, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;I",
            "Ljdk/internal/vm/ContinuationScope;",
            ")V"
        }
    .end annotation

    .line 492
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    .end local p1    # "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .end local p2    # "estimateDepth":I
    .end local p3    # "contScope":Ljdk/internal/vm/ContinuationScope;
    .local v1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .local v2, "estimateDepth":I
    .local v4, "contScope":Ljdk/internal/vm/ContinuationScope;
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    .line 493
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/EnumSet;ILjdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V
    .registers 11
    .param p2, "estimateDepth"    # I
    .param p3, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .param p4, "continuation"    # Ljdk/internal/vm/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;I",
            "Ljdk/internal/vm/ContinuationScope;",
            "Ljdk/internal/vm/Continuation;",
            ")V"
        }
    .end annotation

    .line 498
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move-object v5, p4

    .end local p1    # "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .end local p2    # "estimateDepth":I
    .end local p3    # "contScope":Ljdk/internal/vm/ContinuationScope;
    .end local p4    # "continuation":Ljdk/internal/vm/Continuation;
    .local v1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .local v2, "estimateDepth":I
    .local v4, "contScope":Ljdk/internal/vm/ContinuationScope;
    .local v5, "continuation":Ljdk/internal/vm/Continuation;
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    .line 499
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/EnumSet;Ljdk/internal/vm/ContinuationScope;)V
    .registers 9
    .param p2, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;",
            "Ljdk/internal/vm/ContinuationScope;",
            ")V"
        }
    .end annotation

    .line 483
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    .end local p1    # "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .end local p2    # "contScope":Ljdk/internal/vm/ContinuationScope;
    .local v1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .local v4, "contScope":Ljdk/internal/vm/ContinuationScope;
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    .line 484
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/EnumSet;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V
    .registers 10
    .param p2, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .param p3, "continuation"    # Ljdk/internal/vm/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;",
            "Ljdk/internal/vm/ContinuationScope;",
            "Ljdk/internal/vm/Continuation;",
            ")V"
        }
    .end annotation

    .line 486
    .local p1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    .end local p1    # "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .end local p2    # "contScope":Ljdk/internal/vm/ContinuationScope;
    .end local p3    # "continuation":Ljdk/internal/vm/Continuation;
    .local v1, "options":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    .local v4, "contScope":Ljdk/internal/vm/ContinuationScope;
    .local v5, "continuation":Ljdk/internal/vm/Continuation;
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    .line 487
    return-void
.end method

.method private static blacklist checkPermission(Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;)V"
        }
    .end annotation

    .line 514
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 517
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_1b

    .line 518
    sget-object v1, Ljava/lang/StackWalker$Option;->RETAIN_CLASS_REFERENCE:Ljava/lang/StackWalker$Option;

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 519
    new-instance v1, Ljava/lang/RuntimePermission;

    const-string v2, "getStackWalkerWithClassReference"

    invoke-direct {v1, v2}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 522
    :cond_1b
    return-void
.end method

.method public static whitelist test-api getInstance()Ljava/lang/StackWalker;
    .registers 1

    .line 323
    sget-object v0, Ljava/lang/StackWalker;->DEFAULT_WALKER:Ljava/lang/StackWalker;

    return-object v0
.end method

.method public static whitelist test-api getInstance(Ljava/lang/StackWalker$Option;)Ljava/lang/StackWalker;
    .registers 2
    .param p0, "option"    # Ljava/lang/StackWalker$Option;

    .line 362
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/lang/StackWalker$Option;

    invoke-static {p0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/StackWalker;->getInstance(Ljava/util/Set;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method static blacklist getInstance(Ljava/lang/StackWalker$Option;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;
    .registers 3
    .param p0, "option"    # Ljava/lang/StackWalker$Option;
    .param p1, "contScope"    # Ljdk/internal/vm/ContinuationScope;

    .line 384
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/lang/StackWalker$Option;

    invoke-static {p0}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/lang/StackWalker;->getInstance(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api getInstance(Ljava/util/Set;)Ljava/lang/StackWalker;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;)",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 408
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljava/lang/StackWalker;->getInstance(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api getInstance(Ljava/util/Set;I)Ljava/lang/StackWalker;
    .registers 4
    .param p1, "estimateDepth"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;I)",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 470
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    if-lez p1, :cond_f

    .line 473
    invoke-static {p0}, Ljava/lang/StackWalker;->toEnumSet(Ljava/util/Set;)Ljava/util/EnumSet;

    move-result-object v0

    .line 474
    .local v0, "optionSet":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    invoke-static {v0}, Ljava/lang/StackWalker;->checkPermission(Ljava/util/Set;)V

    .line 475
    new-instance v1, Ljava/lang/StackWalker;

    invoke-direct {v1, v0, p1}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;I)V

    return-object v1

    .line 471
    .end local v0    # "optionSet":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "estimateDepth must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist getInstance(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;
    .registers 4
    .param p1, "contScope"    # Ljdk/internal/vm/ContinuationScope;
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

    .line 433
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    if-nez p1, :cond_b

    .line 434
    sget-object v0, Ljava/lang/StackWalker;->DEFAULT_WALKER:Ljava/lang/StackWalker;

    return-object v0

    .line 437
    :cond_b
    invoke-static {p0}, Ljava/lang/StackWalker;->toEnumSet(Ljava/util/Set;)Ljava/util/EnumSet;

    move-result-object v0

    .line 438
    .local v0, "optionSet":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    invoke-static {v0}, Ljava/lang/StackWalker;->checkPermission(Ljava/util/Set;)V

    .line 439
    new-instance v1, Ljava/lang/StackWalker;

    invoke-direct {v1, v0, p1}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;Ljdk/internal/vm/ContinuationScope;)V

    return-object v1
.end method

.method static blacklist getInstance(Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;
    .registers 2
    .param p0, "contScope"    # Ljdk/internal/vm/ContinuationScope;

    .line 341
    const-class v0, Ljava/lang/StackWalker$Option;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0, p0}, Ljava/lang/StackWalker;->getInstance(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$forEach$0(Ljava/util/function/Consumer;Ljava/util/stream/Stream;)Ljava/lang/Object;
    .registers 3
    .param p0, "action"    # Ljava/util/function/Consumer;
    .param p1, "s"    # Ljava/util/stream/Stream;

    .line 613
    invoke-interface {p1, p0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 614
    const/4 v0, 0x0

    return-object v0
.end method

.method static blacklist newInstance(Ljava/util/Set;Ljava/lang/StackWalker$ExtendedOption;)Ljava/lang/StackWalker;
    .registers 3
    .param p1, "extendedOption"    # Ljava/lang/StackWalker$ExtendedOption;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;",
            "Ljava/lang/StackWalker$ExtendedOption;",
            ")",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 704
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Ljava/lang/StackWalker;->newInstance(Ljava/util/Set;Ljava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method static blacklist newInstance(Ljava/util/Set;Ljava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;
    .registers 9
    .param p1, "extendedOption"    # Ljava/lang/StackWalker$ExtendedOption;
    .param p2, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;",
            "Ljava/lang/StackWalker$ExtendedOption;",
            "Ljdk/internal/vm/ContinuationScope;",
            ")",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 708
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    invoke-static {p0}, Ljava/lang/StackWalker;->toEnumSet(Ljava/util/Set;)Ljava/util/EnumSet;

    move-result-object v1

    .line 709
    .local v1, "optionSet":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    invoke-static {v1}, Ljava/lang/StackWalker;->checkPermission(Ljava/util/Set;)V

    .line 710
    new-instance v0, Ljava/lang/StackWalker;

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    move-object v4, p2

    .end local p1    # "extendedOption":Ljava/lang/StackWalker$ExtendedOption;
    .end local p2    # "contScope":Ljdk/internal/vm/ContinuationScope;
    .local v3, "extendedOption":Ljava/lang/StackWalker$ExtendedOption;
    .local v4, "contScope":Ljdk/internal/vm/ContinuationScope;
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    return-object v0
.end method

.method static blacklist newInstance(Ljava/util/Set;Ljava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)Ljava/lang/StackWalker;
    .registers 10
    .param p1, "extendedOption"    # Ljava/lang/StackWalker$ExtendedOption;
    .param p2, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .param p3, "continuation"    # Ljdk/internal/vm/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;",
            "Ljava/lang/StackWalker$ExtendedOption;",
            "Ljdk/internal/vm/ContinuationScope;",
            "Ljdk/internal/vm/Continuation;",
            ")",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 714
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    invoke-static {p0}, Ljava/lang/StackWalker;->toEnumSet(Ljava/util/Set;)Ljava/util/EnumSet;

    move-result-object v1

    .line 715
    .local v1, "optionSet":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Ljava/lang/StackWalker$Option;>;"
    invoke-static {v1}, Ljava/lang/StackWalker;->checkPermission(Ljava/util/Set;)V

    .line 716
    new-instance v0, Ljava/lang/StackWalker;

    const/4 v2, 0x0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .end local p1    # "extendedOption":Ljava/lang/StackWalker$ExtendedOption;
    .end local p2    # "contScope":Ljdk/internal/vm/ContinuationScope;
    .end local p3    # "continuation":Ljdk/internal/vm/Continuation;
    .local v3, "extendedOption":Ljava/lang/StackWalker$ExtendedOption;
    .local v4, "contScope":Ljdk/internal/vm/ContinuationScope;
    .local v5, "continuation":Ljdk/internal/vm/Continuation;
    invoke-direct/range {v0 .. v5}, Ljava/lang/StackWalker;-><init>(Ljava/util/EnumSet;ILjava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)V

    return-object v0
.end method

.method private static blacklist toEnumSet(Ljava/util/Set;)Ljava/util/EnumSet;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;)",
            "Ljava/util/EnumSet<",
            "Ljava/lang/StackWalker$Option;",
            ">;"
        }
    .end annotation

    .line 528
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 529
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 530
    sget-object v0, Ljava/lang/StackWalker;->DEFAULT_EMPTY_OPTION:Ljava/util/EnumSet;

    return-object v0

    .line 532
    :cond_c
    invoke-static {p0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method blacklist estimateDepth()I
    .registers 2

    .line 720
    iget v0, p0, Ljava/lang/StackWalker;->estimateDepth:I

    return v0
.end method

.method public whitelist test-api forEach(Ljava/util/function/Consumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-",
            "Ljava/lang/StackWalker$StackFrame;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljdk/internal/reflect/CallerSensitive;
    .end annotation

    .line 611
    .local p1, "action":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/StackWalker$StackFrame;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    new-instance v0, Ljava/lang/StackWalker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Ljava/lang/StackWalker$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;)V

    invoke-static {p0, v0}, Ljava/lang/StackStreamFactory;->makeStackTraverser(Ljava/lang/StackWalker;Ljava/util/function/Function;)Ljava/lang/StackStreamFactory$StackFrameTraverser;

    move-result-object v0

    .line 615
    invoke-virtual {v0}, Ljava/lang/StackStreamFactory$AbstractStackWalker;->walk()Ljava/lang/Object;

    .line 616
    return-void
.end method

.method public whitelist test-api getCallerClass()Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation runtime Ljdk/internal/reflect/CallerSensitive;
    .end annotation

    .line 690
    iget-boolean v0, p0, Ljava/lang/StackWalker;->retainClassRef:Z

    if-eqz v0, :cond_19

    .line 694
    iget-object v0, p0, Ljava/lang/StackWalker;->continuation:Ljdk/internal/vm/Continuation;

    if-nez v0, :cond_11

    .line 698
    invoke-static {p0}, Ljava/lang/StackStreamFactory;->makeCallerFinder(Ljava/lang/StackWalker;)Ljava/lang/StackStreamFactory$CallerClassFinder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StackStreamFactory$CallerClassFinder;->findCaller()Ljava/lang/Class;

    move-result-object v0

    return-object v0

    .line 695
    :cond_11
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This stack walker walks a continuation"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 691
    :cond_19
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This stack walker does not have RETAIN_CLASS_REFERENCE access"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist getContScope()Ljdk/internal/vm/ContinuationScope;
    .registers 2

    .line 732
    iget-object v0, p0, Ljava/lang/StackWalker;->contScope:Ljdk/internal/vm/ContinuationScope;

    return-object v0
.end method

.method blacklist getContinuation()Ljdk/internal/vm/Continuation;
    .registers 2

    .line 736
    iget-object v0, p0, Ljava/lang/StackWalker;->continuation:Ljdk/internal/vm/Continuation;

    return-object v0
.end method

.method blacklist hasLocalsOperandsOption()Z
    .registers 3

    .line 728
    iget-object v0, p0, Ljava/lang/StackWalker;->extendedOption:Ljava/lang/StackWalker$ExtendedOption;

    sget-object v1, Ljava/lang/StackWalker$ExtendedOption;->LOCALS_AND_OPERANDS:Ljava/lang/StackWalker$ExtendedOption;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method blacklist hasOption(Ljava/lang/StackWalker$Option;)Z
    .registers 3
    .param p1, "option"    # Ljava/lang/StackWalker$Option;

    .line 724
    iget-object v0, p0, Ljava/lang/StackWalker;->options:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api walk(Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "-",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/StackWalker$StackFrame;",
            ">;+TT;>;)TT;"
        }
    .end annotation

    .annotation runtime Ljdk/internal/reflect/CallerSensitive;
    .end annotation

    .line 591
    .local p1, "function":Ljava/util/function/Function;, "Ljava/util/function/Function<-Ljava/util/stream/Stream<Ljava/lang/StackWalker$StackFrame;>;+TT;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    invoke-static {p0, p1}, Ljava/lang/StackStreamFactory;->makeStackTraverser(Ljava/lang/StackWalker;Ljava/util/function/Function;)Ljava/lang/StackStreamFactory$StackFrameTraverser;

    move-result-object v0

    .line 593
    invoke-virtual {v0}, Ljava/lang/StackStreamFactory$AbstractStackWalker;->walk()Ljava/lang/Object;

    move-result-object v0

    .line 592
    return-object v0
.end method
