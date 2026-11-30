.class public Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
.super Ljava/lang/Object;
.source "WindowLayoutComponentImpl.java"

# interfaces
.implements Landroidx/window/extensions/layout/WindowLayoutComponent;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;,
        Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;,
        Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mConfigurationChangeListeners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

.field private final mJavaToExtConsumers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mLastReportedFoldingFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field private final mRawConfigurationChangedListener:Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;

.field private final mSupportedWindowFeatures:Landroidx/window/extensions/layout/SupportedWindowFeatures;

.field private final mWindowLayoutChangeListeners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/Context;",
            "Landroidx/window/extensions/util/DeduplicateConsumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$AYmIqH7TH4YHNwY6t8u1jOPp-KQ(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->lambda$addWindowLayoutInfoListener$0(Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nsJ_Bu7WZ0Hic7lNwADGIDCT0l4(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->onDisplayFeaturesChanged(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monDisplayFeaturesChangedIfListening(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->onDisplayFeaturesChangedIfListening(Landroid/os/IBinder;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 61
    const-class v0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "foldingFeatureProducer"    # Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    .line 65
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLastReportedFoldingFeatures:Ljava/util/List;

    .line 75
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mConfigurationChangeListeners:Ljava/util/Map;

    .line 79
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mJavaToExtConsumers:Ljava/util/Map;

    .line 83
    new-instance v0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener-IA;)V

    iput-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mRawConfigurationChangedListener:Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;

    .line 90
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    new-instance v2, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;

    invoke-direct {v2, p0, v1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/extensions/layout/WindowLayoutComponentImpl$NotifyOnConfigurationChanged-IA;)V

    .line 91
    invoke-virtual {v0, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 92
    iput-object p2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    .line 93
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    new-instance v1, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda0;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)V

    invoke-virtual {v0, v1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->addDataChangedCallback(Ljava/util/function/Consumer;)V

    .line 94
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    .line 95
    invoke-static {v0}, Landroidx/window/extensions/layout/DisplayFoldFeatureUtil;->extractDisplayFoldFeatures(Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)Ljava/util/List;

    move-result-object v0

    .line 96
    .local v0, "displayFoldFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFoldFeature;>;"
    new-instance v1, Landroidx/window/extensions/layout/SupportedWindowFeatures$Builder;

    invoke-direct {v1, v0}, Landroidx/window/extensions/layout/SupportedWindowFeatures$Builder;-><init>(Ljava/util/List;)V

    invoke-virtual {v1}, Landroidx/window/extensions/layout/SupportedWindowFeatures$Builder;->build()Landroidx/window/extensions/layout/SupportedWindowFeatures;

    move-result-object v1

    iput-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mSupportedWindowFeatures:Landroidx/window/extensions/layout/SupportedWindowFeatures;

    .line 97
    return-void
.end method

.method private containsConsumer(Landroidx/window/extensions/core/util/function/Consumer;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)Z"
        }
    .end annotation

    .line 203
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/util/DeduplicateConsumer;

    .line 204
    .local v1, "c":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    invoke-virtual {v1, p1}, Landroidx/window/extensions/util/DeduplicateConsumer;->matchesConsumer(Landroidx/window/extensions/core/util/function/Consumer;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 205
    const/4 v0, 0x1

    return v0

    .line 207
    .end local v1    # "c":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    :cond_1e
    goto :goto_a

    .line 208
    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method private convertToExtensionState(I)Ljava/lang/Integer;
    .registers 3
    .param p1, "state"    # I

    .line 251
    const/4 v0, 0x3

    if-ne p1, v0, :cond_9

    .line 252
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 253
    :cond_9
    const/4 v0, 0x2

    if-ne p1, v0, :cond_11

    .line 254
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 256
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method private getContextsListeningForLayoutChanges()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private getDisplayFeatures(ILandroid/app/WindowConfiguration;Ljava/util/List;)Ljava/util/List;
    .registers 15
    .param p1, "displayId"    # I
    .param p2, "windowConfiguration"    # Landroid/app/WindowConfiguration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/app/WindowConfiguration;",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFeature;",
            ">;"
        }
    .end annotation

    .line 353
    .local p3, "storedFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 354
    .local v0, "features":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFeature;>;"
    if-eqz p1, :cond_8

    .line 355
    return-object v0

    .line 360
    :cond_8
    invoke-virtual {p2}, Landroid/app/WindowConfiguration;->getDisplayRotation()I

    move-result v1

    .line 362
    .local v1, "rotation":I
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_103

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/common/CommonFoldingFeature;

    .line 363
    .local v3, "baseFeature":Landroidx/window/common/CommonFoldingFeature;
    invoke-virtual {v3}, Landroidx/window/common/CommonFoldingFeature;->getState()I

    move-result v4

    invoke-direct {p0, v4}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->convertToExtensionState(I)Ljava/lang/Integer;

    move-result-object v4

    .line 364
    .local v4, "state":Ljava/lang/Integer;
    if-nez v4, :cond_27

    .line 365
    goto :goto_10

    .line 367
    :cond_27
    invoke-virtual {v3}, Landroidx/window/common/CommonFoldingFeature;->getRect()Landroid/graphics/Rect;

    move-result-object v5

    .line 368
    .local v5, "featureRect":Landroid/graphics/Rect;
    invoke-static {p1, v1, v5}, Landroidx/window/util/ExtensionHelper;->rotateRectToDisplayRotation(IILandroid/graphics/Rect;)V

    .line 369
    invoke-static {p2, v5}, Landroidx/window/util/ExtensionHelper;->transformToWindowSpaceRect(Landroid/app/WindowConfiguration;Landroid/graphics/Rect;)V

    .line 371
    invoke-static {v5}, Landroidx/window/util/ExtensionHelper;->isZero(Landroid/graphics/Rect;)Z

    move-result v6

    if-eqz v6, :cond_38

    .line 373
    goto :goto_10

    .line 375
    :cond_38
    iget v6, v5, Landroid/graphics/Rect;->left:I

    const-string v7, ", WindowConfiguration: "

    const-string v8, ", FeatureRect: "

    if-eqz v6, :cond_71

    iget v6, v5, Landroid/graphics/Rect;->top:I

    if-eqz v6, :cond_71

    .line 376
    sget-object v6, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Bounding rectangle must start at the top or left of the window. BaseFeatureRect: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 377
    invoke-virtual {v3}, Landroidx/window/common/CommonFoldingFeature;->getRect()Landroid/graphics/Rect;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 376
    invoke-static {v6, v7}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    goto :goto_10

    .line 383
    :cond_71
    iget v6, v5, Landroid/graphics/Rect;->left:I

    if-nez v6, :cond_b1

    .line 384
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {p2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v9

    if-eq v6, v9, :cond_b1

    .line 385
    sget-object v6, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Horizontal FoldingFeature must have full width. BaseFeatureRect: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 386
    invoke-virtual {v3}, Landroidx/window/common/CommonFoldingFeature;->getRect()Landroid/graphics/Rect;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 385
    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    goto/16 :goto_10

    .line 391
    :cond_b1
    iget v6, v5, Landroid/graphics/Rect;->top:I

    if-nez v6, :cond_f1

    .line 392
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-virtual {p2}, Landroid/app/WindowConfiguration;->getBounds()Landroid/graphics/Rect;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    if-eq v6, v9, :cond_f1

    .line 393
    sget-object v6, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Vertical FoldingFeature must have full height. BaseFeatureRect: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 394
    invoke-virtual {v3}, Landroidx/window/common/CommonFoldingFeature;->getRect()Landroid/graphics/Rect;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 393
    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    goto/16 :goto_10

    .line 399
    :cond_f1
    new-instance v6, Landroidx/window/extensions/layout/FoldingFeature;

    invoke-virtual {v3}, Landroidx/window/common/CommonFoldingFeature;->getType()I

    move-result v7

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-direct {v6, v5, v7, v8}, Landroidx/window/extensions/layout/FoldingFeature;-><init>(Landroid/graphics/Rect;II)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 400
    .end local v3    # "baseFeature":Landroidx/window/common/CommonFoldingFeature;
    .end local v4    # "state":Ljava/lang/Integer;
    .end local v5    # "featureRect":Landroid/graphics/Rect;
    goto/16 :goto_10

    .line 401
    :cond_103
    return-object v0
.end method

.method private getDisplayFeatures(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/window/extensions/layout/DisplayFeature;",
            ">;"
        }
    .end annotation

    .line 341
    .local p2, "storedFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    invoke-direct {p0, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->shouldReportDisplayFeatures(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 342
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 344
    :cond_b
    invoke-virtual {p1}, Landroid/content/Context;->getDisplayId()I

    move-result v0

    .line 345
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 344
    invoke-direct {p0, v0, v1, p2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getDisplayFeatures(ILandroid/app/WindowConfiguration;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private getWindowLayoutInfo(ILandroid/app/WindowConfiguration;Ljava/util/List;)Landroidx/window/extensions/layout/WindowLayoutInfo;
    .registers 6
    .param p1, "displayId"    # I
    .param p2, "windowConfiguration"    # Landroid/app/WindowConfiguration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/app/WindowConfiguration;",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;"
        }
    .end annotation

    .line 316
    .local p3, "storedFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    invoke-direct {p0, p1, p2, p3}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getDisplayFeatures(ILandroid/app/WindowConfiguration;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 318
    .local v0, "displayFeatureList":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFeature;>;"
    new-instance v1, Landroidx/window/extensions/layout/WindowLayoutInfo;

    invoke-direct {v1, v0}, Landroidx/window/extensions/layout/WindowLayoutInfo;-><init>(Ljava/util/List;)V

    return-object v1
.end method

.method private getWindowLayoutInfo(Landroid/content/Context;Ljava/util/List;)Landroidx/window/extensions/layout/WindowLayoutInfo;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;"
        }
    .end annotation

    .line 284
    .local p2, "storedFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getDisplayFeatures(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 285
    .local v0, "displayFeatureList":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/layout/DisplayFeature;>;"
    new-instance v1, Landroidx/window/extensions/layout/WindowLayoutInfo;

    invoke-direct {v1, v0}, Landroidx/window/extensions/layout/WindowLayoutInfo;-><init>(Ljava/util/List;)V

    return-object v1
.end method

.method private isListeningForLayoutChanges(Landroid/os/IBinder;)Z
    .registers 5
    .param p1, "token"    # Landroid/os/IBinder;

    .line 230
    invoke-direct {p0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getContextsListeningForLayoutChanges()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 231
    .local v1, "context":Landroid/content/Context;
    invoke-static {v1}, Landroid/content/Context;->getToken(Landroid/content/Context;)Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {p1, v2}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 232
    const/4 v0, 0x1

    return v0

    .line 234
    .end local v1    # "context":Landroid/content/Context;
    :cond_20
    goto :goto_8

    .line 235
    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method private synthetic lambda$addWindowLayoutInfoListener$0(Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;Ljava/util/List;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "consumer"    # Landroidx/window/extensions/core/util/function/Consumer;
    .param p3, "features"    # Ljava/util/List;

    .line 142
    invoke-direct {p0, p1, p3}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getWindowLayoutInfo(Landroid/content/Context;Ljava/util/List;)Landroidx/window/extensions/layout/WindowLayoutInfo;

    move-result-object v0

    .line 143
    .local v0, "newWindowLayout":Landroidx/window/extensions/layout/WindowLayoutInfo;
    invoke-interface {p2, v0}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 144
    return-void
.end method

.method private onDisplayFeaturesChanged(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)V"
        }
    .end annotation

    .line 261
    .local p1, "storedFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 262
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLastReportedFoldingFeatures:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 263
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLastReportedFoldingFeatures:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 264
    invoke-direct {p0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getContextsListeningForLayoutChanges()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 267
    .local v2, "context":Landroid/content/Context;
    iget-object v3, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/core/util/function/Consumer;

    .line 269
    .local v3, "layoutConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    invoke-direct {p0, v2, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getWindowLayoutInfo(Landroid/content/Context;Ljava/util/List;)Landroidx/window/extensions/layout/WindowLayoutInfo;

    move-result-object v4

    .line 270
    .local v4, "newWindowLayout":Landroidx/window/extensions/layout/WindowLayoutInfo;
    invoke-interface {v3, v4}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 271
    .end local v2    # "context":Landroid/content/Context;
    .end local v3    # "layoutConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    .end local v4    # "newWindowLayout":Landroidx/window/extensions/layout/WindowLayoutInfo;
    goto :goto_15

    .line 272
    :cond_31
    monitor-exit v0

    .line 273
    return-void

    .line 272
    :catchall_33
    move-exception v1

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_33

    throw v1
.end method

.method private onDisplayFeaturesChangedIfListening(Landroid/os/IBinder;)V
    .registers 4
    .param p1, "token"    # Landroid/os/IBinder;

    .line 430
    invoke-direct {p0, p1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->isListeningForLayoutChanges(Landroid/os/IBinder;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 431
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    new-instance v1, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda0;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;)V

    invoke-virtual {v0, v1}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->getData(Ljava/util/function/Consumer;)V

    .line 434
    :cond_10
    return-void
.end method

.method private shouldReportDisplayFeatures(Landroid/content/Context;)Z
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 413
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_20

    .line 414
    .local v1, "displayId":I
    if-eqz v1, :cond_c

    .line 416
    return v0

    .line 420
    .end local v1    # "displayId":I
    :cond_c
    nop

    .line 424
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v1, v1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 425
    invoke-virtual {v1}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1f

    const/4 v0, 0x1

    .line 424
    :cond_1f
    return v0

    .line 418
    :catch_20
    move-exception v1

    .line 419
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method private updateListenerRegistrations()V
    .registers 4

    .line 213
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    .line 214
    .local v0, "currentThread":Landroid/app/ActivityThread;
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mJavaToExtConsumers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 215
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mRawConfigurationChangedListener:Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;

    invoke-virtual {v0, v1}, Landroid/app/ActivityThread;->removeConfigurationChangedListener(Ljava/util/function/Consumer;)V

    goto :goto_1c

    .line 217
    :cond_12
    new-instance v1, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda2;-><init>()V

    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mRawConfigurationChangedListener:Landroidx/window/extensions/layout/WindowLayoutComponentImpl$RawConfigurationChangedListener;

    invoke-virtual {v0, v1, v2}, Landroid/app/ActivityThread;->addConfigurationChangedListener(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 220
    :goto_1c
    return-void
.end method


# virtual methods
.method public addWindowLayoutInfoListener(Landroid/app/Activity;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .line 108
    .local p2, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;)V

    .line 109
    .local v0, "extConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 110
    :try_start_b
    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mJavaToExtConsumers:Ljava/util/Map;

    invoke-interface {v2, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    invoke-direct {p0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->updateListenerRegistrations()V

    .line 112
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_18

    .line 113
    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->addWindowLayoutInfoListener(Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;)V

    .line 114
    return-void

    .line 112
    :catchall_18
    move-exception v2

    :try_start_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw v2
.end method

.method public addWindowLayoutInfoListener(Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .line 130
    .local p2, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 131
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_49

    .line 134
    invoke-direct {p0, p2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->containsConsumer(Landroidx/window/extensions/core/util/function/Consumer;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_49

    .line 137
    :cond_12
    invoke-virtual {p1}, Landroid/content/Context;->isUiContext()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 141
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mFoldingFeatureProducer:Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    new-instance v2, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, p2}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$$ExternalSyntheticLambda1;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/content/Context;Landroidx/window/extensions/core/util/function/Consumer;)V

    invoke-virtual {v1, v2}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->getData(Ljava/util/function/Consumer;)V

    .line 145
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    new-instance v2, Landroidx/window/extensions/util/DeduplicateConsumer;

    invoke-direct {v2, p2}, Landroidx/window/extensions/util/DeduplicateConsumer;-><init>(Landroidx/window/extensions/core/util/function/Consumer;)V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    invoke-virtual {p1}, Landroid/content/Context;->getWindowContextToken()Landroid/os/IBinder;

    move-result-object v1

    .line 148
    .local v1, "windowContextToken":Landroid/os/IBinder;
    if-eqz v1, :cond_3f

    .line 151
    new-instance v2, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;

    invoke-direct {v2, p0, v1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;-><init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroid/os/IBinder;)V

    .line 153
    .local v2, "listener":Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;
    invoke-virtual {p1, v2}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 154
    iget-object v3, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mConfigurationChangeListeners:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    .end local v1    # "windowContextToken":Landroid/os/IBinder;
    .end local v2    # "listener":Landroidx/window/extensions/layout/WindowLayoutComponentImpl$ConfigurationChangeListener;
    :cond_3f
    monitor-exit v0

    .line 157
    return-void

    .line 138
    :cond_41
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Context must be a UI Context, which should be an Activity, WindowContext or InputMethodService"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    throw v1

    .line 135
    .restart local p0    # "this":Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    :cond_49
    :goto_49
    monitor-exit v0

    return-void

    .line 156
    :catchall_4b
    move-exception v1

    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_4b

    throw v1
.end method

.method public getCurrentWindowLayoutInfo(ILandroid/app/WindowConfiguration;)Landroidx/window/extensions/layout/WindowLayoutInfo;
    .registers 5
    .param p1, "displayId"    # I
    .param p2, "windowConfiguration"    # Landroid/app/WindowConfiguration;

    .line 297
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 298
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLastReportedFoldingFeatures:Ljava/util/List;

    invoke-direct {p0, p1, p2, v1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->getWindowLayoutInfo(ILandroid/app/WindowConfiguration;Ljava/util/List;)Landroidx/window/extensions/layout/WindowLayoutInfo;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 300
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public getSupportedWindowFeatures()Landroidx/window/extensions/layout/SupportedWindowFeatures;
    .registers 2

    .line 309
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mSupportedWindowFeatures:Landroidx/window/extensions/layout/SupportedWindowFeatures;

    return-object v0
.end method

.method public removeWindowLayoutInfoListener(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .line 179
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 180
    const/4 v1, 0x0

    .line 181
    .local v1, "consumerToRemove":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    :try_start_4
    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_40

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    .line 182
    .local v3, "context":Landroid/content/Context;
    iget-object v4, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    .line 183
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/util/DeduplicateConsumer;

    .line 184
    .local v4, "deduplicateConsumer":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    invoke-virtual {v4, p1}, Landroidx/window/extensions/util/DeduplicateConsumer;->matchesConsumer(Landroidx/window/extensions/core/util/function/Consumer;)Z

    move-result v5

    if-nez v5, :cond_29

    .line 185
    goto :goto_e

    .line 187
    :cond_29
    invoke-virtual {v3}, Landroid/content/Context;->getWindowContextToken()Landroid/os/IBinder;

    move-result-object v2

    .line 188
    .local v2, "token":Landroid/os/IBinder;
    move-object v1, v4

    .line 189
    if-eqz v2, :cond_40

    .line 190
    iget-object v5, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mConfigurationChangeListeners:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/ComponentCallbacks;

    invoke-virtual {v3, v5}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 191
    iget-object v5, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mConfigurationChangeListeners:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    .end local v2    # "token":Landroid/os/IBinder;
    .end local v3    # "context":Landroid/content/Context;
    .end local v4    # "deduplicateConsumer":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    :cond_40
    if-eqz v1, :cond_4b

    .line 196
    iget-object v2, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mWindowLayoutChangeListeners:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    .line 198
    .end local v1    # "consumerToRemove":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    :cond_4b
    monitor-exit v0

    .line 199
    return-void

    .line 198
    :catchall_4d
    move-exception v1

    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_4 .. :try_end_4f} :catchall_4d

    throw v1
.end method

.method public removeWindowLayoutInfoListener(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroidx/window/extensions/layout/WindowLayoutInfo;",
            ">;)V"
        }
    .end annotation

    .line 163
    .local p1, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    iget-object v0, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->mJavaToExtConsumers:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/core/util/function/Consumer;

    .line 165
    .local v1, "extConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    invoke-direct {p0}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->updateListenerRegistrations()V

    .line 166
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_15

    .line 167
    if-eqz v1, :cond_14

    .line 168
    invoke-virtual {p0, v1}, Landroidx/window/extensions/layout/WindowLayoutComponentImpl;->removeWindowLayoutInfoListener(Landroidx/window/extensions/core/util/function/Consumer;)V

    .line 170
    :cond_14
    return-void

    .line 166
    .end local v1    # "extConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/layout/WindowLayoutInfo;>;"
    :catchall_15
    move-exception v1

    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw v1
.end method
