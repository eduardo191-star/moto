.class final Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;
.super Landroidx/window/common/EmptyLifecycleCallbacksAdapter;
.source "SampleSidecarImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/sidecar/SampleSidecarImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "NotifyOnConfigurationChanged"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/sidecar/SampleSidecarImpl;


# direct methods
.method private constructor <init>(Landroidx/window/sidecar/SampleSidecarImpl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 88
    iput-object p1, p0, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/sidecar/SampleSidecarImpl;

    invoke-direct {p0}, Landroidx/window/common/EmptyLifecycleCallbacksAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/sidecar/SampleSidecarImpl;Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;-><init>(Landroidx/window/sidecar/SampleSidecarImpl;)V

    return-void
.end method

.method private onDisplayFeaturesChangedForActivity(Landroid/app/Activity;)V
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .line 103
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v0, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    .line 104
    .local v0, "token":Landroid/os/IBinder;
    if-eqz v0, :cond_16

    iget-object v1, p0, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/sidecar/SampleSidecarImpl;

    iget-object v1, v1, Landroidx/window/sidecar/SampleSidecarImpl;->mWindowLayoutChangeListenerTokens:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 105
    :cond_16
    iget-object v1, p0, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/sidecar/SampleSidecarImpl;

    iget-object v2, p0, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;->this$0:Landroidx/window/sidecar/SampleSidecarImpl;

    invoke-static {v2}, Landroidx/window/sidecar/SampleSidecarImpl;->-$$Nest$fgetmStoredFeatures(Landroidx/window/sidecar/SampleSidecarImpl;)Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/window/sidecar/SampleSidecarImpl;->-$$Nest$monDisplayFeaturesChanged(Landroidx/window/sidecar/SampleSidecarImpl;Ljava/util/List;)V

    .line 107
    :cond_21
    return-void
.end method


# virtual methods
.method public onActivityConfigurationChanged(Landroid/app/Activity;)V
    .registers 2
    .param p1, "activity"    # Landroid/app/Activity;

    .line 98
    invoke-super {p0, p1}, Landroidx/window/common/EmptyLifecycleCallbacksAdapter;->onActivityConfigurationChanged(Landroid/app/Activity;)V

    .line 99
    invoke-direct {p0, p1}, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;->onDisplayFeaturesChangedForActivity(Landroid/app/Activity;)V

    .line 100
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "savedInstanceState"    # Landroid/os/Bundle;

    .line 92
    invoke-super {p0, p1, p2}, Landroidx/window/common/EmptyLifecycleCallbacksAdapter;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 93
    invoke-direct {p0, p1}, Landroidx/window/sidecar/SampleSidecarImpl$NotifyOnConfigurationChanged;->onDisplayFeaturesChangedForActivity(Landroid/app/Activity;)V

    .line 94
    return-void
.end method
