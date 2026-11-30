.class abstract Ljdk/internal/vm/ThreadContainers$RootContainer;
.super Ljdk/internal/vm/ThreadContainer;
.source "ThreadContainers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/vm/ThreadContainers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "RootContainer"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;,
        Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;
    }
.end annotation


# direct methods
.method protected constructor blacklist <init>()V
    .registers 2

    .line 212
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljdk/internal/vm/ThreadContainer;-><init>(Z)V

    .line 213
    return-void
.end method

.method static synthetic blacklist lambda$platformThreads$0(Ljava/lang/Thread;)Z
    .registers 2
    .param p0, "t"    # Ljava/lang/Thread;

    .line 237
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->-$$Nest$sfgetJLA()Ljava/lang/JavaLangAccess;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->threadContainer(Ljava/lang/Thread;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method


# virtual methods
.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 220
    const-string v0, "<root>"

    return-object v0
.end method

.method public blacklist parent()Ljdk/internal/vm/ThreadContainer;
    .registers 2

    .line 216
    const/4 v0, 0x0

    return-object v0
.end method

.method protected blacklist platformThreads()Ljava/util/stream/Stream;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 236
    invoke-static {}, Ljdk/internal/vm/ThreadContainers;->-$$Nest$sfgetJLA()Ljava/lang/JavaLangAccess;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/JavaLangAccess;->getAllThreads()[Ljava/lang/Thread;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/ThreadContainers$RootContainer$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Ljdk/internal/vm/ThreadContainers$RootContainer$$ExternalSyntheticLambda0;-><init>()V

    .line 237
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 236
    return-object v0
.end method

.method public blacklist previous()Ljdk/internal/vm/StackableScope;
    .registers 2

    .line 224
    const/4 v0, 0x0

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 228
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
