.class public Landroidx/window/extensions/layout/DisplayFoldFeatureUtil;
.super Ljava/lang/Object;
.source "DisplayFoldFeatureUtil.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static create(Landroidx/window/common/CommonFoldingFeature;Z)Landroidx/window/extensions/layout/DisplayFoldFeature;
    .registers 5
    .param p0, "foldingFeature"    # Landroidx/window/common/CommonFoldingFeature;
    .param p1, "isHalfOpenedSupported"    # Z

    .line 35
    invoke-virtual {p0}, Landroidx/window/common/CommonFoldingFeature;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    .line 36
    const/4 v0, 0x1

    .local v0, "foldType":I
    goto :goto_a

    .line 38
    .end local v0    # "foldType":I
    :cond_9
    const/4 v0, 0x2

    .line 40
    .restart local v0    # "foldType":I
    :goto_a
    new-instance v1, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;

    invoke-direct {v1, v0}, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;-><init>(I)V

    .line 42
    .local v1, "featureBuilder":Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;
    if-eqz p1, :cond_15

    .line 43
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->addProperty(I)Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;

    .line 45
    :cond_15
    invoke-virtual {v1}, Landroidx/window/extensions/layout/DisplayFoldFeature$Builder;->build()Landroidx/window/extensions/layout/DisplayFoldFeature;

    move-result-object v2

    return-object v2
.end method

.method public static extractDisplayFoldFeatures(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)Ljava/util/List;
    .registers 7
    .param p0, "producer"    # Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;",
            ")",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFoldFeature;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .local v0, "foldFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFoldFeature;>;"
    invoke-virtual {p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->getFoldsWithUnknownState()Ljava/util/List;

    move-result-object v1

    .line 57
    .local v1, "folds":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    invoke-virtual {p0}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->isHalfOpenedSupported()Z

    move-result v2

    .line 58
    .local v2, "isHalfOpenedSupported":Z
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/common/CommonFoldingFeature;

    .line 59
    .local v4, "fold":Landroidx/window/common/CommonFoldingFeature;
    invoke-static {v4, v2}, Landroidx/window/extensions/layout/DisplayFoldFeatureUtil;->create(Landroidx/window/common/CommonFoldingFeature;Z)Landroidx/window/extensions/layout/DisplayFoldFeature;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    .end local v4    # "fold":Landroidx/window/common/CommonFoldingFeature;
    goto :goto_11

    .line 61
    :cond_25
    return-object v0
.end method
