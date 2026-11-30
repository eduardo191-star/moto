.class public Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;
.super Ljava/lang/Object;
.source "EmbeddedActivityWindowInfo.java"


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private final mActivityStackBounds:Landroid/graphics/Rect;

.field private final mIsEmbedded:Z

.field private final mTaskBounds:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/app/Activity;ZLandroid/graphics/Rect;Landroid/graphics/Rect;)V
    .registers 6
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "isEmbedded"    # Z
    .param p3, "taskBounds"    # Landroid/graphics/Rect;
    .param p4, "activityStackBounds"    # Landroid/graphics/Rect;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    iput-object v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivity:Landroid/app/Activity;

    .line 46
    iput-boolean p2, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mIsEmbedded:Z

    .line 47
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    iput-object v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mTaskBounds:Landroid/graphics/Rect;

    .line 48
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    iput-object v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivityStackBounds:Landroid/graphics/Rect;

    .line 49
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 91
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 92
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 93
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    .line 94
    .local v1, "that":Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;
    iget-object v3, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivity:Landroid/app/Activity;

    iget-object v4, v1, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-boolean v3, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mIsEmbedded:Z

    iget-boolean v4, v1, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mIsEmbedded:Z

    if-ne v3, v4, :cond_32

    iget-object v3, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mTaskBounds:Landroid/graphics/Rect;

    iget-object v4, v1, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mTaskBounds:Landroid/graphics/Rect;

    .line 96
    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-object v3, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivityStackBounds:Landroid/graphics/Rect;

    iget-object v4, v1, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivityStackBounds:Landroid/graphics/Rect;

    .line 97
    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    goto :goto_33

    :cond_32
    move v0, v2

    .line 94
    :goto_33
    return v0
.end method

.method public getActivity()Landroid/app/Activity;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 57
    iget-object v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public getActivityStackBounds()Landroid/graphics/Rect;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 86
    iget-object v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivityStackBounds:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getTaskBounds()Landroid/graphics/Rect;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 75
    iget-object v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mTaskBounds:Landroid/graphics/Rect;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 102
    iget-object v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 103
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mIsEmbedded:Z

    add-int/2addr v1, v2

    .line 104
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mTaskBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 105
    .end local v1    # "result":I
    .restart local v0    # "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivityStackBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 106
    .end local v0    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public isEmbedded()Z
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 66
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mIsEmbedded:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EmbeddedActivityWindowInfo{activity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isEmbedded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mIsEmbedded:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", taskBounds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mTaskBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", activityStackBounds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;->mActivityStackBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
