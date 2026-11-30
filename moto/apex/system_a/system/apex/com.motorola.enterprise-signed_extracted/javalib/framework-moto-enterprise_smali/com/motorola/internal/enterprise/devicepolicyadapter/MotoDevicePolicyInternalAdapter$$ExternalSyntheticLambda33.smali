.class public final synthetic Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field public final synthetic blacklist f$1:Landroid/app/admin/WifiSsidPolicy;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/app/admin/WifiSsidPolicy;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda33;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    iput-object p2, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda33;->f$1:Landroid/app/admin/WifiSsidPolicy;

    return-void
.end method


# virtual methods
.method public final blacklist call()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda33;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda33;->f$1:Landroid/app/admin/WifiSsidPolicy;

    invoke-static {v0, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->$r8$lambda$GkPcdf5r69gjtbuLBuAq_v8FZrU(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/app/admin/WifiSsidPolicy;)V

    return-void
.end method
