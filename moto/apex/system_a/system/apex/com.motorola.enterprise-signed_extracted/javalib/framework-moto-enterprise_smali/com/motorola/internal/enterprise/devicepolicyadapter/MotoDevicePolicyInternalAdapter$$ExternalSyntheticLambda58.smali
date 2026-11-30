.class public final synthetic Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda58;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    return-void
.end method


# virtual methods
.method public final blacklist call()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda58;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/IMotoDevicePolicyAdapterService;->resetMinimumRequiredWifiSecurityLevelByMotoDpms()V

    return-void
.end method
