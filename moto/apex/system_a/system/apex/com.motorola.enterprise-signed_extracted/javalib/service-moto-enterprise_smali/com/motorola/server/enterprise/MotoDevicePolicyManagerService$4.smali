.class Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;
.super Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;
.source "MotoDevicePolicyManagerService.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V
    .registers 2

    .line 588
    iput-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-direct {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;-><init>()V

    return-void
.end method

.method private setEnterpriseDoublePressPowerBehavior(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 1838
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1839
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_key_remapping"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1841
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1843
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseDoublePressPowerBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1846
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setEnterpriseDoublePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 1903
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1904
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_key_remapping"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1906
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1908
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseDoublePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1911
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setEnterpriseLongPressPowerBehavior(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 1851
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1852
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_key_remapping"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1854
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1856
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseLongPressPowerBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1859
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setEnterpriseLongPressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 1890
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1891
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_key_remapping"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1893
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1895
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseLongPressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1898
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setEnterpriseSideKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 1864
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1865
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_key_remapping"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1867
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1869
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseSideKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1872
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setEnterpriseSinglePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 1877
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1878
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_key_remapping"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1880
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1882
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setEnterpriseSinglePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1885
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public addFoldersToAppTray([Landroid/os/Bundle;)V
    .registers 4

    .line 3475
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 3476
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Called addFoldersToAppTray."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3479
    :cond_b
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;-><init>()V

    .line 3480
    invoke-virtual {v0, p1}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue([Landroid/os/Parcelable;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    .line 3482
    const-string p1, "add_folders_to_app_tray"

    invoke-static {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->createPolicyParam(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    move-result-object p1

    .line 3485
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->exportPolicyArgs()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->putPolicyArgs(Landroid/os/Bundle;)V

    .line 3487
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->exportPolicyParam()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public applySimPinLockPolicy(I)Z
    .registers 7

    .line 1430
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1f

    .line 1431
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applySimPinLockPolicy("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1434
    :cond_1f
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1436
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1437
    iget-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSimData:Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v1, :cond_70

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_70

    .line 1441
    :cond_36
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;

    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSimUnlockAttemptsSinceCardPowerUp(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Ljava/util/Map;

    move-result-object v4

    invoke-direct {v1, v3, v0, v4}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Map;)V

    .line 1443
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->supplyIccLockPins()V

    .line 1445
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getIccId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_70

    .line 1446
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5d

    goto :goto_70

    .line 1449
    :cond_5d
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSimUnlockAttemptsSinceCardPowerUp(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Ljava/util/Map;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_70
    :goto_70
    return v2
.end method

.method public canStopService(Landroid/content/pm/ApplicationInfo;I)Z
    .registers 8

    .line 3167
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    const/4 v1, 0x1

    if-ne v0, p2, :cond_6

    return v1

    .line 3170
    :cond_6
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p2

    .line 3171
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget v2, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 3172
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 3173
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Querying packages "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " for uid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$smslogd(Ljava/lang/String;)V

    if-eqz v0, :cond_4f

    .line 3175
    array-length p1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_41
    if-ge v3, p1, :cond_4f

    aget-object v4, v0, v3

    .line 3176
    invoke-virtual {p0, v4, p2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->isProtectedPackage(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_4c

    return v2

    :cond_4c
    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    :cond_4f
    return v1
.end method

.method public clearLicensedPackageName()V
    .registers 3

    .line 745
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 746
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingIsSystem(I)Z

    .line 748
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 749
    const-string v1, ""

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLicensedPackageName:Ljava/lang/String;

    .line 750
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public createMotoAdminSupportIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 4

    .line 858
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 862
    :cond_a
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 863
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 864
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCurrentUser(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)I

    move-result v0

    invoke-static {p0, v0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mstartUserRestrictionMotoSupportIntent(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;ILjava/lang/String;)V

    :cond_1c
    return-object v1
.end method

.method public deleteLauncherItems([Landroid/os/Bundle;)V
    .registers 4

    .line 1650
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1651
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "delete_launcher_items"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1652
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteLauncherItems MotoDPMS"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1654
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 1655
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1657
    :try_start_25
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDeleteLauncherItemsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->deleteLauncherItems([Landroid/os/Bundle;)Z
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_32

    .line 1659
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_32
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1660
    throw p0
.end method

.method public deleteLauncherItemsByCustomization([Landroid/os/Bundle;)V
    .registers 4

    .line 1671
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteLauncherItemsByCustomization MotoDPMS"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_13

    .line 1673
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_12

    .line 1674
    const-string p0, "launcherItemsToDelete: Invalid shortcuts value"

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    return-void

    .line 1679
    :cond_13
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 1680
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1682
    :try_start_24
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDeleteLauncherItemsUseCase(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;->deleteLauncherItems([Landroid/os/Bundle;)V
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_31

    .line 1684
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_31
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1685
    throw p0
.end method

.method public disableMacAddressRandomization([Landroid/os/Bundle;)V
    .registers 4

    .line 2966
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2967
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "disable_mac_address_randomization"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2968
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMacAddressRandomizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->disableMacAddressRandomization([Landroid/os/Bundle;)V

    .line 2969
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public disableSimCards(Z)V
    .registers 5

    .line 2995
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SimSlotControl: disableSimCards: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2997
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2998
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "disable_sim_cards"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3000
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisableSimCardsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    move-result-object v1

    .line 3001
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->getSimSlotControl()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisableSimCardsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    move-result-object v2

    .line 3002
    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->getSimStateChangedListener()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    move-result-object v2

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 3004
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/usecases/SetDisableSimCards;->execute(Z)V

    return-void
.end method

.method public disallowClearCacheForPackages(Landroid/os/Bundle;)V
    .registers 4

    .line 3199
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3200
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "clear_cache_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3201
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAppsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->disallowCacheControl(Landroid/os/Bundle;)V

    return-void
.end method

.method public disallowClearDataForPackages(Landroid/os/Bundle;)V
    .registers 4

    .line 3186
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3187
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "clear_data_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3188
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAppsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->disallowDataControl(Landroid/os/Bundle;)V

    return-void
.end method

.method public disallowDeviceSettingsChange(Z)V
    .registers 4

    .line 2267
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2268
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "settings_access_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2269
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2271
    :try_start_19
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSettingsAccessControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->disallowDeviceSettingsChange(Z)V
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_26

    .line 2273
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_26
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2274
    throw p0
.end method

.method public disallowLockScreenCustomization(Z)V
    .registers 4

    .line 2607
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2608
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "lock_screen_customization"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2609
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2610
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->disallowLockScreenCustomization(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 2611
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public disallowQuickSettingsOnLockScreen(Z)V
    .registers 4

    .line 2632
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2633
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "lock_screen_customization"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2634
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2635
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->disallowQuickSettingsOnLockScreen(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 2636
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public disallowRecentApps(Z)V
    .registers 3

    .line 3533
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;-><init>()V

    .line 3534
    invoke-virtual {v0, p1}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Z)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    .line 3536
    const-string p1, "disallow_recent_apps"

    invoke-static {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->createPolicyParam(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    move-result-object p1

    .line 3539
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->exportPolicyArgs()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->putPolicyArgs(Landroid/os/Bundle;)V

    .line 3541
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->exportPolicyParam()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public doEnterpriseDoublePressAction()V
    .registers 5

    .line 1916
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1918
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1920
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object p0

    iget v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrBehavior:I

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrPackageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrAction:Ljava/lang/String;

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressPwrContext:I

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->doAction(ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public doEnterpriseDoublePressRedKeyAction()V
    .registers 5

    .line 1977
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkMotoCommonApp(I)V

    .line 1978
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1979
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object p0

    iget v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyBehavior:I

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyPackageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyAction:Ljava/lang/String;

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDoublePressRedKeyContext:I

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->doAction(ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public doEnterpriseLongPressAction()V
    .registers 5

    .line 1929
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1931
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1933
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object p0

    iget v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrPackageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrAction:Ljava/lang/String;

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrContext:I

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->doAction(ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public doEnterpriseLongPressRedKeyAction()V
    .registers 5

    .line 1966
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkMotoCommonApp(I)V

    .line 1967
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1968
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object p0

    iget v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyBehavior:I

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyPackageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyAction:Ljava/lang/String;

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressRedKeyContext:I

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->doAction(ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public doEnterpriseSideKeyAction()V
    .registers 5

    .line 1942
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1944
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1946
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object p0

    iget v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyBehavior:I

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyPackageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyAction:Ljava/lang/String;

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSideKeyContext:I

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->doAction(ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public doEnterpriseSinglePressRedKeyAction()V
    .registers 5

    .line 1955
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkMotoCommonApp(I)V

    .line 1956
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1957
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object p0

    iget v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyBehavior:I

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyPackageName:Ljava/lang/String;

    iget-object v3, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyAction:Ljava/lang/String;

    iget v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mSinglePressRedKeyContext:I

    invoke-virtual {p0, v1, v2, v3, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->doAction(ILjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 3592
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPolicyStatus(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enforceLicense(Ljava/util/List;)V
    .registers 4

    .line 712
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 713
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingIsSystem(I)Z

    .line 715
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPolicyResetter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/resetter/PolicyResetter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/resetter/PolicyResetter;->resetNonLicensedFeatures(Ljava/util/List;)V

    return-void
.end method

.method public enroll(Ljava/lang/String;)V
    .registers 2

    .line 692
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "API deprecated in Android 13"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getAutoRotationPolicyType()I
    .registers 2

    .line 3328
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3329
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAutoRotationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->getAutoRotationPolicyType()I

    move-result p0

    return p0
.end method

.method public getBlockedBtProfiles()[I
    .registers 2

    .line 1715
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 1716
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBluetoothProfilePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->getBlockedBtProfiles()[I

    move-result-object p0

    return-object p0
.end method

.method public getBrightnessLevel()I
    .registers 2

    .line 2528
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2529
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBrightnessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessLevel()I

    move-result p0

    return p0
.end method

.method public getBrightnessPriority()I
    .registers 2

    .line 2518
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2519
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBrightnessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessPriority()I

    move-result p0

    return p0
.end method

.method public getChargingControl(I)I
    .registers 2

    .line 2757
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmChargingControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->getChargingControl(I)I

    move-result p0

    return p0
.end method

.method public getCustomShutdownLogoFilePath()Ljava/lang/String;
    .registers 4

    .line 1800
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1801
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1802
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCustomizationFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    move-result-object v1

    .line 1803
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->getCustomizationData()Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;

    move-result-object v1

    .line 1805
    new-instance v2, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;-><init>(Landroid/content/Context;)V

    .line 1806
    invoke-virtual {v2, v0, v1}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->getCustomShutdownLogoFilePath(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getFDRPreventionState()Z
    .registers 1

    .line 755
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmFDRPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/FDRPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/FDRPolicy;->getMotoFDRPreventionState()Z

    move-result p0

    return p0
.end method

.method public getFOTAPreventionState()Z
    .registers 4

    .line 831
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 834
    :try_start_5
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFotaProtection()Z

    move-result p0
    :try_end_f
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_18

    .line 836
    :catch_10
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "FDR control service is NULL"

    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 839
    :goto_18
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isFotaPreventionEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public getGlobalProxyType()I
    .registers 3

    .line 1032
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 1033
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getGlobalProxyType"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1037
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProxyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->getGlobalProxyType(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result p0

    return p0
.end method

.method public getInterceptionIntentIfHasRestriction(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 9

    .line 3503
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3505
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSettingsAccessControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->hasRestrictionForIntent(Landroid/content/Intent;)Z

    move-result v0

    const-string v1, "android.intent.extra.USER"

    const-string v2, "android.settings.SHOW_ADMIN_SUPPORT_DETAILS"

    if-eqz v0, :cond_28

    .line 3506
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3507
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCurrentUser(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)I

    move-result p0

    invoke-virtual {p1, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p1

    .line 3511
    :cond_28
    invoke-static {}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getIntentBlockablePolicyArray()[Ljava/lang/String;

    move-result-object v0

    .line 3513
    array-length v3, v0

    const/4 v4, 0x0

    :goto_2e
    if-ge v4, v3, :cond_54

    aget-object v5, v0, v4

    .line 3514
    iget-object v6, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v6}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPolicyFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getIntentBlockablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/IntentBlockable;

    move-result-object v5

    .line 3515
    invoke-interface {v5, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/IntentBlockable;->hasRestrictionForIntent(Landroid/content/Intent;)Z

    move-result v5

    if-eqz v5, :cond_51

    .line 3516
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3517
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCurrentUser(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)I

    move-result p0

    invoke-virtual {p1, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object p1

    :cond_51
    add-int/lit8 v4, v4, 0x1

    goto :goto_2e

    :cond_54
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLockScreenFeatureCustomizationStatus(I)I
    .registers 3

    .line 2675
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getLockScreenFeatureCustomizationStatus(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result p0

    return p0
.end method

.method public getLongPressPowerKeyCustomAction()Ljava/lang/String;
    .registers 2

    .line 1992
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 1993
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 1994
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrCustomAction:Ljava/lang/String;

    return-object p0
.end method

.method public getMajor()J
    .registers 3

    .line 606
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 607
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getMajor version"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    if-nez v0, :cond_16

    const-wide/16 v0, 0x0

    return-wide v0

    .line 614
    :cond_16
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getMajorVersion()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMinor()J
    .registers 3

    .line 619
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 620
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getMinor version"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    if-nez v0, :cond_16

    const-wide/16 v0, 0x0

    return-wide v0

    .line 627
    :cond_16
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getMinorVersion()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNFCState()I
    .registers 3

    .line 778
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 779
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getNFCState"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 783
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNfcPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->getNFCState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result p0

    return p0
.end method

.method public getNonBatteryOptimizedAppList()Ljava/util/List;
    .registers 2

    .line 1013
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1015
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBatteryOptimizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->getNonBatteryOptimizedAppList(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getPersonalProfileTabName()Ljava/lang/String;
    .registers 2

    .line 3242
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3243
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProfileTabNamesPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->getPersonalProfileTabName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getPoliciesAnalyticsValue()Landroid/os/Bundle;
    .registers 3

    .line 3567
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 3568
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAnalyticsDataBuilder(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->getPoliciesAnalyticsValue()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public getProvisioningType()I
    .registers 1

    .line 659
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    return p0
.end method

.method public getQuickSettingsTilesListToBeHidden()Ljava/util/List;
    .registers 3

    .line 2222
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2223
    new-instance v0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 2224
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->getQuickSettingsTilesListToBeHidden()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getQuickSettingsTilesListToBeShown()Ljava/util/List;
    .registers 3

    .line 2233
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2234
    new-instance v0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 2235
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->getQuickSettingsTilesListToBeShown()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReadyForScreenTimeout()I
    .registers 2

    .line 1095
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1097
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mReadyForScreenTimeout:I

    return p0
.end method

.method public getRestriction(I)Z
    .registers 4

    .line 1140
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1142
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    if-eqz p1, :cond_34

    const/4 v1, 0x1

    if-eq p1, v1, :cond_34

    const/4 v1, 0x2

    if-eq p1, v1, :cond_34

    const/4 v1, 0x3

    if-eq p1, v1, :cond_34

    const/4 v1, 0x4

    if-eq p1, v1, :cond_34

    const/4 v1, 0x6

    if-ne p1, v1, :cond_1d

    goto :goto_34

    .line 1153
    :cond_1d
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getRestriction: Invalid restriction passed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1151
    :cond_34
    :goto_34
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmReadyForPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->getRestriction(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public getRevision()J
    .registers 3

    .line 632
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 633
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getRevision version"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    if-nez v0, :cond_16

    const-wide/16 v0, 0x0

    return-wide v0

    .line 640
    :cond_16
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPatchVersion()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSerialNumber()Ljava/lang/String;
    .registers 3

    .line 2859
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getSerialNumber()"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2860
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object p0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 2861
    invoke-static {}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->getInstance()Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->getSerialNumber()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSettingsString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 3048
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3049
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/motosettings/MotoSettings;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/motosettings/MotoSettings;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getThinkshieldMobileVersion()Ljava/lang/String;
    .registers 7

    .line 645
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 646
    const-string p0, ""

    return-object p0

    .line 649
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v2

    .line 650
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getMajorVersion()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 649
    const-string v3, "%02d"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v4

    .line 652
    invoke-virtual {v4}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getMinorVersion()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 651
    invoke-static {v1, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    .line 654
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPatchVersion()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 653
    const-string v2, "%03d"

    invoke-static {v1, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getVersion()J
    .registers 7

    .line 591
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 592
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVersion"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    if-nez v0, :cond_16

    const-wide/16 v0, 0x0

    return-wide v0

    .line 599
    :cond_16
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getMajorVersion()J

    move-result-wide v0

    const-wide/32 v2, 0x186a0

    mul-long/2addr v0, v2

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v2

    .line 600
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getMinorVersion()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    .line 601
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPatchVersion()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getWorkProfileTabName()Ljava/lang/String;
    .registers 2

    .line 3248
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3249
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProfileTabNamesPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasUserRestriction(Ljava/lang/String;)Z
    .registers 2

    .line 871
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 873
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoRestrictionsHandler(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->getRestrictionValue(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public injectKeyEvent(II)Z
    .registers 4

    .line 1295
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->injectKeyEvent(IILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public injectKeyInput(Landroid/view/KeyEvent;)Z
    .registers 3

    .line 1300
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->injectKeyInput(Landroid/view/KeyEvent;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public injectKeyMotion(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 1305
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->injectKeyMotion(Landroid/view/MotionEvent;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public isAirplaneModeDisallowed()Z
    .registers 1

    .line 2323
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAirplaneModePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->getMotoAirplaneModeState()Z

    move-result p0

    return p0
.end method

.method public isAllFilesAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 5

    .line 2952
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2953
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAllFilesAccessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 2954
    sget-object p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "All Files Access status for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isApnPolicyEnforced()Z
    .registers 2

    .line 1794
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1795
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isApnPolicyEnforced()Z

    move-result p0

    return p0
.end method

.method public isAutoBootOnChargeEnforced()Z
    .registers 2

    .line 3035
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3037
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPowerControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->isAutoBootOnChargeEnforced()Z

    move-result p0

    return p0
.end method

.method public isAutoPowerOffEnabled()Z
    .registers 2

    .line 3287
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3288
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPowerControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->isAutoPowerOffEnabled()Z

    move-result p0

    return p0
.end method

.method public isAutoRotationPolicyEnforced()Z
    .registers 2

    .line 3313
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3314
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAutoRotationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->isAutoRotationPolicyEnforced()Z

    move-result p0

    return p0
.end method

.method public isBatterySaverDisallowed()Z
    .registers 2

    .line 2096
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 2098
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2100
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBatterySaverPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->isBatterySaverDisallowed(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public isBrightnessUserRestricted()Z
    .registers 2

    .line 2508
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2509
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBrightnessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->isBrightnessUserRestricted()Z

    move-result p0

    return p0
.end method

.method public isDeviceAdminPolicyEnabled()Z
    .registers 4

    .line 2124
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2125
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDeviceAdminPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->isEnabled()Z

    move-result p0

    .line 2126
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Grant Device Admin policy state is  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isDeviceAdminPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 5

    .line 2142
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2143
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDeviceAdminPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->isEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 2144
    sget-object p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is admin: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isDeviceSettingsChangeDisabled()Z
    .registers 2

    .line 2283
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2284
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSettingsAccessControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/SettingsAccessControlPolicy;->isDeviceSettingsChangeDisabled()Z

    move-result p0

    return p0
.end method

.method public isDisableWifiQRCodeSharingEnforced()Z
    .registers 1

    .line 3127
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisableWifiQRCodeSharingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->isDisableWifiQRCodeSharingEnforced()Z

    move-result p0

    return p0
.end method

.method public isDisallowedQuickSettingsOnLockScreen()Z
    .registers 2

    .line 2646
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->isDisallowedQuickSettingsOnLockScreen(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public isDisplayAlwaysOnWhileChargingPolicyEnabled()Z
    .registers 2

    .line 3377
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3378
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisplayAlwaysOnWhileChargingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->isStayAwakePolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isDisplayOverTheOtherAppsPolicyEnabled()Z
    .registers 4

    .line 2899
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2900
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisplayOverTheOtherAppsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabled()Z

    move-result p0

    .line 2901
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Grant Display Over The Other Apps policy state is  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isDisplayOverTheOtherAppsPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 5

    .line 2907
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2908
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisplayOverTheOtherAppsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 2909
    sget-object p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " can display over the other apps: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isDndControlUserRestricted()Z
    .registers 1

    .line 2578
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSoundAndVibrationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->isDndControlUserRestricted()Z

    move-result p0

    return p0
.end method

.method public isEmergencyDialerDisabled()Z
    .registers 2

    .line 968
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 969
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmEmergencyDialerPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->isEmergencyDialerDisabled()Z

    move-result p0

    return p0
.end method

.method public isEsimOneProfileEnforced()Z
    .registers 2

    .line 3364
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3365
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmEsimOneProfilePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->isEsimOneProfileEnforced()Z

    move-result p0

    return p0
.end method

.method public isEsimOnlyEnforced()Z
    .registers 2

    .line 3261
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3262
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmEsimOnlyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->isEsimOnlyEnforced()Z

    move-result p0

    return p0
.end method

.method public isEsimOnlyRestrictionEnabledForSlot(I)Z
    .registers 3

    .line 3267
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3268
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmEsimOnlyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->isEsimOnlyRestrictionEnabledForSlot(I)Z

    move-result p0

    return p0
.end method

.method public isFdrOnCopePolicyEnabled()Z
    .registers 2

    .line 772
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 773
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmFdrOnCopePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->isFdrOnCopePolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isFotaAutoUpdateOverAnyDataNetworkEnabled()Z
    .registers 3

    .line 1236
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 1237
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isFotaAutoUpdateOverAnyDataNetworkEnabled... "

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1240
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1242
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 1243
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFotaAutoUpdateOverAnyDataNetworkEnabled:Z

    return p0
.end method

.method public isHotspotSecurityPolicyEnabled()Z
    .registers 2

    .line 2458
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2459
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmHotspotSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->isPolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z
    .registers 3

    .line 2979
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2980
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMacAddressRandomizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MacAddressRandomizationPolicy;->isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isMobileDataAlwaysOffEnabled()Z
    .registers 2

    .line 2060
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2061
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isMobileDataAlwaysOffEnabled()Z

    move-result p0

    return p0
.end method

.method public isMobileDataAlwaysOnEnabled()Z
    .registers 2

    .line 2050
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2051
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isMobileDataAlwaysOnEnabled()Z

    move-result p0

    return p0
.end method

.method public isMobileDataRestrictionEnabled()Z
    .registers 2

    .line 2030
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2031
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isMobileDataRestrictionEnabled()Z

    move-result p0

    return p0
.end method

.method public isMobileDataSecurityPolicyEnabled()Z
    .registers 2

    .line 2410
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2411
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMobileDataSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->isPolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isModifySystemSettingsPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 5

    .line 2922
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2923
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmModifySystemSettingsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 2924
    sget-object p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Modify System Settings status for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isOtaUpdateDisabled()Z
    .registers 3

    .line 1205
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 1206
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isOtaUpdateDisabled... "

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1209
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 1211
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 1212
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mOtaUpdateDisabled:Z

    return p0
.end method

.method public isPermissionStateLockedForPackage(IILjava/lang/String;I)Z
    .registers 6

    .line 3334
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    const/4 v0, 0x0

    if-nez p2, :cond_d

    return v0

    :cond_d
    const/16 p2, 0x17

    if-eq p1, p2, :cond_36

    const/16 p2, 0x18

    if-eq p1, p2, :cond_31

    const/16 p2, 0x2b

    if-eq p1, p2, :cond_2c

    const/16 p2, 0x5c

    if-eq p1, p2, :cond_27

    const/16 p2, 0x5f

    if-eq p1, p2, :cond_22

    return v0

    .line 3347
    :cond_22
    invoke-virtual {p0, p3, p4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->isUsageAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    return p0

    .line 3349
    :cond_27
    invoke-virtual {p0, p3, p4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->isAllFilesAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    return p0

    .line 3345
    :cond_2c
    invoke-virtual {p0, p3, p4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->isUsageAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    return p0

    .line 3341
    :cond_31
    invoke-virtual {p0, p3, p4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->isDisplayOverTheOtherAppsPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    return p0

    .line 3343
    :cond_36
    invoke-virtual {p0, p3, p4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->isModifySystemSettingsPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public isPersonalProfileTabNameEnforced()Z
    .registers 2

    .line 3230
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3231
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProfileTabNamesPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->isPersonalProfileTabNameEnforced()Z

    move-result p0

    return p0
.end method

.method public isPhishingDetectionEnforced()Z
    .registers 3

    .line 2881
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 2882
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isPhishingDetectionEnforced()"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2885
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2886
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPhishingDetectionPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->isPhishingDetectionEnforced(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public isPinScramblePolicyEnabled()Z
    .registers 2

    .line 2345
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2346
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPinScramblePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->isPinScramblePolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isPlayAllSoundsOnSpeakerEnforced()Z
    .registers 2

    .line 3423
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3424
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPlayAllSoundsOnSpeaker(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->isPlayAllSoundsOnSpeakerEnforced()Z

    move-result p0

    return p0
.end method

.method public isPowerOffDisabled()Z
    .registers 2

    .line 955
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 956
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPowerOffPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->getMotoPowerOffState()Z

    move-result p0

    return p0
.end method

.method public isProtectedLockScreenPolicyEnabled()Z
    .registers 2

    .line 2368
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2369
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProtectedLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->isProtectedLockScreenPolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isProtectedPackage(Ljava/lang/String;I)Z
    .registers 9

    .line 2300
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2302
    :try_start_4
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProxyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->isProtectedPackage(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_2d

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    .line 2304
    invoke-virtual {v2}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v5, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v5

    invoke-virtual {v5}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v5

    .line 2303
    invoke-static {p2, p1, v2, v5}, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->isPackageProtected(ILjava/lang/String;Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p2

    if-eqz p2, :cond_29

    goto :goto_2d

    :cond_29
    move p2, v4

    goto :goto_2e

    :catchall_2b
    move-exception p0

    goto :goto_47

    :cond_2d
    :goto_2d
    move p2, v3

    .line 2306
    :goto_2e
    new-instance v2, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/IsProtectedPackageInteractor;

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCustomizationFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/IsProtectedPackageInteractor;-><init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V

    .line 2307
    invoke-virtual {v2, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/IsProtectedPackageInteractor;->isProtectedPackage(Ljava/lang/String;)Z

    move-result p0
    :try_end_3d
    .catchall {:try_start_4 .. :try_end_3d} :catchall_2b

    .line 2309
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-nez p2, :cond_46

    if-eqz p0, :cond_45

    goto :goto_46

    :cond_45
    move v3, v4

    :cond_46
    :goto_46
    return v3

    :goto_47
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2310
    throw p0
.end method

.method public isQuickSettingsAllowUserEditEnabled()Z
    .registers 3

    .line 2255
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2256
    new-instance v0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 2257
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsAllowUserEditEnabled()Z

    move-result p0

    return p0
.end method

.method public isQuickSettingsTilesPolicyEnabled()Z
    .registers 3

    .line 2244
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2245
    new-instance v0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 2246
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsTilesPolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isReadyForSupported()Z
    .registers 2

    .line 2768
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mhasMotoDevicePolicyAdapterService(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 2769
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isSupported()Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public isRedKeyDisabled()Z
    .registers 2

    .line 2386
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isRedKeyDisabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public isSafeModeDisabled()Z
    .registers 2

    .line 981
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 982
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSafeModePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/SafeModePolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/system/SafeModePolicy;->getMotoSafeModePreventionState()Z

    move-result p0

    return p0
.end method

.method public isSecureHardware()Z
    .registers 3

    .line 2847
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isSecureHardware()"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2848
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object p0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 2849
    invoke-static {}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->getInstance()Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->isSecureHardware()Z

    move-result p0

    return p0
.end method

.method public isSimCardsRestrictionEnabled()Z
    .registers 4

    .line 3014
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3016
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisableSimCardsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;->isSimCardsRestrictionEnabled()Z

    move-result p0

    .line 3018
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2d

    .line 3019
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SimSlotControl: isSimCardsRestrictionEnabled"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2d
    return p0
.end method

.method public isSimDisableForSlot(I)Z
    .registers 3

    .line 3436
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3437
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockSimByCarrierPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->isSimDisableForSlot(I)Z

    move-result p0

    return p0
.end method

.method public isSoundControlUserRestricted()Z
    .registers 2

    .line 2556
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2557
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSoundAndVibrationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->isSoundControlUserRestricted()Z

    move-result p0

    return p0
.end method

.method public isSubscriptionLockedByEnterprise(I)Z
    .registers 3

    .line 3442
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3443
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockSimByCarrierPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->isSubscriptionLockedByEnterprise(I)Z

    move-result p0

    return p0
.end method

.method public isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z
    .registers 3

    .line 3597
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCallAndMessageControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z

    move-result-object p0

    return-object p0
.end method

.method public isUnderSingleSimSlotPolicy()Z
    .registers 4

    .line 1484
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 1485
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSingleSimSlotPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->isUnderSingleSimSlotPolicy()Z

    move-result p0

    .line 1487
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2d

    .line 1488
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SimSlotPolicy: isUnderSingleSimSlotPolicy: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2d
    return p0
.end method

.method public isUnderSingleSimSlotPolicyForSlot(I)Z
    .registers 5

    .line 1500
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 1502
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_23

    .line 1503
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SimSlotPolicy: isUnderSingleSimSlotPolicyForSlot Slot: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1507
    :cond_23
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSingleSimSlotPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->isUnderSingleSimSlotPolicyForSlot(I)Z

    move-result p0

    return p0
.end method

.method public isUnsecureNetworksAllowed()Z
    .registers 3

    .line 936
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 937
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getDisallowUnsecureNetworks... "

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mcheckCallingGet(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)V

    .line 942
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 943
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    return p0
.end method

.method public isUsageAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 5

    .line 2937
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2938
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmUsageAccessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->isEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0

    .line 2939
    sget-object p2, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Usage Access status for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public isUserDisallowedToChangeLockScreen()Z
    .registers 2

    .line 2621
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->isUserDisallowedToChangeLockScreen(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public isUserDisallowedToClearCache(Ljava/lang/String;I)Z
    .registers 4

    .line 3206
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3207
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAppsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->isUserDisallowedToClearCache(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public isUserDisallowedToClearData(Ljava/lang/String;I)Z
    .registers 4

    .line 3193
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3194
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAppsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AppsControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->isUserDisallowedToClearData(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public isVibrationControlUserRestricted()Z
    .registers 2

    .line 2567
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2568
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSoundAndVibrationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->isVibrationControlUserRestricted()Z

    move-result p0

    return p0
.end method

.method public isWifiAlwaysOffEnabled()Z
    .registers 2

    .line 2080
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2081
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isWifiAlwaysOffEnabled()Z

    move-result p0

    return p0
.end method

.method public isWifiAlwaysOnEnabled()Z
    .registers 2

    .line 2070
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2071
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isWifiAlwaysOnEnabled()Z

    move-result p0

    return p0
.end method

.method public isWifiBlocklistPolicyEnabled()Z
    .registers 2

    .line 2484
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2485
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWifiBlockListPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->isPolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isWifiRestrictionEnabled()Z
    .registers 2

    .line 2040
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2041
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->isWifiRestrictionEnabled()Z

    move-result p0

    return p0
.end method

.method public isWifiSecurityPolicyEnabled()Z
    .registers 2

    .line 2434
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 2435
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWifiSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->isPolicyEnabled()Z

    move-result p0

    return p0
.end method

.method public isWorkProfileTabNameEnforced()Z
    .registers 2

    .line 3236
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3237
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProfileTabNamesPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->isWorkProfileTabNameEnforced()Z

    move-result p0

    return p0
.end method

.method public manageApps([Landroid/os/Bundle;I)V
    .registers 3

    .line 3101
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "API deprecated."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V
    .registers 15

    .line 665
    new-instance v0, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/tests/automation/AutomationShellCommand;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;Landroid/content/Context;)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    return-void
.end method

.method public putSettingsString(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 3061
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3062
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/motosettings/MotoSettings;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/motosettings/MotoSettings;->putString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public remoteControlServiceBindCheck(Ljava/lang/String;)Z
    .registers 3

    .line 1320
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->remoteControlServiceBindCheck(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    return p0
.end method

.method public removePreloadedPackage(Ljava/lang/String;)Z
    .registers 4

    .line 3071
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 3073
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/RemovePreloadedInteractor;

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCustomizationFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/RemovePreloadedInteractor;-><init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V

    .line 3075
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/RemovePreloadedInteractor;->removePreloadedPackage(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public removeShortcuts([Landroid/os/Bundle;)V
    .registers 4

    if-nez p1, :cond_e

    .line 1629
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_d

    .line 1630
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "removeShortcuts: Invalid shortcuts value"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void

    .line 1634
    :cond_e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1636
    :try_start_12
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDeleteLauncherItemsUseCase(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;->deleteLauncherItems([Landroid/os/Bundle;)V
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_1f

    .line 1638
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1f
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1639
    throw p0
.end method

.method public setAllFilesAccess([Landroid/os/Bundle;)V
    .registers 4

    .line 2945
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2946
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "all_files_access_permission"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2947
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAllFilesAccessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AllFilesAccessPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->set([Landroid/os/Bundle;)V

    return-void
.end method

.method public setApnPolicyEnforced(Z)V
    .registers 6

    .line 1741
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1742
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "apn_settings"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1743
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1745
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnEnforced:Z

    if-ne v1, p1, :cond_36

    .line 1746
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "APN new state is equal to old state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1750
    :cond_36
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mApnEnforced:Z

    .line 1751
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The APN policy is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_49

    const-string p1, "enforced"

    goto :goto_4b

    :cond_49
    const-string p1, "not enforced"

    :goto_4b
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1752
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setApnRestrictions([Landroid/os/Bundle;)V
    .registers 5

    .line 1721
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1722
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "apn_settings"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1723
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1724
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1725
    invoke-virtual {v1, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->setApnRestriction([Landroid/os/Bundle;)V

    .line 1726
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setAppAutoLaunchPolicy(Landroid/os/Bundle;)V
    .registers 4

    .line 3211
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3212
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "app_auto_launch"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3213
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAppAutoLaunchPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/AppAutoLaunchPolicy;->setAppAutoLaunchPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setAutoBootOnCharge(Z)V
    .registers 4

    .line 3028
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3029
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "auto_boot_on_charge"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3030
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPowerControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->setAutoBootOnCharge(Z)V

    return-void
.end method

.method public setAutoPowerOff(Z)V
    .registers 4

    .line 3280
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3281
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "auto_power_off"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3282
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPowerControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->setAutoPowerOff(Z)V

    return-void
.end method

.method public setAutoRotationPolicy(I)V
    .registers 4

    .line 3302
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3303
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "auto_rotation_mode"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3304
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAutoRotationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;->setPolicy(I)V

    return-void
.end method

.method public setBlockedBtProfiles([I)V
    .registers 5

    .line 1698
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1699
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "bt_profile"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1701
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1702
    iget-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    .line 1703
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBluetoothProfilePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->enqueueSetBlockedBtProfiles([I)V

    .line 1704
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBluetoothProfilePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    move-result-object p0

    invoke-virtual {p0, v1, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->setBluetoothSharingState(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setBookmarks(Landroid/os/Bundle;)V
    .registers 4

    .line 3448
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 3449
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Called setBookmarks."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3452
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 3453
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAddBrowserBookmarksUseCase(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddBrowserBookmarksUseCase;->execute(Landroid/os/Bundle;)V

    return-void
.end method

.method public setBrightnessState(Landroid/os/Bundle;)V
    .registers 5

    .line 2494
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2495
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "brightness_customization"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2496
    new-instance v0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v2

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBrightnessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;

    move-result-object p0

    .line 2499
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/BrightnessPolicy;->getBrightnessObserver()Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;)V

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setChargingControl(II)V
    .registers 5

    .line 2743
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2744
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "charging_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2745
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmChargingControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ChargingControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/ChargingControlPolicy;->setChargingControl(II)V

    return-void
.end method

.method public setContacts([Landroid/os/Bundle;)V
    .registers 4

    .line 3383
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 3384
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Called setContacts."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3387
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3388
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "set_contacts"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3389
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSetContactsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->setPolicy([Landroid/os/Bundle;)V

    return-void
.end method

.method public setContactsByCustomization([Landroid/os/Bundle;)V
    .registers 4

    .line 3394
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 3395
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Called setContactsByCustomization."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3398
    :cond_b
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 3399
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAddContactsUseCase(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;->execute([Landroid/os/Bundle;)V

    return-void
.end method

.method public setCustomLogo(Landroid/net/Uri;I)V
    .registers 6

    .line 1760
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1761
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "custom_logo"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1763
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2f

    .line 1764
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCustomLogo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1767
    :cond_2f
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1769
    new-instance v1, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;-><init>(Landroid/content/Context;)V

    .line 1770
    invoke-virtual {v1, p1, p2, v0}, Lcom/motorola/server/enterprise/customization/CustomLogoPolicy;->apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/Boolean;

    .line 1772
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setCustomLogoByCustomization(Landroid/net/Uri;I)Z
    .registers 6

    .line 1780
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 1782
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_27

    .line 1783
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCustomLogoByCustomization: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1786
    :cond_27
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/CustomLogoInteractor;

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCustomizationFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/CustomLogoInteractor;-><init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V

    .line 1788
    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/CustomLogoInteractor;->setCustomLogo(Landroid/net/Uri;I)Z

    move-result p0

    return p0
.end method

.method public setDeviceAdmin([Ljava/lang/String;)V
    .registers 4

    .line 2112
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2113
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_admin"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2114
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDeviceAdminPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/DeviceAdminPolicy;->set([Ljava/lang/String;)V

    return-void
.end method

.method public setDeviceLanguage(Ljava/lang/String;)V
    .registers 9

    .line 1248
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1249
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "set_language"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1251
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2f

    .line 1252
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setDeviceLanguage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1254
    :cond_2f
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    .line 1255
    iget-object v2, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceLanguage:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_47

    if-eqz v0, :cond_46

    .line 1257
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setDeviceLanguage new value equals to old one"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_46
    return-void

    .line 1264
    :cond_47
    :try_start_47
    new-instance v2, Ljava/util/Locale$Builder;

    invoke-direct {v2}, Ljava/util/Locale$Builder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/util/Locale$Builder;->setLanguageTag(Ljava/lang/String;)Ljava/util/Locale$Builder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale$Builder;->build()Ljava/util/Locale;

    move-result-object v2
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_54} :catch_d5

    .line 1270
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_be

    .line 1273
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 1276
    :try_start_66
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v5

    .line 1277
    invoke-interface {v5}, Landroid/app/IActivityManager;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    .line 1278
    invoke-virtual {v6, v2}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    const/4 v2, 0x1

    .line 1279
    iput-boolean v2, v6, Landroid/content/res/Configuration;->userSetLocale:Z

    .line 1280
    invoke-interface {v5, v6}, Landroid/app/IActivityManager;->updatePersistentConfiguration(Landroid/content/res/Configuration;)V

    if-eqz v0, :cond_94

    .line 1282
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "language updated: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_8f} :catch_92
    .catchall {:try_start_66 .. :try_end_8f} :catchall_90

    goto :goto_94

    :catchall_90
    move-exception p0

    goto :goto_ba

    :catch_92
    move-exception p0

    goto :goto_9f

    .line 1286
    :cond_94
    :goto_94
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1289
    iput-object p1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDeviceLanguage:Ljava/lang/String;

    .line 1290
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    .line 1284
    :goto_9f
    :try_start_9f
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to apply lang: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_ba
    .catchall {:try_start_9f .. :try_end_ba} :catchall_90

    .line 1286
    :goto_ba
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1287
    throw p0

    .line 1271
    :cond_be
    new-instance p0, Ljava/security/InvalidParameterException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Locale is invalid: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_d5
    move-exception p0

    .line 1266
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Language is invalid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1267
    new-instance p1, Ljava/security/InvalidParameterException;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDisableWifiQRCodeSharing(Z)V
    .registers 4

    .line 3120
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3121
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "disable_wifi_qr_code_sharing"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3122
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisableWifiQRCodeSharingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->setDisableWifiQRCodeSharing(Z)V

    return-void
.end method

.method public setDisallowAirplaneMode(Z)V
    .registers 4

    .line 2316
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2317
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "airplane_mode_prevention"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2318
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAirplaneModePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/AirplaneModePolicy;->setDisallowAirplaneMode(Z)V

    return-void
.end method

.method public setDisallowBatterySaver(Z)V
    .registers 4

    .line 2085
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2086
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "battery_saver"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2088
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2090
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBatterySaverPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/BatterySaverPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->setDisallowBatterySaver(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 2092
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setDisallowUnsecureNetworks(Z)V
    .registers 5

    .line 918
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 919
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "wifi_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 920
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2f

    .line 921
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisallowUnsecureNetworks... "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 923
    :cond_2f
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 924
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    if-ne v1, p1, :cond_41

    .line 925
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setDisallowUnsecureNetworks new value is the same as the old one"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 929
    :cond_41
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    .line 930
    iget-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p1, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 931
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWifiPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->disconnectUnsecureWifiNetwork(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setDisplayAlwaysOnWhileCharging(Z)V
    .registers 4

    .line 3370
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3371
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "display_always_on_while_charging"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3372
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisplayAlwaysOnWhileChargingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;->setPolicy(Z)V

    return-void
.end method

.method public setDisplayAndText(Landroid/os/Bundle;)V
    .registers 4

    .line 3112
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3113
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "display_and_text"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3115
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisplayAndTextCustomizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setDisplayOverTheOtherApps(Ljava/util/List;)V
    .registers 4

    .line 2892
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2893
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "display_over_the_other_apps"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2894
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDisplayOverTheOtherAppsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DisplayOverTheOtherAppsPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->set(Ljava/util/List;)V

    return-void
.end method

.method public setDomainAccountsControl(ILjava/util/List;)V
    .registers 5

    .line 3138
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3139
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "domain_accounts_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3140
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDomainAccountsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->set(ILjava/util/List;)V

    return-void
.end method

.method public setDumpsysState(Z)V
    .registers 3

    .line 3579
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;-><init>()V

    .line 3580
    invoke-virtual {v0, p1}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Z)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    .line 3582
    const-string p1, "policy_status"

    invoke-static {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->createPolicyParam(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    move-result-object p1

    .line 3585
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->exportPolicyArgs()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->putPolicyArgs(Landroid/os/Bundle;)V

    .line 3587
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->exportPolicyParam()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setEmergencyDialerDisabled(Z)V
    .registers 4

    .line 961
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 962
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "emergency_dialer"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 963
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmEmergencyDialerPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->setEmergencyDialerDisabled(Z)V

    return-void
.end method

.method public setEnterpriseKeyRemapping(IILjava/lang/String;Ljava/lang/String;I)V
    .registers 7

    if-eqz p1, :cond_2d

    const/4 v0, 0x1

    if-eq p1, v0, :cond_29

    const/4 v0, 0x2

    if-eq p1, v0, :cond_25

    const/4 v0, 0x3

    if-eq p1, v0, :cond_21

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1d

    const/4 v0, 0x5

    if-eq p1, v0, :cond_19

    .line 1832
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Gesture not recognized"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    .line 1829
    :cond_19
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setEnterpriseDoublePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_30

    .line 1826
    :cond_1d
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setEnterpriseLongPressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_30

    .line 1823
    :cond_21
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setEnterpriseSinglePressRedKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_30

    .line 1820
    :cond_25
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setEnterpriseSideKeyBehavior(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_30

    .line 1817
    :cond_29
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setEnterpriseLongPressPowerBehavior(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_30

    .line 1814
    :cond_2d
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setEnterpriseDoublePressPowerBehavior(ILjava/lang/String;Ljava/lang/String;I)V

    :goto_30
    return-void
.end method

.method public setEsimOneProfile(Z)V
    .registers 4

    .line 3357
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3358
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "esim_configuration"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3359
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmEsimOneProfilePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/EsimOneProfilePolicy;->setPolicy(Z)V

    return-void
.end method

.method public setEsimOnly(Z)V
    .registers 4

    .line 3254
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3255
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "esim_configuration"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3256
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmEsimOnlyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;->setPolicy(Z)V

    return-void
.end method

.method public setFDRPreventionState(Z)V
    .registers 4

    .line 760
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 762
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "fdr_prevention"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 763
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 764
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmFdrOnCopePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/FdrOnCopePolicy;->setFDRPreventionState(Z)V

    goto :goto_34

    .line 766
    :cond_2b
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmFDRPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/FDRPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/FDRPolicy;->setFDRPreventionState(Z)V

    :goto_34
    return-void
.end method

.method public setFOTAPreventionState(Z)V
    .registers 5

    .line 797
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 798
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "software_update_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 799
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2f

    .line 800
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFOTAPreventionState() enable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 802
    :cond_2f
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 804
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFOTAPreventionState:Z

    if-ne v1, p1, :cond_41

    .line 805
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setFOTAPreventionState new value equals to previous one."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 810
    :cond_41
    :try_start_41
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAscSoftwareUpdatePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    move-result-object v1

    iget-boolean v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAscSoftwareUpdatePreventionState:Z

    invoke-virtual {v1, p1, v2}, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->setFotaProtectionBasedOnMostRestrictiveState(ZZ)V
    :try_end_4c
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_4c} :catch_6a

    .line 817
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFOTAPreventionState:Z

    .line 818
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 819
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FOTA state successfully set to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 814
    :catch_6a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "FOTA prevention state could not be set"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setFirewallByAppConnection(IILjava/util/List;)V
    .registers 6

    .line 1043
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1044
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "firewall_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1046
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1047
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmFirewallSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3, v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->setFirewallByAppConnection(IILjava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1050
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setFirewallByUrl(ILjava/util/List;)V
    .registers 5

    .line 1056
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1057
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "firewall_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1059
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1060
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmFirewallSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->setFirewallByUrl(ILjava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1063
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setFirewallByUrlByApp([Landroid/os/Bundle;)V
    .registers 4

    .line 1067
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1068
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "firewall_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1070
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1071
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmFirewallSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->setFirewallByUrlByApp([Landroid/os/Bundle;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1073
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setForceStopControlPolicy(Ljava/util/List;)V
    .registers 5

    .line 3156
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3157
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "force_stop_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3159
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 3160
    new-instance v1, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-virtual {v2}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v2

    invoke-virtual {v1, p1, v2, v0}, Lcom/motorola/server/enterprise/system/ForceStopControlPolicy;->setForceStopControlPolicy(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 3162
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V
    .registers 5

    .line 1217
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1a

    .line 1218
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFotaAutoUpdateOverAnyDataNetworkEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1221
    :cond_1a
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1222
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFotaAutoUpdateOverAnyDataNetworkEnabled:Z

    if-ne v1, p1, :cond_2c

    .line 1223
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setFotaAutoUpdateOverAnyDataNetworkEnabled new value equals to old one"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1227
    :cond_2c
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1228
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v1

    const-string v2, "software_update_control"

    invoke-virtual {v1, v2}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1230
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFotaAutoUpdateOverAnyDataNetworkEnabled:Z

    .line 1231
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setGlobalProxy(ILjava/lang/String;ILjava/lang/String;)V
    .registers 12

    .line 1020
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1021
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "proxy_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1023
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1025
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProxyPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;

    move-result-object v1

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/motorola/server/enterprise/connectivity/ProxyPolicy;->setGlobalProxy(ILjava/lang/String;ILjava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1027
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setGridLayout(Ljava/lang/String;)V
    .registers 4

    .line 3458
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 3459
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Called setGridLayout."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3462
    :cond_b
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;-><init>()V

    .line 3463
    invoke-virtual {v0, p1}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    .line 3465
    const-string p1, "set_grid_layout_key"

    invoke-static {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->createPolicyParam(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    move-result-object p1

    .line 3468
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->exportPolicyArgs()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->putPolicyArgs(Landroid/os/Bundle;)V

    .line 3470
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->exportPolicyParam()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setHomeScreenLock(Z)V
    .registers 5

    .line 1520
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1521
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "home_screen_lock"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1523
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1524
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1526
    :try_start_1f
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmHomeScreenLockPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/enterprise/customization/shortcuts/HomeScreenLockPolicy;->setHomeScreenLock(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_2c

    .line 1528
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_2c
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1529
    throw p0
.end method

.method public setHotspotSecurityPolicy(I)V
    .registers 4

    .line 2446
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2447
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "network_protection_hotspot_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2449
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmHotspotSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/HotspotSecurityPolicy;->setPolicy(I)V

    return-void
.end method

.method public setLockScreenCustomization(II)V
    .registers 5

    .line 2659
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2660
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "lock_screen_customization"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2661
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2662
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, p2, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->setLockScreenCustomization(IILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 2663
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setLockSimByCarrier(Landroid/os/Bundle;)V
    .registers 4

    .line 3429
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3430
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "lock_sim_by_carrier"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3431
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLockSimByCarrierPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/locksimbycarrier/LockSimByCarrierPolicy;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setMobileDataSecurityPolicy(I)V
    .registers 4

    .line 2398
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2399
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "network_protection_mobile_data_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2401
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMobileDataSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/MobileDataSecurityPolicy;->setPolicy(I)V

    return-void
.end method

.method public setMobileDataState(I)V
    .registers 4

    .line 2005
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2006
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "network_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2008
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->setMobileDataState(I)V

    return-void
.end method

.method public setModifySystemSettings([Landroid/os/Bundle;)V
    .registers 4

    .line 2915
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2916
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "modify_system_settings_permission"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2917
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmModifySystemSettingsPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ModifySystemSettingsPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->set([Landroid/os/Bundle;)V

    return-void
.end method

.method public setNFCState(I)V
    .registers 4

    .line 788
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 789
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "nfc"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 790
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 791
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNfcPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->setNFCState(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 792
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setNavigationModePolicy(I)V
    .registers 3

    .line 2588
    new-instance v0, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;-><init>()V

    .line 2589
    invoke-virtual {v0, p1}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->enqueue(I)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;

    .line 2591
    const-string p1, "disallow_navigation_mode"

    invoke-static {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->createPolicyParam(Ljava/lang/String;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    move-result-object p1

    .line 2594
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Builder;->exportPolicyArgs()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->putPolicyArgs(Landroid/os/Bundle;)V

    .line 2596
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->exportPolicyParam()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setNonBatteryOptimizedAppList(Ljava/util/List;)V
    .registers 4

    .line 1004
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1005
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "battery_optimization"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1006
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1007
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmBatteryOptimizationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setNonBatteryOptimizedAppList(Ljava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1008
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setOtaUpdateDisabled(Z)V
    .registers 5

    .line 1186
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1a

    .line 1187
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setOtaUpdateDisabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1190
    :cond_1a
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1191
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mOtaUpdateDisabled:Z

    if-ne v1, p1, :cond_2c

    .line 1192
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setOtaUpdateDisabled new value equals to old one"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1196
    :cond_2c
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1197
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v1

    const-string v2, "software_update_control"

    invoke-virtual {v1, v2}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1199
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mOtaUpdateDisabled:Z

    .line 1200
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setPhishingDetectionState(I)V
    .registers 5

    .line 2866
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2868
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_24

    .line 2869
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPhishingDetectionState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2872
    :cond_24
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "phishing_detection"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2874
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2875
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPhishingDetectionPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/connectivity/PhishingDetectionPolicy;->setPhishingDetectionState(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 2876
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setPinScramblePolicy(I)V
    .registers 4

    .line 2334
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2335
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "pin_scramble"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2336
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPinScramblePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PinScramblePolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/PinScramblePolicy;->setPinScramblePolicy(I)V

    return-void
.end method

.method public setPlayAllSoundsOnSpeakerState(Z)V
    .registers 4

    .line 3410
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3411
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "play_all_sounds_on_speaker"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3412
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPlayAllSoundsOnSpeaker(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/PlayAllSoundsOnSpeakerPolicy;->setPlayAllSoundsOnSpeakerState(Z)V

    return-void
.end method

.method public setPolicy(Landroid/os/Bundle;)V
    .registers 6

    .line 3550
    invoke-static {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->fromBundle(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;

    move-result-object p1

    .line 3551
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->getPolicyKey()Ljava/lang/String;

    move-result-object v0

    .line 3552
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting policy: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3554
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPolicyFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    move-result-object p0

    .line 3555
    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getEnforceablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;

    move-result-object p0

    .line 3556
    invoke-virtual {p1}, Lcom/motorola/internal/enterprise/policyparam/policyhandle/PolicyParamHandle;->getPolicyArgs()Landroid/os/Bundle;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;->set(Landroid/os/Bundle;)V

    return-void
.end method

.method public setPowerOffDisabled(Z)V
    .registers 4

    .line 948
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 949
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "power_off"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 950
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPowerOffPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerOffPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/PowerOffPolicy;->setPowerOffDisabled(Z)V

    return-void
.end method

.method public setPreferredApn(Ljava/lang/String;I)V
    .registers 6

    .line 1731
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1732
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "apn_settings"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1733
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1734
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1735
    invoke-virtual {v1, p1, p2}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->setPreferred(Ljava/lang/String;I)V

    .line 1736
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setProfileTabNames(Landroid/os/Bundle;)V
    .registers 4

    .line 3218
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3220
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isDO()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 3221
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Profile tab names policy is not available for DO"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3224
    :cond_1e
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "profile_tab_names"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3225
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProfileTabNamesPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->setPolicy(Landroid/os/Bundle;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    return-void
.end method

.method public setProtectedLockScreenPolicy(I)V
    .registers 4

    .line 2357
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2358
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "protected_lock_screen"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2359
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmProtectedLockScreenPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/ProtectedLockScreenPolicy;->setProtectedLockScreenPolicy(I)V

    return-void
.end method

.method public setProtectedPackages([Landroid/os/Bundle;)Z
    .registers 4

    .line 3085
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 3087
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/PreventUninstallInteractor;

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCustomizationFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/PreventUninstallInteractor;-><init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V

    .line 3089
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/PreventUninstallInteractor;->saveProtectedPackages([Landroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V
    .registers 12

    .line 2165
    const-string v0, ","

    const-string v1, "sysui_qs_tiles"

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2166
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v2

    const-string v3, "quick_settings_tiles"

    invoke-virtual {v2, v3}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2168
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 2170
    new-instance v4, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;

    iget-object v5, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v6}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 2173
    invoke-virtual {v4, p1, p2, p3, p4}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isOldAndNewValuesSame(ZLjava/util/List;Ljava/util/List;Z)Z

    move-result v5

    if-eqz v5, :cond_40

    .line 2175
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_3f

    .line 2176
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setQuickSettingsTilesPolicy new values are same as old one."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3f
    return-void

    .line 2181
    :cond_40
    invoke-virtual {v4, p1, p2, p3, p4}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V

    .line 2184
    invoke-virtual {v4}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsTilesPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_c9

    .line 2186
    :try_start_49
    iget-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 2187
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p2

    .line 2186
    invoke-static {p1, v1, p2}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 2189
    new-instance p2, Ljava/util/ArrayList;

    .line 2190
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2192
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "setQuickSettingsTilesPolicy: currentTiles before QS policy application: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2194
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 2192
    invoke-static {p1, p3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2196
    invoke-virtual {v4, p2}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->applyQuickSettingsTilesPolicy(Ljava/util/List;)V

    .line 2198
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "setQuickSettingsTilesPolicy: currentTiles after QS policy application: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2200
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 2198
    invoke-static {p1, p3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2202
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 2203
    invoke-static {v0, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    .line 2204
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p2

    .line 2202
    invoke-static {p0, v1, p1, p2}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z
    :try_end_ba
    .catch Ljava/security/ProviderException; {:try_start_49 .. :try_end_ba} :catch_bb

    goto :goto_c6

    :catch_bb
    move-exception p0

    .line 2206
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p2, "setQuickSettingsTilesPolicy: error during provider access"

    invoke-static {p1, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2207
    invoke-virtual {p0}, Ljava/security/ProviderException;->printStackTrace()V

    .line 2210
    :goto_c6
    invoke-virtual {v4}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->sendTilesStateChangedBroadcast()V

    .line 2213
    :cond_c9
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public setReadyForScreenTimeout(I)V
    .registers 7

    .line 1078
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1079
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "ready_for_screen_timeout"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1081
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1083
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1085
    :try_start_1f
    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmReadyForPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-result-object v3

    const/4 v4, 0x5

    invoke-virtual {v3, v4, p1, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setRestriction(IILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_29
    .catchall {:try_start_1f .. :try_end_29} :catchall_32

    .line 1087
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1090
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    :catchall_32
    move-exception p0

    .line 1087
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1088
    throw p0
.end method

.method public setRedKeyDisabled(Z)V
    .registers 4

    .line 2374
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2375
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "device_key_remapping"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2377
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 2379
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmKeyRemappingPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->setRedKeyDisabled(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 2381
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1310
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1311
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "remote_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1312
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1313
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmRemoteControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3, v0}, Lcom/motorola/server/enterprise/remotecontrol/RemoteControlPolicy;->setRemoteControl(ZLjava/lang/String;Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 1315
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setRestriction(IZ)V
    .registers 7

    .line 1110
    sget-object v0, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->READY_FOR_RESTRICTIONS_BYOD:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 1111
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    goto :goto_21

    .line 1113
    :cond_17
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1115
    :goto_21
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmReadyForPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->checkReadyForLicense(I)V

    .line 1117
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1119
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1121
    :try_start_34
    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmReadyForPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-result-object v3

    invoke-virtual {v3, p1, p2, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setRestriction(IZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_3d
    .catchall {:try_start_34 .. :try_end_3d} :catchall_46

    .line 1123
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1126
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    :catchall_46
    move-exception p0

    .line 1123
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1124
    throw p0
.end method

.method public setRestrictionState(II)V
    .registers 7

    .line 1169
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1170
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmReadyForPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->checkReadyForLicense(I)V

    .line 1172
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 1174
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1176
    :try_start_1d
    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmReadyForPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;

    move-result-object v3

    invoke-virtual {v3, p1, p2, v0}, Lcom/motorola/server/enterprise/readyfor/ReadyForPolicy;->setRestriction(IILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_26
    .catchall {:try_start_1d .. :try_end_26} :catchall_2f

    .line 1178
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1181
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    :catchall_2f
    move-exception p0

    .line 1178
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1179
    throw p0
.end method

.method public setSafeModeDisabled(Z)V
    .registers 4

    .line 974
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 975
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "safe_mode"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 976
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSafeModePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/SafeModePolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/SafeModePolicy;->setSafeModeDisabled(Z)V

    return-void
.end method

.method public setShortcuts([Landroid/os/Bundle;I)V
    .registers 8

    if-nez p1, :cond_e

    .line 1545
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_d

    .line 1546
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setShortcuts: Invalid shortcuts value"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void

    .line 1551
    :cond_e
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1552
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    if-eq p2, v1, :cond_82

    const/4 v1, 0x2

    if-eq p2, v1, :cond_5a

    const/4 v1, 0x3

    if-eq p2, v1, :cond_33

    .line 1581
    sget-boolean p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p1, :cond_31

    .line 1582
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p2, "setShortcuts: Invalid method value"

    invoke-static {p1, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_31
    const/4 p1, 0x0

    goto :goto_a9

    .line 1575
    :cond_33
    iget-object p2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object p2

    const-string v1, "folder_of_apps"

    invoke-virtual {p2, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1576
    new-instance p2, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPackageManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-direct {p2, v1, v0, v2, v3}, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V

    .line 1578
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->setFolders([Landroid/os/Bundle;)Z

    move-result p1

    goto :goto_a9

    .line 1567
    :cond_5a
    iget-object p2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object p2

    const-string v1, "bookmark_shortcut"

    invoke-virtual {p2, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1568
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1569
    new-instance p2, Lcom/motorola/server/enterprise/customization/shortcuts/BookmarkShortcutPolicy;

    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v4

    invoke-direct {p2, v3, v0, v4}, Lcom/motorola/server/enterprise/customization/shortcuts/BookmarkShortcutPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    .line 1571
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/BookmarkShortcutPolicy;->setShortcuts([Landroid/os/Bundle;)Z

    move-result p1

    .line 1572
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_a9

    .line 1559
    :cond_82
    iget-object p2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object p2

    const-string v1, "app_shortcut"

    invoke-virtual {p2, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1560
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1561
    new-instance p2, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;

    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v4

    invoke-direct {p2, v3, v0, v4}, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    .line 1563
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->setShortcuts([Landroid/os/Bundle;)Z

    move-result p1

    .line 1564
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    :goto_a9
    if-eqz p1, :cond_b0

    .line 1587
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    :cond_b0
    return-void
.end method

.method public setShortcutsByCustomization([Landroid/os/Bundle;I)V
    .registers 5

    if-nez p1, :cond_e

    .line 1605
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_d

    .line 1606
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setShortcuts: Invalid shortcuts value"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void

    .line 1611
    :cond_e
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 1612
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1614
    :try_start_1f
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSetShortcutsController(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->setShortcuts([Landroid/os/Bundle;I)V
    :try_end_28
    .catchall {:try_start_1f .. :try_end_28} :catchall_2c

    .line 1616
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_2c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1617
    throw p0
.end method

.method public setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I
    .registers 10

    .line 1350
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2d

    .line 1351
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSimPinLock("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1355
    :cond_2d
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1356
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "sim_pin_lock"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1358
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1360
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    .line 1362
    new-instance v3, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;

    iget-object v4, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSimUnlockAttemptsSinceCardPowerUp(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Ljava/util/Map;

    move-result-object v5

    invoke-direct {v3, v4, v2, v5}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Map;)V

    .line 1364
    invoke-virtual {v3, p1, p2, p3}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1366
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1368
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return p1
.end method

.method public setSimPinUnlock(I)I
    .registers 8

    .line 1395
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1f

    .line 1396
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSimPinUnlock("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1399
    :cond_1f
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1400
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "sim_pin_lock"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1402
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1404
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    .line 1406
    new-instance v3, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;

    iget-object v4, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v4}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v5}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSimUnlockAttemptsSinceCardPowerUp(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Ljava/util/Map;

    move-result-object v5

    invoke-direct {v3, v4, v2, v5}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Ljava/util/Map;)V

    .line 1408
    invoke-virtual {v3, p1}, Lcom/motorola/server/enterprise/connectivity/SimPinLockPolicy;->setSimPinUnlock(I)I

    move-result p1

    .line 1410
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1412
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return p1
.end method

.method public setSingleSimSlot(Z)V
    .registers 6

    .line 1466
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SimSlotPolicy: setSingleSimSlot: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1468
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 1469
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "sim_slot_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 1471
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSingleSimSlotPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    move-result-object v1

    .line 1472
    invoke-virtual {v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getSimSlotControl()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSingleSimSlotPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    move-result-object v2

    .line 1473
    invoke-virtual {v2}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getSimChangedListener()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v3

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSingleSimSlotPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;

    move-result-object p0

    .line 1474
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimSlotPolicy;->getMemoryStore()Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimStateChangedListener;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/SingleSimPolicyMemoryStore;)V

    .line 1475
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/singlesimslot/domain/usecases/SetSingleSimSlot;->execute(Z)V

    return-void
.end method

.method public setSoftwareUpdatePreventionForAsc(Z)V
    .registers 5

    .line 851
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSoftwareUpdatePreventionForAsc() enable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 853
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAscSoftwareUpdatePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/asc/AscSoftwareUpdatePreventionPolicy;->set(Z)V

    return-void
.end method

.method public setSoundAndVibration(Landroid/os/Bundle;)V
    .registers 6

    .line 2539
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2540
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "sound_and_vibration"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2541
    new-instance v0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;

    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmContext(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSoundAndVibrationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    move-result-object v3

    .line 2544
    invoke-virtual {v3}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getSoundChangeListenerSingleton()Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    move-result-object v3

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmSoundAndVibrationPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;

    move-result-object p0

    .line 2545
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/SoundAndVibrationPolicy;->getVibrationChangeListenerSingleton()Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;)V

    .line 2546
    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/SoundAndVibSetPolicyInteractor;->setPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method public setTimeFormat(I)V
    .registers 6

    .line 2713
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2714
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "date_and_time"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2716
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2f

    .line 2717
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setTimeFormat: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2719
    :cond_2f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2721
    :try_start_33
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    .line 2722
    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDateTimePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DateTimePolicy;

    move-result-object v3

    invoke-virtual {v3, p1, v2}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->setTimeFormat(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p1

    if-eqz p1, :cond_50

    .line 2723
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_4a
    .catchall {:try_start_33 .. :try_end_4a} :catchall_4e

    .line 2728
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_4e
    move-exception p0

    goto :goto_58

    .line 2725
    :cond_50
    :try_start_50
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Failed to set time format"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_58
    .catchall {:try_start_50 .. :try_end_58} :catchall_4e

    .line 2728
    :goto_58
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2729
    throw p0
.end method

.method public setTimeZone(Ljava/lang/String;)V
    .registers 6

    .line 2688
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2689
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "date_and_time"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2691
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2f

    .line 2692
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setTimeZone: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2694
    :cond_2f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2696
    :try_start_33
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    .line 2697
    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDateTimePolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DateTimePolicy;

    move-result-object v3

    invoke-virtual {v3, p1, v2}, Lcom/motorola/server/enterprise/system/DateTimePolicy;->setTimeZone(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 2698
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_47
    .catchall {:try_start_33 .. :try_end_47} :catchall_4b

    .line 2700
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_4b
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2701
    throw p0
.end method

.method public setUsageAccess([Landroid/os/Bundle;)V
    .registers 4

    .line 2930
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2931
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "usage_access_permission"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2932
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmUsageAccessPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/UsageAccessPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BasePermissionPolicy;->set([Landroid/os/Bundle;)V

    return-void
.end method

.method public setWallpaper(Landroid/net/Uri;I)V
    .registers 7

    .line 2781
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2782
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWallpaperPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/WallpaperPolicy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->getDesktopFlagValue()I

    move-result v0

    if-ne p2, v0, :cond_22

    .line 2783
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "ready_for_wallpaper_set"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    goto :goto_2d

    .line 2785
    :cond_22
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "set_wallpaper"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2788
    :goto_2d
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_4f

    .line 2789
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWallpaper: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " which: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2792
    :cond_4f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2794
    :try_start_53
    iget-object v2, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    .line 2795
    iget-object v3, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v3}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWallpaperPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/customization/WallpaperPolicy;

    move-result-object v3

    invoke-virtual {v3, p1, p2, v2}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    .line 2796
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v2}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_67
    .catch Ljava/io/FileNotFoundException; {:try_start_53 .. :try_end_67} :catch_6f
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_67} :catch_6d
    .catchall {:try_start_53 .. :try_end_67} :catchall_6b

    .line 2804
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_6b
    move-exception p0

    goto :goto_9f

    :catch_6d
    move-exception p0

    goto :goto_71

    :catch_6f
    move-exception p0

    goto :goto_88

    .line 2801
    :goto_71
    :try_start_71
    new-instance p2, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failure while appling wallpaper from: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 2798
    :goto_88
    new-instance p2, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t find wallpaper image: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_9f
    .catchall {:try_start_71 .. :try_end_9f} :catchall_6b

    .line 2804
    :goto_9f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2805
    throw p0
.end method

.method public setWallpaperByCustomization(Landroid/net/Uri;I)I
    .registers 7

    .line 2815
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkEnterpriseAdapterApp(I)V

    .line 2819
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_2f

    .line 2820
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWallpaper by Customization: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " which: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2823
    :cond_2f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2825
    :try_start_33
    new-instance v2, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWallpaperInteractor;

    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmCustomizationFactory(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWallpaperInteractor;-><init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V

    .line 2827
    invoke-virtual {v2, p1, p2}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWallpaperInteractor;->setWallpaper(Landroid/net/Uri;I)I

    move-result p0
    :try_end_42
    .catch Ljava/io/FileNotFoundException; {:try_start_33 .. :try_end_42} :catch_4a
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_42} :catch_48
    .catchall {:try_start_33 .. :try_end_42} :catchall_46

    .line 2835
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_46
    move-exception p0

    goto :goto_7a

    :catch_48
    move-exception p0

    goto :goto_4c

    :catch_4a
    move-exception p0

    goto :goto_63

    .line 2832
    :goto_4c
    :try_start_4c
    new-instance p2, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failure while appling wallpaper from: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 2829
    :goto_63
    new-instance p2, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t find wallpaper image: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
    :try_end_7a
    .catchall {:try_start_4c .. :try_end_7a} :catchall_46

    .line 2835
    :goto_7a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2836
    throw p0
.end method

.method public setWifiBlocklistPolicy(I[Ljava/lang/String;)V
    .registers 5

    .line 2472
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2473
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "network_protection_wifi_blocklist"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2475
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWifiBlockListPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/WifiBlockListPolicy;->setPolicy(I[Ljava/lang/String;)V

    return-void
.end method

.method public setWifiRestrictionBySsid(ILjava/util/List;)V
    .registers 6

    .line 878
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 879
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v2, "wifi_security"

    invoke-virtual {v0, v2}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    if-ltz p1, :cond_6e

    if-le p1, v1, :cond_1a

    goto :goto_6e

    .line 887
    :cond_1a
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_34

    .line 888
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWifiRestrictionBySsid() type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 891
    :cond_34
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    if-eqz p2, :cond_59

    .line 895
    iget-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    .line 896
    invoke-static {v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformSSIDStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 898
    invoke-static {p2, v1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_54

    iget v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    if-ne v1, p1, :cond_54

    .line 900
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "New ssids are equals to previous one."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 904
    :cond_54
    invoke-static {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    goto :goto_5b

    .line 894
    :cond_59
    const-string p2, ""

    .line 908
    :goto_5b
    iput-object p2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mRestrictedSsids:Ljava/lang/String;

    .line 909
    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    .line 910
    iget-object p1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p1, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 913
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWifiPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiPolicy;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/WifiPolicy;->checkConnectedWifiNetwork(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void

    .line 883
    :cond_6e
    :goto_6e
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setWifiRestrictionBySsid() invalid type: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setWifiSecurityPolicy(I)V
    .registers 4

    .line 2422
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2423
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "network_protection_wifi_security"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2425
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmWifiSecurityPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/WifiSecurityPolicy;->setPolicy(I)V

    return-void
.end method

.method public setWifiState(I)V
    .registers 4

    .line 2017
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 2018
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "network_control"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 2020
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmNetworkControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/connectivity/networkcontrol/domain/NetworkControlPolicy;->setWifiState(I)V

    return-void
.end method

.method public shutdown()V
    .registers 3

    .line 3273
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallerInMinimumManagedMode(I)V

    .line 3274
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmLicenseManager(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object v0

    const-string v1, "power_off_command"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->checkLicense(Ljava/lang/String;)V

    .line 3275
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmPowerControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/PowerControlPolicy;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/system/PowerControlPolicy;->shutdown(Z)V

    return-void
.end method

.method public storeLicensedPackageName(Ljava/lang/String;)V
    .registers 4

    .line 729
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 730
    iget-object v1, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v1}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->callingIsSystem(I)Z

    .line 732
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$mgetUserData(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 733
    iput-object p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLicensedPackageName:Ljava/lang/String;

    .line 734
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0, v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$msaveSettings(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public verifyThinkShieldDomainControl(Landroid/accounts/Account;)Z
    .registers 3

    .line 3150
    iget-object v0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {v0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmAuthorizer(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/a11n/Authorizer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->checkCallingGet()V

    .line 3151
    iget-object p0, p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService$4;->this$0:Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;

    invoke-static {p0}, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->-$$Nest$fgetmDomainAccountsControlPolicy(Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;)Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->verifyThinkShieldDomainControl(Landroid/accounts/Account;)Z

    move-result p0

    return p0
.end method
