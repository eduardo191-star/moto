.class public final synthetic Lcom/motorola/server/security/securevault/UserFilteringPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/UserFilteringPolicy;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/UserFilteringPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

    iput p2, p0, Lcom/motorola/server/security/securevault/UserFilteringPolicy$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/UserFilteringPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/UserFilteringPolicy;

    iget p0, p0, Lcom/motorola/server/security/securevault/UserFilteringPolicy$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->$r8$lambda$jR7E2mX-Lw2CinGTcPdwj0zFoNY(Lcom/motorola/server/security/securevault/UserFilteringPolicy;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
