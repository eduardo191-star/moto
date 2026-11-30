.class public final synthetic Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/android/enterprise/managers/invoker/Callable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$0:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    iput p2, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$1:I

    iput-object p3, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$0:Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;

    iget v1, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$1:I

    iget-object v2, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;->$r8$lambda$oDJ9dbdc2NYlea3KVXjxXu6GxLE(Lcom/motorola/android/enterprise/managers/ConnectivityPoliciesEnterpriseManager;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
