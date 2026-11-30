.class Lcom/motorola/server/security/MotoSecureLockController$4;
.super Lcom/android/internal/policy/IKeyguardDismissCallback$Stub;
.source "MotoSecureLockController.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/MotoSecureLockController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/MotoSecureLockController;)V
    .registers 2

    .line 288
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecureLockController$4;->this$0:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-direct {p0}, Lcom/android/internal/policy/IKeyguardDismissCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismissCancelled()V
    .registers 2

    .line 301
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string v0, "onDismissCancelled"

    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDismissError()V
    .registers 2

    .line 291
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string v0, "onDismissError"

    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDismissSucceeded()V
    .registers 2

    .line 296
    invoke-static {}, Lcom/motorola/server/security/MotoSecureLockController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string v0, "onDismissSucceeded"

    invoke-static {p0, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
