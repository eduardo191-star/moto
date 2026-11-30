.class public final synthetic Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContext;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;->$r8$lambda$w-M0WAdVzz6Itr10vyXyTvXSAro(Lcom/motorola/server/security/securevault/ResetCredentialsPolicy;Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
