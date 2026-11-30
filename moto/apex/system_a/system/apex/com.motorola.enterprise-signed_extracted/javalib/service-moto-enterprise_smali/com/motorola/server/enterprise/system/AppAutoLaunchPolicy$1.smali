.class Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "AppAutoLaunchPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;


# direct methods
.method public static synthetic $r8$lambda$1nsWrwix1BWnVUXSP5YxIFmQkq8(Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 2

    .line 93
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->-$$Nest$mlaunchApps(Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    .line 88
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Received action: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->-$$Nest$smslogd(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x5c1076e2

    if-eq v0, v1, :cond_25

    goto :goto_3b

    :cond_25
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 92
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy$1;Landroid/content/Intent;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 94
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_40

    .line 97
    :cond_3b
    :goto_3b
    const-string p0, "Unrecognized action. No action has been taken."

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->-$$Nest$smslogd(Ljava/lang/String;)V

    :goto_40
    return-void
.end method
