.class Lcom/motorola/server/enterprise/system/PowerControlPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "PowerControlPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/PowerControlPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)V
    .registers 2

    .line 181
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-nez p2, :cond_3

    return-void

    .line 185
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 186
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p2

    const v0, -0x5bb23923

    if-eq p2, v0, :cond_11

    goto :goto_27

    :cond_11
    const-string p2, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    .line 188
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-static {p1}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->-$$Nest$mgetPlugType(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)I

    move-result p1

    if-nez p1, :cond_2c

    .line 189
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/PowerControlPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->-$$Nest$mverifyAutoPowerOffPolicy(Lcom/motorola/server/enterprise/system/PowerControlPolicy;)V

    goto :goto_2c

    .line 193
    :cond_27
    :goto_27
    const-string p0, "Unrecognized action. No action has been taken."

    invoke-static {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->-$$Nest$smslogd(Ljava/lang/String;)V

    :cond_2c
    :goto_2c
    return-void
.end method
