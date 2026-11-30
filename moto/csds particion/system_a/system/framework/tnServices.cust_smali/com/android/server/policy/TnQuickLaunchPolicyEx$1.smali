.class Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;
.super Landroid/hardware/TriggerEventListener;
.source "TnQuickLaunchPolicyEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/policy/TnQuickLaunchPolicyEx;->init(Landroid/content/Context;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;


# direct methods
.method constructor <init>(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/policy/TnQuickLaunchPolicyEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-direct {p0}, Landroid/hardware/TriggerEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onTrigger(Landroid/hardware/TriggerEvent;)V
    .registers 6
    .param p1, "event"    # Landroid/hardware/TriggerEvent;

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mTryPage mTryPage = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-static {v1}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$fgetmTryPage(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnQuickLaunchImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mTryPage mPowerManager.isScreenOn() = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-static {v2}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$fgetmPowerManager(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)Landroid/os/PowerManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$fgetmTryPage(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_75

    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$fgetmPowerManager(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)Landroid/os/PowerManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-nez v0, :cond_54

    goto :goto_75

    .line 98
    :cond_54
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-virtual {v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->handleQuickLaunch()V

    .line 99
    iget-object v0, p1, Landroid/hardware/TriggerEvent;->values:[F

    const/4 v2, 0x0

    aget v0, v0, v2

    .line 100
    .local v0, "value":F
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onTrigger value = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7a

    .line 96
    .end local v0    # "value":F
    :cond_75
    :goto_75
    const-string v0, "Power off or try it out page now ,ship"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    :goto_7a
    iget-object v0, p0, Lcom/android/server/policy/TnQuickLaunchPolicyEx$1;->this$0:Lcom/android/server/policy/TnQuickLaunchPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnQuickLaunchPolicyEx;->-$$Nest$mregisterTapTapSensorLocked(Lcom/android/server/policy/TnQuickLaunchPolicyEx;)V

    .line 105
    return-void
.end method
