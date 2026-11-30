.class public final synthetic Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/internal/enterprise/devicepolicyadapter/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic blacklist f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field public final synthetic blacklist f$1:Landroid/content/ComponentName;

.field public final synthetic blacklist f$2:Z

.field public final synthetic blacklist f$3:I


# direct methods
.method public synthetic constructor blacklist <init>(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/content/ComponentName;ZI)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    iput-object p2, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$1:Landroid/content/ComponentName;

    iput-boolean p3, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$2:Z

    iput p4, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$3:I

    return-void
.end method


# virtual methods
.method public final blacklist call()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$0:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    iget-object v1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$1:Landroid/content/ComponentName;

    iget-boolean v2, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$2:Z

    iget p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter$$ExternalSyntheticLambda69;->f$3:I

    invoke-static {v0, v1, v2, p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->$r8$lambda$EQWwB8iFMe98oT8xny5gknU_gMc(Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;Landroid/content/ComponentName;ZI)V

    return-void
.end method
