.class public final synthetic Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/invoker/Callable;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

.field public final synthetic blacklist f$1:Ljava/lang/String;

.field public final synthetic blacklist f$2:I


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iput-object p2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;->f$2:I

    return-void
.end method


# virtual methods
.method public final blacklist call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;->f$0:Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    iget-object v1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;->f$1:Ljava/lang/String;

    iget p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->$r8$lambda$vQnz-rp4-l8a3R84751HiLWHhSM(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
