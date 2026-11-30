.class interface abstract Ljava/lang/LiveStackFrame;
.super Ljava/lang/Object;
.source "LiveStackFrame.java"

# interfaces
.implements Ljava/lang/StackWalker$StackFrame;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/LiveStackFrame$PrimitiveSlot;
    }
.end annotation


# direct methods
.method public static blacklist getStackWalker()Ljava/lang/StackWalker;
    .registers 1

    .line 161
    const-class v0, Ljava/lang/StackWalker$Option;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/LiveStackFrame;->getStackWalker(Ljava/util/Set;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getStackWalker(Ljava/util/Set;)Ljava/lang/StackWalker;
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

    .line 182
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljava/lang/LiveStackFrame;->getStackWalker(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getStackWalker(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;
    .registers 5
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

    .line 205
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 206
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_10

    .line 207
    new-instance v1, Ljava/lang/RuntimePermission;

    const-string v2, "liveStackFrames"

    invoke-direct {v1, v2}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 209
    :cond_10
    sget-object v1, Ljava/lang/StackWalker$ExtendedOption;->LOCALS_AND_OPERANDS:Ljava/lang/StackWalker$ExtendedOption;

    invoke-static {p0, v1, p1}, Ljava/lang/StackWalker;->newInstance(Ljava/util/Set;Ljava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;)Ljava/lang/StackWalker;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getStackWalker(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)Ljava/lang/StackWalker;
    .registers 6
    .param p1, "contScope"    # Ljdk/internal/vm/ContinuationScope;
    .param p2, "continuation"    # Ljdk/internal/vm/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/StackWalker$Option;",
            ">;",
            "Ljdk/internal/vm/ContinuationScope;",
            "Ljdk/internal/vm/Continuation;",
            ")",
            "Ljava/lang/StackWalker;"
        }
    .end annotation

    .line 246
    .local p0, "options":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/StackWalker$Option;>;"
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 247
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_10

    .line 248
    new-instance v1, Ljava/lang/RuntimePermission;

    const-string v2, "liveStackFrames"

    invoke-direct {v1, v2}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 250
    :cond_10
    sget-object v1, Ljava/lang/StackWalker$ExtendedOption;->LOCALS_AND_OPERANDS:Ljava/lang/StackWalker$ExtendedOption;

    invoke-static {p0, v1, p1, p2}, Ljava/lang/StackWalker;->newInstance(Ljava/util/Set;Ljava/lang/StackWalker$ExtendedOption;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)Ljava/lang/StackWalker;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist getStackWalker(Ljdk/internal/vm/Continuation;)Ljava/lang/StackWalker;
    .registers 3
    .param p0, "continuation"    # Ljdk/internal/vm/Continuation;

    .line 221
    const-class v0, Ljava/lang/StackWalker$Option;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-virtual {p0}, Ljdk/internal/vm/Continuation;->getScope()Ljdk/internal/vm/ContinuationScope;

    move-result-object v1

    invoke-static {v0, v1, p0}, Ljava/lang/LiveStackFrame;->getStackWalker(Ljava/util/Set;Ljdk/internal/vm/ContinuationScope;Ljdk/internal/vm/Continuation;)Ljava/lang/StackWalker;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract blacklist getLocals()[Ljava/lang/Object;
.end method

.method public abstract blacklist getMonitors()[Ljava/lang/Object;
.end method

.method public abstract blacklist getStack()[Ljava/lang/Object;
.end method
