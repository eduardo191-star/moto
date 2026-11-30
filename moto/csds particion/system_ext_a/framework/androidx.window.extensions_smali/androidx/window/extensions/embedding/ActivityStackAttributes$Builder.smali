.class public final Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;
.super Ljava/lang/Object;
.source "ActivityStackAttributes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/ActivityStackAttributes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final mRelativeBounds:Landroid/graphics/Rect;

.field private mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;


# direct methods
.method public constructor <init>()V
    .registers 3
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->mRelativeBounds:Landroid/graphics/Rect;

    .line 100
    new-instance v0, Landroidx/window/extensions/embedding/WindowAttributes;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/WindowAttributes;-><init>(I)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 95
    return-void
.end method


# virtual methods
.method public build()Landroidx/window/extensions/embedding/ActivityStackAttributes;
    .registers 5
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 140
    new-instance v0, Landroidx/window/extensions/embedding/ActivityStackAttributes;

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->mRelativeBounds:Landroid/graphics/Rect;

    iget-object v2, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroidx/window/extensions/embedding/ActivityStackAttributes;-><init>(Landroid/graphics/Rect;Landroidx/window/extensions/embedding/WindowAttributes;Landroidx/window/extensions/embedding/ActivityStackAttributes$1;)V

    return-object v0
.end method

.method public setRelativeBounds(Landroid/graphics/Rect;)Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;
    .registers 3
    .param p1, "relativeBounds"    # Landroid/graphics/Rect;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 115
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->mRelativeBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 116
    return-object p0
.end method

.method public setWindowAttributes(Landroidx/window/extensions/embedding/WindowAttributes;)Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;
    .registers 2
    .param p1, "attributes"    # Landroidx/window/extensions/embedding/WindowAttributes;
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 130
    iput-object p1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 131
    return-object p0
.end method
