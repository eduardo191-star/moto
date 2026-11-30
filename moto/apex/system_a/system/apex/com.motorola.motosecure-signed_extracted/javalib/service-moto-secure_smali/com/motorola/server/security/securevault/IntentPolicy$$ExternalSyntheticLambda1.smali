.class public final synthetic Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/IntentPolicy;ILandroid/content/Intent;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

    iput p2, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;->f$2:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;->f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

    iget v1, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;->f$1:I

    iget-object p0, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;->f$2:Landroid/content/Intent;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/IntentPolicy;->$r8$lambda$ZhIwBXOYmceoUoMrxQBsvW43_Z8(Lcom/motorola/server/security/securevault/IntentPolicy;ILandroid/content/Intent;)V

    return-void
.end method
