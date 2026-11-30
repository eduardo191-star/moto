.class public Lcom/motorola/server/enterprise/debugtools/PolicyStatus;
.super Lcom/motorola/server/enterprise/policytemplate/BasePolicy;
.source "PolicyStatus.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "PolicyStatus"


# instance fields
.field private mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private mHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

.field private version:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$1nx8UCviAVi-Pz1227xRwNKZHXg(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->lambda$dump$2(Landroid/util/IndentingPrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FmHRd1SV6Lxc8UmagpJ5CbHtZZU(Ljava/util/Map;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->lambda$dump$4(Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YKqohvE7TROOtuo5XYLgYJe2nig(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->lambda$dump$0(Landroid/util/IndentingPrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YVUR0U_52187Qu0cBx_VuT-dKp4(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->lambda$dump$1(Landroid/util/IndentingPrintWriter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jNVJYKxcl31Bm5Qi3LjT_TTV4ec(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->lambda$dump$3(Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 56
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;Landroid/os/UserManager;Landroid/os/IBinder;Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;)V
    .registers 9

    .line 63
    invoke-direct/range {p0 .. p5}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 65
    iput-object p2, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 66
    iput-object p8, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->mHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    .line 69
    :try_start_7
    invoke-static {p7}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object p1

    invoke-interface {p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getThinkshieldMobileVersion()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->version:Ljava/lang/String;
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    goto :goto_1a

    :catch_12
    move-exception p1

    .line 71
    const-string p2, "Unknown"

    iput-object p2, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->version:Ljava/lang/String;

    .line 72
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_1a
    return-void
.end method

.method private dumpAll(Ljava/io/PrintWriter;)V
    .registers 4

    .line 106
    :try_start_0
    new-instance v0, Landroid/util/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p1, v1}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_25

    .line 107
    :try_start_7
    const-string p1, "Current Moto Device Policy Manager State:\n"

    invoke-virtual {v0, p1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 108
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->dumpVersion(Landroid/util/IndentingPrintWriter;)V

    .line 109
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->dumpProvisioningType(Landroid/util/IndentingPrintWriter;)V

    .line 110
    iget-object p1, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->mHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->dumpAllRestrictions(Landroid/util/IndentingPrintWriter;)V
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_1b

    .line 111
    :try_start_17
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1a} :catch_25

    goto :goto_30

    :catchall_1b
    move-exception p1

    .line 106
    :try_start_1c
    invoke-virtual {v0}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception v0

    :try_start_21
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_24
    throw p1
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_25} :catch_25

    .line 112
    :catch_25
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Error dumping all: %s\n"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_30
    return-void
.end method

.method private dumpFeaturesByType(Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V
    .registers 5

    .line 148
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->mHandler:Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;

    invoke-virtual {p2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->getFeatureType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->dumpFeaturesByType(Landroid/util/IndentingPrintWriter;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_28

    .line 150
    :catch_a
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error dumping features for type %s: %s\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->getFeatureType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_28
    return-void
.end method

.method private dumpProvisioningType(Landroid/util/IndentingPrintWriter;)V
    .registers 5

    .line 126
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v0

    .line 127
    sget-object v1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$1;->$SwitchMap$com$motorola$server$enterprise$a11n$A11nInfo$CALLING_TYPE:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_30

    const/4 v1, 0x2

    if-eq v0, v1, :cond_28

    const/4 v1, 0x3

    if-eq v0, v1, :cond_20

    .line 138
    const-string v0, "No provisioning\n"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_43

    .line 135
    :cond_20
    const-string v0, "BYOD\n"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_43

    .line 132
    :cond_28
    const-string v0, "COPE\n"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_43

    .line 129
    :cond_30
    const-string v0, "DEVICE OWNER\n"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_37} :catch_38

    goto :goto_43

    .line 142
    :catch_38
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Error dumping provisioning type: %s\n"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_43
    return-void
.end method

.method private dumpVersion(Landroid/util/IndentingPrintWriter;)V
    .registers 4

    .line 118
    :try_start_0
    const-string v0, "Version: %s\n"

    iget-object v1, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->version:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/util/IndentingPrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    goto :goto_17

    .line 120
    :catch_c
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Error dumping version: %s\n"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_17
    return-void
.end method

.method private synthetic lambda$dump$0(Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 84
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->dumpAll(Ljava/io/PrintWriter;)V

    return-void
.end method

.method private synthetic lambda$dump$1(Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 85
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->dumpVersion(Landroid/util/IndentingPrintWriter;)V

    return-void
.end method

.method private synthetic lambda$dump$2(Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 86
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->dumpProvisioningType(Landroid/util/IndentingPrintWriter;)V

    return-void
.end method

.method private synthetic lambda$dump$3(Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V
    .registers 3

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->dumpFeaturesByType(Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V

    return-void
.end method

.method private static synthetic lambda$dump$4(Ljava/util/Map;Ljava/lang/String;)V
    .registers 2

    .line 95
    invoke-static {p1}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->fromString(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 97
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_f
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 77
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->isFeatureEnabled()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 81
    :cond_7
    new-instance p1, Ljava/util/HashSet;

    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-direct {p1, p3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 82
    :try_start_10
    new-instance p3, Landroid/util/IndentingPrintWriter;

    const-string v0, "  "

    invoke-direct {p3, p2, v0}, Landroid/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_17} :catch_6d

    .line 83
    :try_start_17
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 84
    sget-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->ALL:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    new-instance v1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p3}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->VERSION:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    new-instance v1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p3}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->PROVISIONING:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    new-instance v1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p3}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    invoke-static {}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->values()[Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_40
    if-ge v2, v1, :cond_58

    aget-object v3, v0, v2

    .line 89
    invoke-virtual {v3}, Lcom/motorola/server/enterprise/debugtools/DumpFlag;->getFeatureType()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_55

    .line 90
    new-instance v4, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, p3, v3}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V

    invoke-interface {p2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_55

    :catchall_53
    move-exception p1

    goto :goto_64

    :cond_55
    :goto_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    .line 94
    :cond_58
    new-instance v0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda4;-><init>(Ljava/util/Map;)V

    invoke-interface {p1, v0}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V
    :try_end_60
    .catchall {:try_start_17 .. :try_end_60} :catchall_53

    .line 100
    :try_start_60
    invoke-virtual {p3}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_63} :catch_6d

    goto :goto_78

    .line 82
    :goto_64
    :try_start_64
    invoke-virtual {p3}, Landroid/util/IndentingPrintWriter;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6c

    :catchall_68
    move-exception p2

    :try_start_69
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6c
    throw p1
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6d} :catch_6d

    .line 101
    :catch_6d
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Error in dump method: %s\n"

    invoke-interface {p0, p1, p2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_78
    return-void
.end method

.method public getAnalyticsParam()Ljava/lang/String;
    .registers 1

    .line 224
    const-string p0, "psd"

    return-object p0
.end method

.method public getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;
    .registers 2

    .line 198
    invoke-static {p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 44
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->getConfigFromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    move-result-object p0

    return-object p0
.end method

.method protected getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;
    .registers 2

    .line 203
    invoke-static {p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;
    .registers 2

    .line 44
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->getConfigFromSerialization(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    move-result-object p0

    return-object p0
.end method

.method public getDumpsysType()Ljava/lang/String;
    .registers 1

    .line 239
    const-string p0, "State"

    return-object p0
.end method

.method public getDumpsysValue()Ljava/lang/String;
    .registers 1

    .line 234
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->isFeatureEnabled()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "true"

    goto :goto_b

    :cond_9
    const-string p0, "false"

    :goto_b
    return-object p0
.end method

.method protected getFields()Landroid/os/Bundle;
    .registers 3

    .line 208
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    .line 209
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 210
    const-string v1, "PolicyStatusModeType"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->getIsFeatureEnabled()Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object v0
.end method

.method protected getMinimumManagedMode()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected getPolicyCode()Ljava/lang/String;
    .registers 1

    .line 193
    const-string p0, "policy_status"

    return-object p0
.end method

.method public getPolicyType()Ljava/lang/String;
    .registers 1

    .line 229
    const-string p0, "Debug"

    return-object p0
.end method

.method protected invokeApis(Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;)V
    .registers 5

    .line 173
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invokeApis: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->getIsFeatureEnabled()Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected bridge synthetic invokeApis(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)V
    .registers 2

    .line 44
    check-cast p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->invokeApis(Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;)V

    return-void
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 156
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    .line 157
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->getIsFeatureEnabled()Z

    move-result p0

    return p0
.end method

.method public resetExternalConfiguration()V
    .registers 1

    .line 0
    return-void
.end method

.method protected serialize(Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;)Ljava/lang/String;
    .registers 2

    .line 178
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->serialize()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic serialize(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Ljava/lang/String;
    .registers 2

    .line 44
    check-cast p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->serialize(Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected setSerializedDefaultValues()Ljava/lang/String;
    .registers 1

    const/4 p0, 0x0

    .line 216
    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected shouldNotifyChange()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected validatePolicyConfig(Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;)Z
    .registers 3

    .line 162
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getPolicyPersistedState()Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;

    move-result-object v0

    check-cast v0, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    if-eqz p1, :cond_1f

    .line 163
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->getIsFeatureEnabled()Z

    move-result p1

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;->getIsFeatureEnabled()Z

    move-result v0

    if-ne p1, v0, :cond_1f

    .line 165
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/policytemplate/BasePolicy;->getLogger()Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Value for \'Policy Status\' not changed"

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_1f
    const/4 p0, 0x1

    return p0
.end method

.method protected bridge synthetic validatePolicyConfig(Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;)Z
    .registers 2

    .line 44
    check-cast p1, Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->validatePolicyConfig(Lcom/motorola/server/enterprise/debugtools/PolicyStatusConfig;)Z

    move-result p0

    return p0
.end method
