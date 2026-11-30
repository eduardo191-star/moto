.class Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$1;
.super Landroid/content/BroadcastReceiver;
.source "MotoDevicePolicyManagerService.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V
    .registers 2

    .line 285
    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$1;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    if-nez p2, :cond_3

    return-void

    .line 290
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 291
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_21

    .line 292
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG_RECEIVER:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Received action: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :cond_21
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const v2, 0x272c3142

    if-eq v1, v2, :cond_2b

    goto :goto_5f

    :cond_2b
    const-string v1, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5f

    .line 296
    const-string p1, "android.telephony.extra.SIM_STATE"

    const/4 v1, 0x0

    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eqz v0, :cond_52

    .line 299
    sget-object p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG_RECEIVER:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "simState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_52
    const/4 p2, 0x1

    if-ne p1, p2, :cond_66

    .line 302
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$1;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSimUnlockAttemptsSinceCardPowerUp(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    goto :goto_66

    .line 306
    :cond_5f
    :goto_5f
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG_RECEIVER:Ljava/lang/String;

    const-string p1, "Unrecognized action. No action has been taken."

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_66
    :goto_66
    return-void
.end method
