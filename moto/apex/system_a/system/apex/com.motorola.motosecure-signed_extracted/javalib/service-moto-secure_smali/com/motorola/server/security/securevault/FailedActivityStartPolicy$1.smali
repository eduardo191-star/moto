.class Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;
.super Ljava/lang/Object;
.source "FailedActivityStartPolicy.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;)V
    .registers 2

    .line 32
    iput-object p1, p0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;->this$0:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 36
    :try_start_0
    const-string v0, "activity_start_failed_dialog_title"

    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 37
    const-string v1, "activity_start_failed_dialog_button"

    invoke-static {v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 38
    const-string v2, "activity_start_failed_dialog_message"

    invoke-static {v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 39
    iget-object v3, p0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;->this$0:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

    .line 40
    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "display"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/display/DisplayManager;

    .line 41
    invoke-virtual {v3}, Landroid/hardware/display/DisplayManager;->getDisplays()[Landroid/view/Display;

    move-result-object v3

    if-eqz v3, :cond_7e

    .line 42
    array-length v4, v3

    if-lez v4, :cond_7e

    .line 43
    iget-object v4, p0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;->this$0:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

    invoke-virtual {v4}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v4

    invoke-virtual {v4}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    aget-object v3, v3, v5

    invoke-virtual {v4, v3}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_7e

    .line 45
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    if-eqz v2, :cond_51

    .line 47
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    goto :goto_5a

    :catch_4f
    move-exception p0

    goto :goto_77

    .line 49
    :cond_51
    iget-object v2, p0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;->this$0:Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;

    invoke-static {v2}, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;->-$$Nest$mgetPlatformFailedActivityStartMessage(Lcom/motorola/server/security/securevault/FailedActivityStartPolicy;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :goto_5a
    if-eqz v0, :cond_5f

    .line 52
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    :cond_5f
    if-eqz v1, :cond_6a

    .line 55
    new-instance v0, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1$1;-><init>(Lcom/motorola/server/security/securevault/FailedActivityStartPolicy$1;)V

    const/4 p0, -0x1

    invoke-virtual {v3, p0, v1, v0}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 66
    :cond_6a
    invoke-virtual {v3}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x7d3

    invoke-virtual {p0, v0}, Landroid/view/Window;->setType(I)V

    .line 67
    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_76} :catch_4f

    goto :goto_7e

    .line 71
    :goto_77
    const-string v0, "SecureVault"

    const-string v1, "handleFailedActivityStart "

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7e
    :goto_7e
    return-void
.end method
