.class public final Landroidx/window/common/RawFoldingFeatureProducer;
.super Landroidx/window/util/BaseDataProducer;
.source "RawFoldingFeatureProducer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/common/RawFoldingFeatureProducer$SettingsObserver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/window/util/BaseDataProducer<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field private static final DISPLAY_FEATURES:Ljava/lang/String; = "display_features"


# instance fields
.field private final mDisplayFeaturesUri:Landroid/net/Uri;

.field private final mObserver:Landroid/database/ContentObserver;

.field private mRegisteredObservers:Z

.field private final mResolver:Landroid/content/ContentResolver;

.field private final mResourceFeature:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDisplayFeaturesUri(Landroidx/window/common/RawFoldingFeatureProducer;)Landroid/net/Uri;
    .registers 1

    iget-object p0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mDisplayFeaturesUri:Landroid/net/Uri;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetFeatureString(Landroidx/window/common/RawFoldingFeatureProducer;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Landroidx/window/common/RawFoldingFeatureProducer;->getFeatureString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 58
    invoke-direct {p0}, Landroidx/window/util/BaseDataProducer;-><init>()V

    .line 50
    nop

    .line 51
    const-string v0, "display_features"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mDisplayFeaturesUri:Landroid/net/Uri;

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mResolver:Landroid/content/ContentResolver;

    .line 60
    new-instance v0, Landroidx/window/common/RawFoldingFeatureProducer$SettingsObserver;

    invoke-direct {v0, p0}, Landroidx/window/common/RawFoldingFeatureProducer$SettingsObserver;-><init>(Landroidx/window/common/RawFoldingFeatureProducer;)V

    iput-object v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mObserver:Landroid/database/ContentObserver;

    .line 61
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1040257

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mResourceFeature:Ljava/lang/String;

    .line 62
    return-void
.end method

.method static synthetic access$000(Landroidx/window/common/RawFoldingFeatureProducer;Ljava/lang/Object;)V
    .registers 2
    .param p0, "x0"    # Landroidx/window/common/RawFoldingFeatureProducer;
    .param p1, "x1"    # Ljava/lang/Object;

    .line 47
    invoke-virtual {p0, p1}, Landroidx/window/common/RawFoldingFeatureProducer;->notifyDataChanged(Ljava/lang/Object;)V

    return-void
.end method

.method private getFeatureString()Ljava/lang/String;
    .registers 3

    .line 80
    iget-object v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mResolver:Landroid/content/ContentResolver;

    const-string v1, "display_features"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 81
    .local v0, "settingsFeature":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 82
    iget-object v1, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mResourceFeature:Ljava/lang/String;

    return-object v1

    .line 84
    :cond_11
    return-object v0
.end method

.method private registerObserversIfNeeded()V
    .registers 5

    .line 107
    iget-boolean v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mRegisteredObservers:Z

    if-eqz v0, :cond_5

    .line 108
    return-void

    .line 110
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mRegisteredObservers:Z

    .line 111
    iget-object v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mDisplayFeaturesUri:Landroid/net/Uri;

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 113
    return-void
.end method

.method private unregisterObserversIfNeeded()V
    .registers 3

    .line 120
    iget-boolean v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mRegisteredObservers:Z

    if-nez v0, :cond_5

    .line 121
    return-void

    .line 123
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mRegisteredObservers:Z

    .line 124
    iget-object v0, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Landroidx/window/common/RawFoldingFeatureProducer;->mObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 125
    return-void
.end method


# virtual methods
.method public getCurrentData()Ljava/util/Optional;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 99
    invoke-direct {p0}, Landroidx/window/common/RawFoldingFeatureProducer;->getFeatureString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method public getData(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 67
    .local p1, "dataConsumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/String;>;"
    invoke-direct {p0}, Landroidx/window/common/RawFoldingFeatureProducer;->getFeatureString()Ljava/lang/String;

    move-result-object v0

    .line 68
    .local v0, "displayFeaturesString":Ljava/lang/String;
    if-nez v0, :cond_c

    .line 69
    const-string v1, ""

    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_f

    .line 71
    :cond_c
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 73
    :goto_f
    return-void
.end method

.method protected onListenersChanged()V
    .registers 2

    .line 89
    invoke-virtual {p0}, Landroidx/window/common/RawFoldingFeatureProducer;->hasListeners()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 90
    invoke-direct {p0}, Landroidx/window/common/RawFoldingFeatureProducer;->registerObserversIfNeeded()V

    goto :goto_d

    .line 92
    :cond_a
    invoke-direct {p0}, Landroidx/window/common/RawFoldingFeatureProducer;->unregisterObserversIfNeeded()V

    .line 94
    :goto_d
    return-void
.end method
