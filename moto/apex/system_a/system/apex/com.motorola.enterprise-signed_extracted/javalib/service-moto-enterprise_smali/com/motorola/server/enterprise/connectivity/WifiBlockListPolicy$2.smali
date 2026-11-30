.class Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;
.super Landroid/content/BroadcastReceiver;
.source "WifiBlockListPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;


# direct methods
.method public static synthetic $r8$lambda$3wa_Tf1nhnB4CJuT21179rT12Mo(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;->lambda$onReceive$0(Landroid/content/Intent;)V

    return-void
.end method

.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;)V
    .registers 2

    .line 240
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;->this$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Intent;)V
    .registers 2

    .line 252
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;->this$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->-$$Nest$mhandlePackageAdded(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    if-nez p2, :cond_3

    return-void

    .line 245
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 246
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_21

    .line 247
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;->this$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WifiBlockListPolicy: Received action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    .line 249
    :cond_21
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x5c1076e2

    if-eq v0, v1, :cond_2b

    goto :goto_41

    :cond_2b
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    .line 251
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;Landroid/content/Intent;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 253
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_48

    .line 256
    :cond_41
    :goto_41
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy$2;->this$0:Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    const-string p1, "WifiBlockListPolicy: Unrecognized action. No action has been taken."

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/NetworkProtectionPolicy;->slogd(Ljava/lang/String;)V

    :goto_48
    return-void
.end method
