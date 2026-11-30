.class public Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;
.super Landroidx/window/extensions/embedding/AnimationBackground;
.source "AnimationBackground.java"


# annotations
.annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
    level = 0x5
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/AnimationBackground;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ColorBackground"
.end annotation


# instance fields
.field private final mColor:I


# direct methods
.method private constructor <init>(I)V
    .registers 6
    .param p1, "color"    # I

    .line 80
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/AnimationBackground;-><init>(Landroidx/window/extensions/embedding/AnimationBackground$1;)V

    .line 81
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    .line 82
    .local v0, "alpha":I
    const/16 v1, 0xff

    if-ne v0, v1, :cond_f

    .line 86
    iput p1, p0, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;->mColor:I

    .line 87
    return-void

    .line 83
    :cond_f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Color must be fully opaque, current alpha is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method synthetic constructor <init>(ILandroidx/window/extensions/embedding/AnimationBackground$1;)V
    .registers 3
    .param p1, "x0"    # I
    .param p2, "x1"    # Landroidx/window/extensions/embedding/AnimationBackground$1;

    .line 75
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;-><init>(I)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 100
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 101
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 102
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;

    .line 103
    .local v1, "that":Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;
    iget v3, p0, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;->mColor:I

    iget v4, v1, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;->mColor:I

    if-ne v3, v4, :cond_14

    goto :goto_15

    :cond_14
    move v0, v2

    :goto_15
    return v0
.end method

.method public getColor()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 95
    iget v0, p0, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;->mColor:I

    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 108
    iget v0, p0, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;->mColor:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " { color: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/AnimationBackground$ColorBackground;->mColor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
