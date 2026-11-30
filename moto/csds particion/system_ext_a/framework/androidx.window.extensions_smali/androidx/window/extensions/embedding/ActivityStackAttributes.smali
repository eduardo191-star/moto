.class public final Landroidx/window/extensions/embedding/ActivityStackAttributes;
.super Ljava/lang/Object;
.source "ActivityStackAttributes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;
    }
.end annotation


# instance fields
.field private final mRelativeBounds:Landroid/graphics/Rect;

.field private final mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;


# direct methods
.method private constructor <init>(Landroid/graphics/Rect;Landroidx/window/extensions/embedding/WindowAttributes;)V
    .registers 3
    .param p1, "relativeBounds"    # Landroid/graphics/Rect;
    .param p2, "windowAttributes"    # Landroidx/window/extensions/embedding/WindowAttributes;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mRelativeBounds:Landroid/graphics/Rect;

    .line 41
    iput-object p2, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 42
    return-void
.end method

.method synthetic constructor <init>(Landroid/graphics/Rect;Landroidx/window/extensions/embedding/WindowAttributes;Landroidx/window/extensions/embedding/ActivityStackAttributes$1;)V
    .registers 4
    .param p1, "x0"    # Landroid/graphics/Rect;
    .param p2, "x1"    # Landroidx/window/extensions/embedding/WindowAttributes;
    .param p3, "x2"    # Landroidx/window/extensions/embedding/ActivityStackAttributes$1;

    .line 30
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/ActivityStackAttributes;-><init>(Landroid/graphics/Rect;Landroidx/window/extensions/embedding/WindowAttributes;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 74
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 75
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/ActivityStackAttributes;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 76
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/ActivityStackAttributes;

    .line 77
    .local v1, "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    iget-object v3, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mRelativeBounds:Landroid/graphics/Rect;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mRelativeBounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    iget-object v3, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    .line 78
    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/WindowAttributes;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    goto :goto_23

    :cond_22
    move v0, v2

    .line 77
    :goto_23
    return v0
.end method

.method public getRelativeBounds()Landroid/graphics/Rect;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 54
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mRelativeBounds:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getWindowAttributes()Landroidx/window/extensions/embedding/WindowAttributes;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 64
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    .line 69
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mRelativeBounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/WindowAttributes;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroidx/window/extensions/embedding/ActivityStackAttributes;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": { relativeBounds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mRelativeBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", windowAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributes;->mWindowAttributes:Landroidx/window/extensions/embedding/WindowAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
