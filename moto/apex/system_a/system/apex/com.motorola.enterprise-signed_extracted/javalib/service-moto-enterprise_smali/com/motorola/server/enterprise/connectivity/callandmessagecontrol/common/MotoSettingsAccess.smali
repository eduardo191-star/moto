.class public Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;
.super Ljava/lang/Object;
.source "MotoSettingsAccess.java"


# instance fields
.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private convertStateToValue(Z)I
    .registers 2

    .line 0
    return p1
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public putMotoStateForPolicy(ZI)V
    .registers 5

    .line 27
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 31
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 32
    invoke-virtual {v0, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getCallAndMessageCustomPropertyName(I)Ljava/lang/String;

    move-result-object p2

    .line 34
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 36
    :try_start_11
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->convertStateToValue(Z)I

    move-result p1

    .line 37
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/common/MotoSettingsAccess;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p2, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_1a
    .catchall {:try_start_11 .. :try_end_1a} :catchall_1e

    .line 40
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1e
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 41
    throw p0
.end method
