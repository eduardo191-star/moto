.class public Landroidx/window/extensions/layout/WindowLayoutInfo;
.super Ljava/lang/Object;
.source "WindowLayoutInfo.java"


# instance fields
.field private mDisplayFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFeature;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFeature;",
            ">;)V"
        }
    .end annotation

    .line 38
    .local p1, "displayFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFeature;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    .line 40
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6
    .param p1, "obj"    # Ljava/lang/Object;

    .line 67
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 68
    return v0

    .line 70
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/layout/WindowLayoutInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 71
    return v2

    .line 74
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/layout/WindowLayoutInfo;

    .line 75
    .local v1, "other":Landroidx/window/extensions/layout/WindowLayoutInfo;
    iget-object v3, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    if-nez v3, :cond_18

    .line 76
    iget-object v3, v1, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    if-nez v3, :cond_16

    goto :goto_17

    :cond_16
    move v0, v2

    :goto_17
    return v0

    .line 78
    :cond_18
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    iget-object v2, v1, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getDisplayFeatures()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFeature;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 83
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "ExtensionWindowLayoutInfo { ExtensionDisplayFeatures[ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2e

    .line 56
    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 57
    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutInfo;->mDisplayFeatures:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_2b

    .line 58
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 61
    .end local v1    # "i":I
    :cond_2e
    const-string v1, " ] }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
