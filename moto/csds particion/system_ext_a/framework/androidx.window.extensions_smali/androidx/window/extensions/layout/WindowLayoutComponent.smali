.class public interface abstract Landroidx/window/extensions/layout/WindowLayoutComponent;
.super Ljava/lang/Object;
.source "WindowLayoutComponent.java"


# virtual methods
.method public abstract addWindowLayoutInfoListener(Landroid/app/Activity;Ljava/util/function/Consumer;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public addWindowLayoutInfoListener(Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .line 85
    .local p2, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getSupportedWindowFeatures()Landroidx/window/extensions/layout/SupportedWindowFeatures;
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 109
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method will not be called unless there is a corresponding override implementation on the device"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeWindowLayoutInfoListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .line 96
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract removeWindowLayoutInfoListener(Ljava/util/function/Consumer;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        deprecatedSince = 0x2
        level = 0x1
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method
