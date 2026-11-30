.class interface abstract Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;
.super Ljava/lang/Object;
.source "DividerPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/DividerPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "DragEventCallback"
.end annotation


# virtual methods
.method public abstract onFinishDragging(ILandroidx/window/extensions/core/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroid/window/WindowContainerTransaction;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onStartDragging(Landroidx/window/extensions/core/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroid/window/WindowContainerTransaction;",
            ">;)V"
        }
    .end annotation
.end method
