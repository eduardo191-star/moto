.class public final synthetic Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/ContextPolicy;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/ContextPolicy;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/ContextPolicy;

    iput p2, p0, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/ContextPolicy;

    iget p0, p0, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/ContextPolicy;->$r8$lambda$Q6FnQpeIjvxIv1pUKEO44uYl3ak(Lcom/motorola/server/security/securevault/ContextPolicy;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
