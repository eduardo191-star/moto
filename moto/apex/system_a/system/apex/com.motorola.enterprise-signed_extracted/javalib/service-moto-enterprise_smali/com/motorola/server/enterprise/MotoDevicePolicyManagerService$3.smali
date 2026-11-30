.class Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;
.super Ljava/lang/Object;
.source "MotoDevicePolicyManagerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

.field final synthetic val$sendingUserId:I


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;I)V
    .registers 3

    .line 548
    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    iput p2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->val$sendingUserId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 551
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v0

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->mUserData:Landroid/util/SparseArray;

    if-eqz v0, :cond_17

    .line 552
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v0

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->mUserData:Landroid/util/SparseArray;

    iget v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->val$sendingUserId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 554
    :cond_17
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    move-result-object v0

    iget v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->val$sendingUserId:I

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->applyLockScreenRestrictions(I)V

    .line 555
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 556
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v1

    iget p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$3;->val$sendingUserId:I

    invoke-virtual {v1, v0, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;I)V

    return-void
.end method
