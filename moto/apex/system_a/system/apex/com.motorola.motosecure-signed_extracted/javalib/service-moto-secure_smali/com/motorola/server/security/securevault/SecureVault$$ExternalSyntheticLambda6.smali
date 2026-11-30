.class public final synthetic Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/SecureVault;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/PrintWriter;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;->f$0:Lcom/motorola/server/security/securevault/SecureVault;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;->f$2:Ljava/io/PrintWriter;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;->f$0:Lcom/motorola/server/security/securevault/SecureVault;

    iget-object v1, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda6;->f$2:Ljava/io/PrintWriter;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/SecureVault;->$r8$lambda$JEutorunmhEcRw8BHKSk_icHYH8(Lcom/motorola/server/security/securevault/SecureVault;Ljava/lang/String;Ljava/io/PrintWriter;)V

    return-void
.end method
