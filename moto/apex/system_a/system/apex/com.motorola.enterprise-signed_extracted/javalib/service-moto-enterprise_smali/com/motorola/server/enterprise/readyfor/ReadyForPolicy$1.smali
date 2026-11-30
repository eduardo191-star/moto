.class Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "ReadyForPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$1;->this$0:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    if-nez p2, :cond_3

    return-void

    .line 61
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 62
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "action: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->-$$Nest$smslogd(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p2

    const v0, -0x49d08e2b

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p2, v0, :cond_36

    const v0, -0x33813a72    # -6.6786872E7f

    if-eq p2, v0, :cond_2c

    goto :goto_40

    :cond_2c
    const-string p2, "android.intent.action.MANAGED_PROFILE_AVAILABLE"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    move p1, v2

    goto :goto_41

    :cond_36
    const-string p2, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    move p1, v1

    goto :goto_41

    :cond_40
    :goto_40
    const/4 p1, -0x1

    :goto_41
    if-eqz p1, :cond_56

    if-eq p1, v2, :cond_4b

    .line 73
    const-string p0, "Unrecognized action. No action has been taken."

    invoke-static {p0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->-$$Nest$smslogd(Ljava/lang/String;)V

    goto :goto_60

    .line 69
    :cond_4b
    const-string p1, "ACTION_MANAGED_PROFILE_AVAILABLE"

    invoke-static {p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->-$$Nest$smslogd(Ljava/lang/String;)V

    .line 70
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$1;->this$0:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-static {p0, v2}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->-$$Nest$msetByodRestrictions(Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;Z)V

    goto :goto_60

    .line 65
    :cond_56
    const-string p1, "ACTION_MANAGED_PROFILE_UNAVAILABLE"

    invoke-static {p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->-$$Nest$smslogd(Ljava/lang/String;)V

    .line 66
    iget-object p0, p0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy$1;->this$0:Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    invoke-static {p0, v1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->-$$Nest$msetByodRestrictions(Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;Z)V

    :goto_60
    return-void
.end method
