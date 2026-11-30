.class public Landroidx/window/extensions/embedding/ParentContainerInfo;
.super Ljava/lang/Object;
.source "ParentContainerInfo.java"


# annotations
.annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
    level = 0x6
.end annotation


# instance fields
.field private final mConfiguration:Landroid/content/res/Configuration;

.field private final mWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

.field private final mWindowMetrics:Landroid/view/WindowMetrics;


# direct methods
.method constructor <init>(Landroid/view/WindowMetrics;Landroid/content/res/Configuration;Landroidx/window/extensions/layout/WindowLayoutInfo;)V
    .registers 4
    .param p1, "windowMetrics"    # Landroid/view/WindowMetrics;
    .param p2, "configuration"    # Landroid/content/res/Configuration;
    .param p3, "windowLayoutInfo"    # Landroidx/window/extensions/layout/WindowLayoutInfo;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowMetrics:Landroid/view/WindowMetrics;

    .line 54
    iput-object p2, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mConfiguration:Landroid/content/res/Configuration;

    .line 55
    iput-object p3, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    .line 56
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 89
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 90
    :cond_4
    instance-of v1, p1, Landroidx/window/extensions/embedding/ParentContainerInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 91
    :cond_a
    move-object v1, p1

    check-cast v1, Landroidx/window/extensions/embedding/ParentContainerInfo;

    .line 92
    .local v1, "parentContainerInfo":Landroidx/window/extensions/embedding/ParentContainerInfo;
    iget-object v3, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowMetrics:Landroid/view/WindowMetrics;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowMetrics:Landroid/view/WindowMetrics;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mConfiguration:Landroid/content/res/Configuration;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ParentContainerInfo;->mConfiguration:Landroid/content/res/Configuration;

    .line 93
    invoke-virtual {v3, v4}, Landroid/content/res/Configuration;->equals(Landroid/content/res/Configuration;)Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    iget-object v4, v1, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    .line 94
    invoke-virtual {v3, v4}, Landroidx/window/extensions/layout/WindowLayoutInfo;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v2

    .line 92
    :goto_2d
    return v0
.end method

.method public getConfiguration()Landroid/content/res/Configuration;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 69
    iget-object v0, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mConfiguration:Landroid/content/res/Configuration;

    return-object v0
.end method

.method public getWindowLayoutInfo()Landroidx/window/extensions/layout/WindowLayoutInfo;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 76
    iget-object v0, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    return-object v0
.end method

.method public getWindowMetrics()Landroid/view/WindowMetrics;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 62
    iget-object v0, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowMetrics:Landroid/view/WindowMetrics;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    .line 81
    iget-object v0, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowMetrics:Landroid/view/WindowMetrics;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 82
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mConfiguration:Landroid/content/res/Configuration;

    invoke-virtual {v2}, Landroid/content/res/Configuration;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    .line 83
    .end local v0    # "result":I
    .local v1, "result":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    invoke-virtual {v2}, Landroidx/window/extensions/layout/WindowLayoutInfo;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 84
    .end local v1    # "result":I
    .restart local v0    # "result":I
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroidx/window/extensions/embedding/ParentContainerInfo;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": {windowMetrics="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowMetrics:Landroid/view/WindowMetrics;

    .line 101
    invoke-static {v1}, Landroidx/window/extensions/embedding/WindowMetricsCompat;->toString(Landroid/view/WindowMetrics;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", configuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mConfiguration:Landroid/content/res/Configuration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", windowLayoutInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ParentContainerInfo;->mWindowLayoutInfo:Landroidx/window/extensions/layout/WindowLayoutInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 100
    return-object v0
.end method
