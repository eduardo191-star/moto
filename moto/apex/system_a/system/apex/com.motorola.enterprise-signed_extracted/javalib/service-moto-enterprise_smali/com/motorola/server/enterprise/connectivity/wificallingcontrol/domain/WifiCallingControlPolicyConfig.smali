.class public Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
.super Ljava/lang/Object;
.source "WifiCallingControlPolicyConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mIsFeatureEnabled:Z

.field private mIsUserAllowedToEdit:Z

.field private final mWifiCallingState:Z


# direct methods
.method public constructor <init>(ZZZ)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mIsFeatureEnabled:Z

    .line 34
    iput-boolean p2, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mIsUserAllowedToEdit:Z

    .line 35
    iput-boolean p3, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mWifiCallingState:Z

    return-void
.end method

.method static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 5

    .line 40
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 41
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Bundle;

    .line 43
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    const-string v1, "wifi_calling_policy_state"

    .line 44
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "wifi_calling_allow_user_edit"

    .line 45
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "wifi_calling_state"

    .line 46
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;-><init>(ZZZ)V

    return-object v0
.end method

.method public static fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 5

    if-eqz p0, :cond_23

    .line 77
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 78
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    .line 79
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    aget-object v2, p0, v2

    .line 80
    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x2

    aget-object p0, p0, v3

    .line 81
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;-><init>(ZZZ)V

    return-object v0

    .line 83
    :cond_23
    invoke-static {}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->getDefaultWifiCallingControlPolicyConfig()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    move-result-object p0

    return-object p0
.end method

.method private static getDefaultWifiCallingControlPolicyConfig()Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;
    .registers 2

    .line 88
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;-><init>(ZZZ)V

    return-object v0
.end method

.method static setSerializedDefaultValues()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x3

    .line 69
    new-array v0, v0, [Ljava/lang/CharSequence;

    const/4 v1, 0x0

    .line 70
    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v2, 0x1

    .line 71
    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x2

    .line 72
    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    .line 69
    const-string v1, ","

    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getWifiCallingState()Z
    .registers 1

    .line 59
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mWifiCallingState:Z

    return p0
.end method

.method public isFeatureEnabled()Z
    .registers 1

    .line 51
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mIsFeatureEnabled:Z

    return p0
.end method

.method public isUserAllowedToEdit()Z
    .registers 1

    .line 55
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mIsUserAllowedToEdit:Z

    return p0
.end method

.method public serialize()Ljava/lang/String;
    .registers 4

    const/4 v0, 0x3

    .line 63
    new-array v0, v0, [Ljava/lang/CharSequence;

    iget-boolean v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mIsFeatureEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mIsUserAllowedToEdit:Z

    .line 64
    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mWifiCallingState:Z

    .line 65
    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x2

    aput-object p0, v0, v1

    .line 63
    const-string p0, ","

    invoke-static {p0, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public setAllowUserToEditState(Z)V
    .registers 2

    .line 95
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicyConfig;->mIsUserAllowedToEdit:Z

    return-void
.end method
