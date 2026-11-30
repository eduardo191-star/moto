.class Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;
.super Landroid/content/BroadcastReceiver;
.source "MotoDevicePolicyManagerService.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;


# direct methods
.method public static synthetic $r8$lambda$Hewf0v5RMmtuElvNqXQo4KP-Lbc(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->lambda$onReceive$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$Rq40JJId-2mCW5MV3dZd2PX-kEw(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->lambda$onReceive$1(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jtEtcpfNbmG8KGxqQOzXXk_cbHA(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->lambda$onReceive$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$xThSzEEpTx_tsd5-f2WGz1w3NVE(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->lambda$onReceive$0()V

    return-void
.end method

.method constructor <init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V
    .registers 2

    .line 311
    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0()V
    .registers 2

    .line 325
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mrefreshPolicies(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private synthetic lambda$onReceive$1(Landroid/content/Intent;)V
    .registers 5

    .line 331
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 332
    const-string v1, "android.intent.extra.REPLACING"

    const/4 v2, 0x0

    .line 333
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 334
    :cond_f
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mrefreshPolicies(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 335
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mreapplyRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Landroid/content/Intent;)V

    :cond_1d
    return-void
.end method

.method private synthetic lambda$onReceive$2()V
    .registers 2

    .line 341
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 345
    :cond_9
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isDeviceManaged()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    .line 346
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isAndroidEnterpriseProfileOwner()Z

    move-result v0

    if-nez v0, :cond_26

    .line 347
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->resetPolicies()V

    :cond_26
    return-void
.end method

.method private synthetic lambda$onReceive$3()V
    .registers 1

    .line 353
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->resetPolicies()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    if-nez p2, :cond_3

    return-void

    .line 318
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 319
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_21

    .line 320
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG_GLOBAL_RECEIVER:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    :cond_21
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x4

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_aa

    goto :goto_5f

    :sswitch_2d
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5f

    move p1, v4

    goto :goto_60

    :sswitch_37
    const-string v0, "android.intent.action.USER_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5f

    const/4 p1, 0x0

    goto :goto_60

    :sswitch_41
    const-string v0, "android.intent.action.MANAGED_PROFILE_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5f

    move p1, v3

    goto :goto_60

    :sswitch_4b
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5f

    move p1, v2

    goto :goto_60

    :sswitch_55
    const-string v0, "android.app.action.DEVICE_OWNER_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5f

    move p1, v1

    goto :goto_60

    :cond_5f
    :goto_5f
    const/4 p1, -0x1

    :goto_60
    if-eqz p1, :cond_9c

    if-eq p1, v4, :cond_8e

    if-eq p1, v2, :cond_8e

    if-eq p1, v1, :cond_80

    if-eq p1, v3, :cond_72

    .line 357
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG_GLOBAL_RECEIVER:Ljava/lang/String;

    const-string p1, "Unrecognized action. No action has been taken."

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a9

    .line 352
    :cond_72
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 354
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_a9

    .line 340
    :cond_80
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 349
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_a9

    .line 330
    :cond_8e
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;Landroid/content/Intent;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 337
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_a9

    .line 324
    :cond_9c
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$2;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 326
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :goto_a9
    return-void

    :sswitch_data_aa
    .sparse-switch
        0x161995ab -> :sswitch_55
        0x1f50b9c2 -> :sswitch_4b
        0x3eac4465 -> :sswitch_41
        0x42dd01f1 -> :sswitch_37
        0x5c1076e2 -> :sswitch_2d
    .end sparse-switch
.end method
