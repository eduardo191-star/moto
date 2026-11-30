.class public final synthetic Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/security/invoker/Callable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/security/MotoSecurityManager;

.field public final synthetic blacklist f$1:I


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/security/MotoSecurityManager;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/internal/security/MotoSecurityManager;

    iput p2, p0, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final blacklist call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/internal/security/MotoSecurityManager;

    iget p0, p0, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, p0}, Lcom/motorola/internal/security/MotoSecurityManager;->$r8$lambda$uNZh0AjgE6jcfYW800lPDaZywXw(Lcom/motorola/internal/security/MotoSecurityManager;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
