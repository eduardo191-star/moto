.class Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "BasePermissionPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/BasePermissionPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/BasePermissionPolicy;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/BasePermissionPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    if-nez p2, :cond_3

    return-void

    .line 61
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 62
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/BasePermissionPolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x5c1076e2

    if-eq v0, v1, :cond_27

    goto :goto_8a

    :cond_27
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 65
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 66
    const-string v0, "android.intent.extra.UID"

    const/16 v1, -0x270f

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 67
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/BasePermissionPolicy;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Added:  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", assigned to: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 70
    iget-object p2, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/BasePermissionPolicy;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabledForComponent(Ljava/lang/String;I)Z

    move-result p2

    if-eqz p2, :cond_8a

    .line 71
    iget-object p2, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/BasePermissionPolicy;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Package under policy installed. Granting permission to: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->slogd(Ljava/lang/String;)V

    .line 72
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BasePermissionPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/BasePermissionPolicy;

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->grantPermissionToApps(Ljava/lang/String;I)V

    :cond_8a
    :goto_8a
    return-void
.end method
