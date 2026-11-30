.class public interface abstract Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
.super Ljava/lang/Object;
.source "ActivityEmbeddingComponent.java"


# virtual methods
.method public clearActivityStackAttributesCalculator()V
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 299
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public clearEmbeddedActivityWindowInfoCallback()V
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 426
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract clearSplitAttributesCalculator()V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation
.end method

.method public abstract clearSplitInfoCallback()V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation
.end method

.method public finishActivityStacks(Ljava/util/Set;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x5
        level = 0x3
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/os/IBinder;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 194
    .local p1, "activityStackTokens":Ljava/util/Set;, "Ljava/util/Set<Landroid/os/IBinder;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public finishActivityStacksWithTokens(Ljava/util/Set;)V
    .registers 6
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroidx/window/extensions/embedding/ActivityStack$Token;",
            ">;)V"
        }
    .end annotation

    .line 210
    .local p1, "activityStackTokens":Ljava/util/Set;, "Ljava/util/Set<Landroidx/window/extensions/embedding/ActivityStack$Token;>;"
    invoke-static {}, Landroidx/window/extensions/util/SetCompat;->create()Ljava/util/Set;

    move-result-object v0

    .line 212
    .local v0, "binderSet":Ljava/util/Set;, "Ljava/util/Set<Landroid/os/IBinder;>;"
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/ActivityStack$Token;

    .line 213
    .local v2, "token":Landroidx/window/extensions/embedding/ActivityStack$Token;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/ActivityStack$Token;->getRawToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 214
    .end local v2    # "token":Landroidx/window/extensions/embedding/ActivityStack$Token;
    goto :goto_8

    .line 215
    :cond_1c
    invoke-interface {p0, v0}, Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;->finishActivityStacks(Ljava/util/Set;)V

    .line 216
    return-void
.end method

.method public getActivityStackToken(Ljava/lang/String;)Landroidx/window/extensions/embedding/ActivityStack$Token;
    .registers 4
    .param p1, "tag"    # Ljava/lang/String;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 340
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getEmbeddedActivityWindowInfo(Landroid/app/Activity;)Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 442
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getParentContainerInfo(Landroidx/window/extensions/embedding/ActivityStack$Token;)Landroidx/window/extensions/embedding/ParentContainerInfo;
    .registers 4
    .param p1, "activityStackToken"    # Landroidx/window/extensions/embedding/ActivityStack$Token;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 267
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public invalidateTopVisibleSplitAttributes()V
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation

    .line 228
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract isActivityEmbedded(Landroid/app/Activity;)Z
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x1
    .end annotation
.end method

.method public pinTopActivityStack(ILandroidx/window/extensions/embedding/SplitPinRule;)Z
    .registers 5
    .param p1, "taskId"    # I
    .param p2, "splitPinRule"    # Landroidx/window/extensions/embedding/SplitPinRule;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 116
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public registerActivityStackCallback(Ljava/util/concurrent/Executor;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;>;)V"
        }
    .end annotation

    .line 385
    .local p2, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setActivityStackAttributesCalculator(Landroidx/window/extensions/core/util/function/Function;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Function<",
            "Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;",
            "Landroidx/window/extensions/embedding/ActivityStackAttributes;",
            ">;)V"
        }
    .end annotation

    .line 289
    .local p1, "calculator":Landroidx/window/extensions/core/util/function/Function;, "Landroidx/window/extensions/core/util/function/Function<Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;Landroidx/window/extensions/embedding/ActivityStackAttributes;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setEmbeddedActivityWindowInfoCallback(Ljava/util/concurrent/Executor;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;",
            ">;)V"
        }
    .end annotation

    .line 416
    .local p2, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract setEmbeddingRules(Ljava/util/Set;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x1
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroidx/window/extensions/embedding/EmbeddingRule;",
            ">;)V"
        }
    .end annotation
.end method

.method public setLaunchingActivityStack(Landroid/app/ActivityOptions;Landroid/os/IBinder;)Landroid/app/ActivityOptions;
    .registers 5
    .param p1, "options"    # Landroid/app/ActivityOptions;
    .param p2, "token"    # Landroid/os/IBinder;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x5
        level = 0x3
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 184
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract setSplitAttributesCalculator(Landroidx/window/extensions/core/util/function/Function;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Function<",
            "Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            ">;)V"
        }
    .end annotation
.end method

.method public setSplitInfoCallback(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 71
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract setSplitInfoCallback(Ljava/util/function/Consumer;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public unpinTopActivityStack(I)V
    .registers 4
    .param p1, "taskId"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 131
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public unregisterActivityStackCallback(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;>;)V"
        }
    .end annotation

    .line 398
    .local p1, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public updateActivityStackAttributes(Landroidx/window/extensions/embedding/ActivityStack$Token;Landroidx/window/extensions/embedding/ActivityStackAttributes;)V
    .registers 5
    .param p1, "token"    # Landroidx/window/extensions/embedding/ActivityStack$Token;
    .param p2, "activityStackAttributes"    # Landroidx/window/extensions/embedding/ActivityStackAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 314
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public updateSplitAttributes(Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 5
    .param p1, "splitInfoToken"    # Landroid/os/IBinder;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x5
        level = 0x3
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 239
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public updateSplitAttributes(Landroidx/window/extensions/embedding/SplitInfo$Token;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 4
    .param p1, "splitInfoToken"    # Landroidx/window/extensions/embedding/SplitInfo$Token;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 254
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitInfo$Token;->getRawToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {p0, v0, p2}, Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;->updateSplitAttributes(Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 255
    return-void
.end method
