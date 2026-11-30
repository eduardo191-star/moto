.class final Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;
.super Ljava/lang/Object;
.source "AppOptInDefaultNetworkController.java"

# interfaces
.implements Landroid/app/role/OnRoleHoldersChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DefaultMessageRoleListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)V
    .registers 2

    .line 116
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)V

    return-void
.end method


# virtual methods
.method public onRoleHoldersChanged(Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 4

    .line 120
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->-$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 121
    const-string v0, "android.app.role.SMS"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->-$$Nest$mupdateSatelliteRoleSmsUids(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;Landroid/os/UserHandle;)Z

    move-result p1

    if-eqz p1, :cond_29

    .line 122
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->-$$Nest$fgetmLog(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p1

    const-string p2, "ROLE_SMS Change detected "

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 123
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->-$$Nest$mreportAppOptInDefaultNetworkPolicies(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)V

    :cond_29
    return-void
.end method

.method public register()V
    .registers 4

    .line 129
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->-$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/os/Handler;

    move-result-object v1

    .line 130
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider$$ExternalSyntheticLambda1;-><init>(Landroid/os/Handler;)V

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    .line 129
    invoke-virtual {v0, v2, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$Dependencies;->addOnRoleHoldersChangedListenerAsUser(Ljava/util/concurrent/Executor;Landroid/app/role/OnRoleHoldersChangedListener;Landroid/os/UserHandle;)V
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception v0

    .line 132
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController$DefaultMessageRoleListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;->-$$Nest$fgetmLog(Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not register satellite controller listener due to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    return-void
.end method
