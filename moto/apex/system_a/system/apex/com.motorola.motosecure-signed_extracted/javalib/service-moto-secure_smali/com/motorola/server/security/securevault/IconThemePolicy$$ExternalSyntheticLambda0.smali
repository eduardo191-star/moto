.class public final synthetic Lcom/motorola/server/security/securevault/IconThemePolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/IconThemePolicy;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/IconThemePolicy;Landroid/net/Uri;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/IconThemePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/IconThemePolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/IconThemePolicy$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/IconThemePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/IconThemePolicy;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/IconThemePolicy$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/IconThemePolicy;->$r8$lambda$pQApuNrRM_9GIn9KO6lu8aiwErQ(Lcom/motorola/server/security/securevault/IconThemePolicy;Landroid/net/Uri;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
