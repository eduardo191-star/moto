.class Lcom/motorola/server/security/MotoSecureLockController$1;
.super Landroid/content/BroadcastReceiver;
.source "MotoSecureLockController.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/MotoSecureLockController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/MotoSecureLockController;)V
    .registers 2

    .line 82
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController$1;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 85
    const-string p1, "android.intent.extra.UID"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v0, :cond_a

    return-void

    .line 87
    :cond_a
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ACTION_UID_REMOVED for uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController$1;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$mupdateAllowedUids(Lcom/motorola/server/security/MotoSecureLockController;IZ)Z

    return-void
.end method
