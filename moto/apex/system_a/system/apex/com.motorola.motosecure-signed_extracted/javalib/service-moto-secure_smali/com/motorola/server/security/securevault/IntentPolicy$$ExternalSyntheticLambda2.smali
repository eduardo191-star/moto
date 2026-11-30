.class public final synthetic Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/IntentPolicy;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call(Landroid/content/Context;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/security/securevault/IntentPolicy;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy;->$r8$lambda$4LF6eu0OatqzoOWqP9hwDIeTKRU(Lcom/motorola/server/security/securevault/IntentPolicy;Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
