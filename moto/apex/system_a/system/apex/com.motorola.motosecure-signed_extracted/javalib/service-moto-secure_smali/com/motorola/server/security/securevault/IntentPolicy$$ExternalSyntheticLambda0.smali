.class public final synthetic Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

.field public final synthetic f$1:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/IntentPolicy;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    invoke-static {v0, p0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy;->$r8$lambda$UvvV60MQWA4spjv0pw25-mKISDo(Lcom/motorola/server/security/securevault/IntentPolicy;Landroid/content/Intent;Landroid/content/Context;)V

    return-void
.end method
