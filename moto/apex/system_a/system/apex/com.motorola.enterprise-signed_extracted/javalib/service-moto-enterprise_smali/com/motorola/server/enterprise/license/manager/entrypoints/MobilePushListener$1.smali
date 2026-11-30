.class Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener$1;
.super Landroid/content/BroadcastReceiver;
.source "MobilePushListener.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;)V
    .registers 2

    .line 29
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener$1;->this$0:Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-nez p2, :cond_3

    return-void

    .line 34
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 36
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MobilePushListener - Received action: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->d(Ljava/lang/String;)V

    .line 38
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p2

    const v0, 0x7accedb7

    if-eq p2, v0, :cond_25

    goto :goto_32

    :cond_25
    const-string p2, "com.motorola.enterprise.license.ACTION_FCM_MESSAGE"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    .line 40
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener$1;->this$0:Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;

    invoke-static {p0}, Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;->-$$Nest$monPushReceived(Lcom/motorola/server/enterprise/license/manager/entrypoints/MobilePushListener;)V

    :cond_32
    :goto_32
    return-void
.end method
