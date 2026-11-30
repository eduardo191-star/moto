.class Lcom/motorola/server/enterprise/system/DeviceAdminPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "DeviceAdminPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;)V
    .registers 2

    .line 69
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    if-nez p2, :cond_3

    return-void

    .line 73
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 74
    invoke-static {}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->-$$Nest$sfgetDEBUG_LOG()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 75
    invoke-static {}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :cond_25
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x5c1076e2

    if-eq v0, v1, :cond_2f

    goto :goto_9e

    :cond_2f
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9e

    .line 79
    invoke-static {}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->-$$Nest$sfgetDEBUG_LOG()Z

    move-result p1

    if-eqz p1, :cond_6d

    .line 80
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 81
    const-string v0, "android.intent.extra.UID"

    const/16 v1, -0x270f

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 82
    invoke-static {}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v1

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

    invoke-static {v1, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :cond_6d
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 86
    iget-object p2, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    invoke-static {p2, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->-$$Nest$misPackageNameUnderPolicy(Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_9e

    .line 87
    invoke-static {}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Package installed. Enforcing policy: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy$1;->this$0:Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->-$$Nest$msetActiveAdmins(Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;[Ljava/lang/String;)V

    :cond_9e
    :goto_9e
    return-void
.end method
