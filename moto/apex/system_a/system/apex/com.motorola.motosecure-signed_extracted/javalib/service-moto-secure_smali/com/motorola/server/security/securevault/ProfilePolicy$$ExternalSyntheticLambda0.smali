.class public final synthetic Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/ProfilePolicy;

.field public final synthetic f$1:Landroid/content/ComponentName;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/ProfilePolicy;Landroid/content/ComponentName;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/ProfilePolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;->f$1:Landroid/content/ComponentName;

    iput p3, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/ProfilePolicy;

    iget-object v1, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;->f$1:Landroid/content/ComponentName;

    iget p0, p0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->$r8$lambda$1SymXkZTaeTHCn96bRqgvoQpyRY(Lcom/motorola/server/security/securevault/ProfilePolicy;Landroid/content/ComponentName;I)V

    return-void
.end method
