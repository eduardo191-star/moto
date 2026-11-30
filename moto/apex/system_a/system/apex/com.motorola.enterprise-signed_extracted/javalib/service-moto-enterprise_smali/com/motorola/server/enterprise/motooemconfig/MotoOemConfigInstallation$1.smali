.class Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;
.super Landroid/content/BroadcastReceiver;
.source "MotoOemConfigInstallation.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;


# direct methods
.method public static synthetic $r8$lambda$D5CMsDMIjUCPzPtzlwCktPIOldE(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LGtHlpuJzmQKZycNsOBc088ksQ8(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;->lambda$onReceive$1(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;->this$0:Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 2

    .line 74
    iget-object p0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;->this$0:Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->-$$Nest$mhandlePackageAdded(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;Landroid/content/Intent;)V

    return-void
.end method

.method private synthetic lambda$onReceive$1(Landroid/content/Intent;)V
    .registers 2

    .line 79
    iget-object p0, p0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;->this$0:Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->-$$Nest$mhandlePackageRemoved(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    if-nez p2, :cond_3

    return-void

    .line 67
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 68
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_23

    .line 69
    invoke-static {}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    :cond_23
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x1f50b9c2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3d

    const v1, 0x5c1076e2

    if-eq v0, v1, :cond_33

    goto :goto_47

    :cond_33
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_47

    const/4 p1, 0x0

    goto :goto_48

    :cond_3d
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_47

    move p1, v2

    goto :goto_48

    :cond_47
    :goto_47
    const/4 p1, -0x1

    :goto_48
    if-eqz p1, :cond_64

    if-eq p1, v2, :cond_56

    .line 83
    invoke-static {}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Unrecognized action. No action has been taken."

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_71

    .line 78
    :cond_56
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;Landroid/content/Intent;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 80
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_71

    .line 73
    :cond_64
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/motooemconfig/MotoOemConfigInstallation$1;Landroid/content/Intent;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 75
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :goto_71
    return-void
.end method
