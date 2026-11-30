.class public final synthetic Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/security/invoker/Callable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/security/MotoSecurityManager;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/security/MotoSecurityManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/internal/security/MotoSecurityManager;

    return-void
.end method


# virtual methods
.method public final blacklist call()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/internal/security/MotoSecurityManager;

    invoke-static {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->$r8$lambda$lPT8Lbz_rznMOe4wWN28c8OWzHI(Lcom/motorola/internal/security/MotoSecurityManager;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
