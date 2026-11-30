.class Lcom/motorola/server/security/MotoSecureLockController$2;
.super Ljava/lang/Object;
.source "MotoSecureLockController.java"

# interfaces
.implements Landroid/app/KeyguardManager$KeyguardLockedStateListener;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/MotoSecureLockController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/MotoSecureLockController;)V
    .registers 2

    .line 131
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController$2;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyguardLockedStateChanged(Z)V
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$2;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {v0}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$misMotoSecureLockEnabled(Lcom/motorola/server/security/MotoSecureLockController;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 136
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecureLockController$2;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {v0, p1}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$mupdateSecureLockProperty(Lcom/motorola/server/security/MotoSecureLockController;Z)V

    if-nez p1, :cond_19

    .line 138
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController$2;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$fgetmAudioManager(Lcom/motorola/server/security/MotoSecureLockController;)Landroid/media/AudioManager;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->setMicrophoneMute(Z)V

    :cond_19
    return-void
.end method
