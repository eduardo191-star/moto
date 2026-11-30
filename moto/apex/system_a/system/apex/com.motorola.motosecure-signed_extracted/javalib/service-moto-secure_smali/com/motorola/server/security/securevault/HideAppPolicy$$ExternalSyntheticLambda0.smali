.class public final synthetic Lcom/motorola/server/security/securevault/HideAppPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/HideAppPolicy;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/HideAppPolicy;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/HideAppPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/HideAppPolicy;

    iput-boolean p2, p0, Lcom/motorola/server/security/securevault/HideAppPolicy$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/HideAppPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/HideAppPolicy;

    iget-boolean p0, p0, Lcom/motorola/server/security/securevault/HideAppPolicy$$ExternalSyntheticLambda0;->f$1:Z

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/HideAppPolicy;->$r8$lambda$R7j5ZDt3LrX7nWNYTh7p8KHgwoM(Lcom/motorola/server/security/securevault/HideAppPolicy;Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
