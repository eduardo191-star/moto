.class public final synthetic Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda3;->f$0:I

    iput-object p2, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 2

    .line 0
    iget v0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda3;->f$0:I

    iget-object p0, p0, Lcom/motorola/server/security/securevault/SecureVault$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/SecureVault;->$r8$lambda$WLJSaCXGn9_g-NjUxi0l3kNjgGI(ILjava/lang/String;)V

    return-void
.end method
