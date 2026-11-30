.class public final synthetic Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterprise/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    iput p2, p0, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager$$ExternalSyntheticLambda3;->f$1:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;

    iget v1, p0, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager$$ExternalSyntheticLambda3;->f$1:I

    invoke-static {v0, v1}, Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;->$r8$lambda$A5FmOCPmJY7Z0AfkuHt0o54B5DE(Lcom/motorola/android/enterprise/managers/CustomizationPoliciesEnterpriseManager;I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
