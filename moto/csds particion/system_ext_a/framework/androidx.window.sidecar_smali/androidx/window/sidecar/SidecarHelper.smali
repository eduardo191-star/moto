.class Landroidx/window/sidecar/SidecarHelper;
.super Ljava/lang/Object;
.source "SidecarHelper.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static calculateDeviceState(Ljava/util/List;)Landroidx/window/sidecar/SidecarDeviceState;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)",
            "Landroidx/window/sidecar/SidecarDeviceState;"
        }
    .end annotation

    .line 78
    .local p0, "featureList":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    new-instance v0, Landroidx/window/sidecar/SidecarDeviceState;

    invoke-direct {v0}, Landroidx/window/sidecar/SidecarDeviceState;-><init>()V

    .line 79
    .local v0, "deviceState":Landroidx/window/sidecar/SidecarDeviceState;
    invoke-static {p0}, Landroidx/window/sidecar/SidecarHelper;->deviceStateFromFeatureList(Ljava/util/List;)I

    move-result v1

    iput v1, v0, Landroidx/window/sidecar/SidecarDeviceState;->posture:I

    .line 80
    return-object v0
.end method

.method private static calculateDisplayFeatures(Landroid/app/Activity;Ljava/util/List;)Ljava/util/List;
    .registers 10
    .param p0, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/window/sidecar/SidecarDisplayFeature;",
            ">;"
        }
    .end annotation

    .line 88
    .local p1, "featureList":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    .line 89
    .local v0, "displayId":I
    if-eqz v0, :cond_f

    .line 90
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 93
    :cond_f
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 96
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 99
    :cond_1a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 100
    .local v1, "features":Ljava/util/List;, "Ljava/util/List<Landroidx/window/sidecar/SidecarDisplayFeature;>;"
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget-object v2, v2, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 101
    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result v2

    .line 102
    .local v2, "rotation":I
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_31
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/common/CommonFoldingFeature;

    .line 103
    .local v4, "baseFeature":Landroidx/window/common/CommonFoldingFeature;
    new-instance v5, Landroidx/window/sidecar/SidecarDisplayFeature;

    invoke-direct {v5}, Landroidx/window/sidecar/SidecarDisplayFeature;-><init>()V

    .line 104
    .local v5, "feature":Landroidx/window/sidecar/SidecarDisplayFeature;
    invoke-virtual {v4}, Landroidx/window/common/CommonFoldingFeature;->getRect()Landroid/graphics/Rect;

    move-result-object v6

    .line 105
    .local v6, "featureRect":Landroid/graphics/Rect;
    invoke-static {v0, v2, v6}, Landroidx/window/util/ExtensionHelper;->rotateRectToDisplayRotation(IILandroid/graphics/Rect;)V

    .line 106
    invoke-static {p0, v6}, Landroidx/window/util/ExtensionHelper;->transformToWindowSpaceRect(Landroid/content/Context;Landroid/graphics/Rect;)V

    .line 107
    invoke-virtual {v5, v6}, Landroidx/window/sidecar/SidecarDisplayFeature;->setRect(Landroid/graphics/Rect;)V

    .line 108
    invoke-virtual {v4}, Landroidx/window/common/CommonFoldingFeature;->getType()I

    move-result v7

    invoke-virtual {v5, v7}, Landroidx/window/sidecar/SidecarDisplayFeature;->setType(I)V

    .line 109
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    .end local v4    # "baseFeature":Landroidx/window/common/CommonFoldingFeature;
    .end local v5    # "feature":Landroidx/window/sidecar/SidecarDisplayFeature;
    .end local v6    # "featureRect":Landroid/graphics/Rect;
    goto :goto_31

    .line 111
    :cond_5a
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    return-object v3
.end method

.method static calculateWindowLayoutInfo(Landroid/os/IBinder;Ljava/util/List;)Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    .registers 5
    .param p0, "windowToken"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)",
            "Landroidx/window/sidecar/SidecarWindowLayoutInfo;"
        }
    .end annotation

    .line 121
    .local p1, "featureList":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/ActivityThread;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v0

    .line 122
    .local v0, "activity":Landroid/app/Activity;
    new-instance v1, Landroidx/window/sidecar/SidecarWindowLayoutInfo;

    invoke-direct {v1}, Landroidx/window/sidecar/SidecarWindowLayoutInfo;-><init>()V

    .line 123
    .local v1, "windowLayoutInfo":Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    if-nez v0, :cond_10

    .line 124
    return-object v1

    .line 126
    :cond_10
    invoke-static {v0, p1}, Landroidx/window/sidecar/SidecarHelper;->calculateDisplayFeatures(Landroid/app/Activity;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Landroidx/window/sidecar/SidecarWindowLayoutInfo;->displayFeatures:Ljava/util/List;

    .line 127
    return-object v1
.end method

.method private static deviceStateFromFeatureList(Ljava/util/List;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)I"
        }
    .end annotation

    .line 52
    .local p0, "featureList":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_1f

    .line 53
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/common/CommonFoldingFeature;

    .line 54
    .local v1, "feature":Landroidx/window/common/CommonFoldingFeature;
    invoke-virtual {v1}, Landroidx/window/common/CommonFoldingFeature;->getState()I

    move-result v3

    .line 55
    .local v3, "state":I
    sparse-switch v3, :sswitch_data_20

    .line 52
    .end local v1    # "feature":Landroidx/window/common/CommonFoldingFeature;
    .end local v3    # "state":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 65
    .restart local v1    # "feature":Landroidx/window/common/CommonFoldingFeature;
    .restart local v3    # "state":I
    :sswitch_18
    return v2

    .line 57
    :sswitch_19
    const/4 v2, 0x3

    return v2

    .line 59
    :sswitch_1b
    const/4 v2, 0x2

    return v2

    .line 63
    :sswitch_1d
    return v2

    .line 61
    :sswitch_1e
    return v2

    .line 68
    .end local v0    # "i":I
    .end local v1    # "feature":Landroidx/window/common/CommonFoldingFeature;
    .end local v3    # "state":I
    :cond_1f
    return v2

    :sswitch_data_20
    .sparse-switch
        -0x1 -> :sswitch_1e
        0x1 -> :sswitch_1d
        0x2 -> :sswitch_1b
        0x3 -> :sswitch_19
        0x3e8 -> :sswitch_18
    .end sparse-switch
.end method
