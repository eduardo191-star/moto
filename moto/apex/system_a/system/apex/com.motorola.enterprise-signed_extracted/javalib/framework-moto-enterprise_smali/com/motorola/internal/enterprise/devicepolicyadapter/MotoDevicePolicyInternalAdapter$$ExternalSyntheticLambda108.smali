.class public final synthetic Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field public final synthetic blacklist f$1:I

.field public final synthetic blacklist f$2:Z


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;IZ)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    iput p2, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;->f$1:I

    iput-boolean p3, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;->f$2:Z

    return-void
.end method


# virtual methods
.method public final blacklist call()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    iget v1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;->f$1:I

    iget-boolean p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda108;->f$2:Z

    invoke-static {v0, v1, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->$r8$lambda$zPp5cw26fcH1FIioBlvclrLdlwA(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;IZ)V

    return-void
.end method
