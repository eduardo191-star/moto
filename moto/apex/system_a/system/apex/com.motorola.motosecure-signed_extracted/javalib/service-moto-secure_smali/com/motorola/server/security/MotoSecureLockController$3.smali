.class Lcom/motorola/server/security/MotoSecureLockController$3;
.super Landroid/database/ContentObserver;
.source "MotoSecureLockController.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/MotoSecureLockController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/MotoSecureLockController;Landroid/os/Handler;)V
    .registers 3

    .line 161
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController$3;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3

    .line 163
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Settings toggle changed"

    invoke-static {p1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecureLockController$3;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-static {p0}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$monSecureLockSettingsToggleChange(Lcom/motorola/server/security/MotoSecureLockController;)V

    return-void
.end method
