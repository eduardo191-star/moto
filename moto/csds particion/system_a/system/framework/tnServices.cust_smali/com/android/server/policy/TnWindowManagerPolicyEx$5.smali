.class Lcom/android/server/policy/TnWindowManagerPolicyEx$5;
.super Landroid/hardware/TriggerEventListener;
.source "TnWindowManagerPolicyEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/policy/TnWindowManagerPolicyEx;->systemReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;


# direct methods
.method public static synthetic $r8$lambda$oXOsaW_P7sgp2lhQ3sw21INZ1rU(Lcom/android/server/policy/TnWindowManagerPolicyEx$5;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->lambda$onTrigger$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/policy/TnWindowManagerPolicyEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 200
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-direct {p0}, Landroid/hardware/TriggerEventListener;-><init>()V

    return-void
.end method

.method private synthetic lambda$onTrigger$0()V
    .registers 3

    .line 223
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmPowerLock(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 224
    :try_start_7
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mregisterSignificantMoveSensorLocked(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    .line 225
    monitor-exit v0

    .line 226
    return-void

    .line 225
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw v1
.end method


# virtual methods
.method public onTrigger(Landroid/hardware/TriggerEvent;)V
    .registers 7
    .param p1, "event"    # Landroid/hardware/TriggerEvent;

    .line 203
    const-string v0, "TnWindowManagerPolicyEx"

    const-string v1, "Significant move sensor triggered"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmPowerLock(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 205
    :try_start_e
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmIsSignificantMoveRegistered(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    move-result v1

    if-nez v1, :cond_24

    .line 206
    const-string v1, "TnWindowManagerPolicyEx"

    const-string v2, "Significant move sensor has been unregistered, skip"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mregisterSignificantMoveSensorLocked(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    .line 208
    monitor-exit v0

    return-void

    .line 210
    :cond_24
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fputmIsSignificantMoveRegistered(Lcom/android/server/policy/TnWindowManagerPolicyEx;Z)V

    .line 211
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_e .. :try_end_2b} :catchall_57

    .line 215
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmIsPickUpEnabled(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 216
    const-string v0, "TnWindowManagerPolicyEx"

    const-string v1, "Doze is not enabled or pick up gesture is not enabled"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    return-void

    .line 220
    :cond_3b
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mshowAod(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    move-result v0

    .line 222
    .local v0, "needDelay":Z
    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$5;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmHandler(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/policy/TnWindowManagerPolicyEx$5$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/policy/TnWindowManagerPolicyEx$5$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/policy/TnWindowManagerPolicyEx$5;)V

    .line 226
    if-eqz v0, :cond_51

    const-wide/16 v3, 0x1388

    goto :goto_53

    :cond_51
    const-wide/16 v3, 0x0

    .line 222
    :goto_53
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 227
    return-void

    .line 211
    .end local v0    # "needDelay":Z
    :catchall_57
    move-exception v1

    :try_start_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    throw v1
.end method
