.class public interface abstract Landroidx/window/extensions/area/WindowAreaComponent;
.super Ljava/lang/Object;
.source "WindowAreaComponent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/area/WindowAreaComponent$WindowAreaSessionState;,
        Landroidx/window/extensions/area/WindowAreaComponent$WindowAreaStatus;
    }
.end annotation


# static fields
.field public static final SESSION_STATE_ACTIVE:I = 0x1

.field public static final SESSION_STATE_CONTENT_VISIBLE:I = 0x2

.field public static final SESSION_STATE_INACTIVE:I = 0x0

.field public static final STATUS_ACTIVE:I = 0x3

.field public static final STATUS_AVAILABLE:I = 0x2

.field public static final STATUS_UNAVAILABLE:I = 0x1

.field public static final STATUS_UNSUPPORTED:I


# virtual methods
.method public addRearDisplayPresentationStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/area/ExtensionWindowAreaStatus;",
            ">;)V"
        }
    .end annotation

    .line 202
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/area/ExtensionWindowAreaStatus;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract addRearDisplayStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation
.end method

.method public endRearDisplayPresentationSession()V
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation

    .line 257
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract endRearDisplaySession()V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation
.end method

.method public getRearDisplayMetrics()Landroid/util/DisplayMetrics;
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation

    .line 283
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getRearDisplayPresentation()Landroidx/window/extensions/area/ExtensionWindowAreaPresentation;
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation

    .line 269
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeRearDisplayPresentationStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/area/ExtensionWindowAreaStatus;",
            ">;)V"
        }
    .end annotation

    .line 214
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/area/ExtensionWindowAreaStatus;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract removeRearDisplayStatusListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation
.end method

.method public startRearDisplayPresentationSession(Landroid/app/Activity;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x3
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 244
    .local p2, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method must not be called unless there is a corresponding override implementation on the device."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract startRearDisplaySession(Landroid/app/Activity;Landroidx/window/extensions/core/util/function/Consumer;)V
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation
.end method

.method public startRearDisplaySession(Landroid/app/Activity;Ljava/util/function/Consumer;)V
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 176
    .local p2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Integer;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/area/WindowAreaComponent$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Landroidx/window/extensions/area/WindowAreaComponent$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;)V

    .line 177
    .local v0, "extensionsConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Integer;>;"
    invoke-interface {p0, p1, v0}, Landroidx/window/extensions/area/WindowAreaComponent;->startRearDisplaySession(Landroid/app/Activity;Landroidx/window/extensions/core/util/function/Consumer;)V

    .line 178
    return-void
.end method
