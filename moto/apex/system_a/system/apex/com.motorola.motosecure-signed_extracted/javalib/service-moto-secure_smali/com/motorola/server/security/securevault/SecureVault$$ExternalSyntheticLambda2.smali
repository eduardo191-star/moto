.class public final synthetic Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/SecureVault;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/SecureVault;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/SecureVault;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/SecureVault;->$r8$lambda$QQk0dtZDH0dX99gL5RJELnQ43Qo(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;)V

    return-void
.end method
