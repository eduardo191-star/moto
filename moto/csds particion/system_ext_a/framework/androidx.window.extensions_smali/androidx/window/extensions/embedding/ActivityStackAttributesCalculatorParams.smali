.class public Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;
.super Ljava/lang/Object;
.source "ActivityStackAttributesCalculatorParams.java"


# instance fields
.field private final mActivityStackTag:Ljava/lang/String;

.field private final mLaunchOptions:Landroid/os/Bundle;

.field private final mParentContainerInfo:Landroidx/window/extensions/embedding/ParentContainerInfo;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/ParentContainerInfo;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 4
    .param p1, "parentContainerInfo"    # Landroidx/window/extensions/embedding/ParentContainerInfo;
    .param p2, "activityStackTag"    # Ljava/lang/String;
    .param p3, "launchOptions"    # Landroid/os/Bundle;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mParentContainerInfo:Landroidx/window/extensions/embedding/ParentContainerInfo;

    .line 57
    iput-object p2, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mActivityStackTag:Ljava/lang/String;

    .line 58
    iput-object p3, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mLaunchOptions:Landroid/os/Bundle;

    .line 59
    return-void
.end method


# virtual methods
.method public getActivityStackTag()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 76
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mActivityStackTag:Ljava/lang/String;

    return-object v0
.end method

.method public getLaunchOptions()Landroid/os/Bundle;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 95
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mLaunchOptions:Landroid/os/Bundle;

    return-object v0
.end method

.method public getParentContainerInfo()Landroidx/window/extensions/embedding/ParentContainerInfo;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x6
    .end annotation

    .line 67
    iget-object v0, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mParentContainerInfo:Landroidx/window/extensions/embedding/ParentContainerInfo;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":{parentContainerInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mParentContainerInfo:Landroidx/window/extensions/embedding/ParentContainerInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "activityStackTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mActivityStackTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "launchOptions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;->mLaunchOptions:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
