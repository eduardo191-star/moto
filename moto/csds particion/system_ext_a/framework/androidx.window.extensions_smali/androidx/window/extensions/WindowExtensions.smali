.class public interface abstract Landroidx/window/extensions/WindowExtensions;
.super Ljava/lang/Object;
.source "WindowExtensions.java"


# virtual methods
.method public getActivityEmbeddingComponent()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
    .registers 2

    .line 64
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVendorApiLevel()I
    .registers 3

    .line 44
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not implemented. Must override in a subclass."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getWindowAreaComponent()Landroidx/window/extensions/area/WindowAreaComponent;
    .registers 2

    .line 75
    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getWindowLayoutComponent()Landroidx/window/extensions/layout/WindowLayoutComponent;
.end method
