.class public final Landroidx/window/extensions/embedding/WindowAttributes;
.super Ljava/lang/Object;
.source "WindowAttributes.java"


# static fields
.field public static final DIM_AREA_ON_ACTIVITY_STACK:I = 0x1

.field public static final DIM_AREA_ON_TASK:I = 0x2


# instance fields
.field private final mDimAreaBehavior:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1, "dimAreaBehavior"    # I
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput p1, p0, Landroidx/window/extensions/embedding/WindowAttributes;->mDimAreaBehavior:I

    .line 67
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 82
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 83
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_1a

    instance-of v2, p1, Landroidx/window/extensions/embedding/WindowAttributes;

    if-nez v2, :cond_c

    goto :goto_1a

    .line 84
    :cond_c
    move-object v2, p1

    check-cast v2, Landroidx/window/extensions/embedding/WindowAttributes;

    .line 85
    .local v2, "other":Landroidx/window/extensions/embedding/WindowAttributes;
    iget v3, p0, Landroidx/window/extensions/embedding/WindowAttributes;->mDimAreaBehavior:I

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/WindowAttributes;->getDimAreaBehavior()I

    move-result v4

    if-ne v3, v4, :cond_18

    goto :goto_19

    :cond_18
    move v0, v1

    :goto_19
    return v0

    .line 83
    .end local v2    # "other":Landroidx/window/extensions/embedding/WindowAttributes;
    :cond_1a
    :goto_1a
    return v1
.end method

.method public getDimAreaBehavior()I
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x5
    .end annotation

    .line 77
    iget v0, p0, Landroidx/window/extensions/embedding/WindowAttributes;->mDimAreaBehavior:I

    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 90
    iget v0, p0, Landroidx/window/extensions/embedding/WindowAttributes;->mDimAreaBehavior:I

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

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dimAreaBehavior="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroidx/window/extensions/embedding/WindowAttributes;->mDimAreaBehavior:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
