.class public final synthetic Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/invoker/Callable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

.field public final synthetic blacklist f$1:Landroid/net/Uri;

.field public final synthetic blacklist f$2:I


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/net/Uri;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput-object p2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;->f$2:I

    return-void
.end method


# virtual methods
.method public final blacklist call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iget-object v1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;->f$1:Landroid/net/Uri;

    iget p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->$r8$lambda$VIDk4pOe3TxAFYbEILLXNoEOPuw(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/net/Uri;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
