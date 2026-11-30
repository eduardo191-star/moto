.class public interface abstract Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;
.super Ljava/lang/Object;
.source "ExtensionWindowAreaPresentation.java"


# virtual methods
.method public abstract getPresentationContext()Landroid/content/Context;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation
.end method

.method public getWindow()Landroid/view/Window;
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x4
    .end annotation

    .line 54
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract setPresentationView(Landroid/view/View;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation
.end method
