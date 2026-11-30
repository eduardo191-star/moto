.class Landroidx/window/sidecar/SampleSidecarImpl;
.super Landroidx/window/sidecar/StubSidecar;
.source "SampleSidecarImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;
    }
.end annotation


# instance fields
.field private mStoredFeatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$6h1o7UYoSkXfUSFt2t9mzyMCHIg(Landroidx/window/sidecar/SampleSidecarImpl;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/sidecar/SampleSidecarImpl;->onDisplayFeaturesChanged(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmStoredFeatures(Landroidx/window/sidecar/SampleSidecarImpl;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroidx/window/sidecar/SampleSidecarImpl;->mStoredFeatures:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monDisplayFeaturesChanged(Landroidx/window/sidecar/SampleSidecarImpl;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/sidecar/SampleSidecarImpl;->onDisplayFeaturesChanged(Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 44
    invoke-direct {p0}, Landroidx/window/sidecar/StubSidecar;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/sidecar/SampleSidecarImpl;->mStoredFeatures:Ljava/util/List;

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    new-instance v1, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;-><init>(Landroidx/window/sidecar/SampleSidecarImpl;Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged-IA;)V

    .line 46
    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 47
    new-instance v0, Landroidx/window/common/RawFoldingFeatureProducer;

    invoke-direct {v0, p1}, Landroidx/window/common/RawFoldingFeatureProducer;-><init>(Landroid/content/Context;)V

    .line 48
    .local v0, "settingsFeatureProducer":Landroidx/window/common/RawFoldingFeatureProducer;
    new-instance v1, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    const-class v2, Landroid/hardware/devicestate/DeviceStateManager;

    .line 51
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/devicestate/DeviceStateManager;

    invoke-direct {v1, p1, v0, v2}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;-><init>(Landroid/content/Context;Landroidx/window/common/RawFoldingFeatureProducer;Landroid/hardware/devicestate/DeviceStateManager;)V

    .line 53
    .local v1, "foldingFeatureProducer":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;>;"
    new-instance v2, Landroidx/window/sidecar/SampleSidecarImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Landroidx/window/sidecar/SampleSidecarImpl$$ExternalSyntheticLambda0;-><init>(Landroidx/window/sidecar/SampleSidecarImpl;)V

    invoke-virtual {v1, v2}, Landroidx/window/util/BaseDataProducer;->addDataChangedCallback(Ljava/util/function/Consumer;)V

    .line 54
    return-void
.end method

.method private onDisplayFeaturesChanged(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)V"
        }
    .end annotation

    .line 61
    .local p1, "storedFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    invoke-direct {p0, p1}, Landroidx/window/sidecar/SampleSidecarImpl;->setStoredFeatures(Ljava/util/List;)V

    .line 62
    invoke-virtual {p0}, Landroidx/window/sidecar/SampleSidecarImpl;->getDeviceState()Landroidx/window/sidecar/SidecarDeviceState;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/sidecar/SampleSidecarImpl;->updateDeviceState(Landroidx/window/sidecar/SidecarDeviceState;)V

    .line 63
    invoke-virtual {p0}, Landroidx/window/sidecar/SampleSidecarImpl;->getWindowsListeningForLayoutChanges()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    .line 64
    .local v1, "windowToken":Landroid/os/IBinder;
    invoke-virtual {p0, v1}, Landroidx/window/sidecar/SampleSidecarImpl;->getWindowLayoutInfo(Landroid/os/IBinder;)Landroidx/window/sidecar/SidecarWindowLayoutInfo;

    move-result-object v2

    .line 65
    .local v2, "newLayout":Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    invoke-virtual {p0, v1, v2}, Landroidx/window/sidecar/SampleSidecarImpl;->updateWindowLayout(Landroid/os/IBinder;Landroidx/window/sidecar/SidecarWindowLayoutInfo;)V

    .line 66
    .end local v1    # "windowToken":Landroid/os/IBinder;
    .end local v2    # "newLayout":Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    goto :goto_12

    .line 67
    :cond_26
    return-void
.end method

.method private setStoredFeatures(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)V"
        }
    .end annotation

    .line 57
    .local p1, "storedFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    iput-object p1, p0, Landroidx/window/sidecar/SampleSidecarImpl;->mStoredFeatures:Ljava/util/List;

    .line 58
    return-void
.end method


# virtual methods
.method public getDeviceState()Landroidx/window/sidecar/SidecarDeviceState;
    .registers 2

    .line 72
    iget-object v0, p0, Landroidx/window/sidecar/SampleSidecarImpl;->mStoredFeatures:Ljava/util/List;

    invoke-static {v0}, Landroidx/window/sidecar/SidecarHelper;->calculateDeviceState(Ljava/util/List;)Landroidx/window/sidecar/SidecarDeviceState;

    move-result-object v0

    return-object v0
.end method

.method public getWindowLayoutInfo(Landroid/os/IBinder;)Landroidx/window/sidecar/SidecarWindowLayoutInfo;
    .registers 3
    .param p1, "windowToken"    # Landroid/os/IBinder;

    .line 78
    iget-object v0, p0, Landroidx/window/sidecar/SampleSidecarImpl;->mStoredFeatures:Ljava/util/List;

    invoke-static {p1, v0}, Landroidx/window/sidecar/SidecarHelper;->calculateWindowLayoutInfo(Landroid/os/IBinder;Ljava/util/List;)Landroidx/window/sidecar/SidecarWindowLayoutInfo;

    move-result-object v0

    return-object v0
.end method

.method protected onListenersChanged()V
    .registers 2

    .line 83
    invoke-virtual {p0}, Landroidx/window/sidecar/SampleSidecarImpl;->hasListeners()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 84
    iget-object v0, p0, Landroidx/window/sidecar/SampleSidecarImpl;->mStoredFeatures:Ljava/util/List;

    invoke-direct {p0, v0}, Landroidx/window/sidecar/SampleSidecarImpl;->onDisplayFeaturesChanged(Ljava/util/List;)V

    .line 86
    :cond_b
    return-void
.end method
