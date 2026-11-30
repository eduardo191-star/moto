.class public Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;
.super Ljava/lang/Object;
.source "DisableWifiQRCodeSharingPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DisableWifiQRCodeSharingPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mContext:Landroid/content/Context;

    .line 23
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 57
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 58
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private sendWifiQrCodeSharingRestrictionChangeBroadcast()V
    .registers 2

    .line 62
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public isDisableWifiQRCodeSharingEnforced()Z
    .registers 2

    .line 41
    const-string v0, "isDisableWifiQRCodeSharingEnforced"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableWifiQRCodeSharingEnforced:Z

    return p0
.end method

.method public reset()V
    .registers 3

    .line 47
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->isDisableWifiQRCodeSharingEnforced()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 48
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableWifiQRCodeSharingEnforced:Z

    .line 49
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_19

    goto :goto_21

    :catch_19
    move-exception p0

    .line 52
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Cannot reset Disable Wi-Fi QR Code Sharing policy"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_21
    :goto_21
    return-void
.end method

.method public setDisableWifiQRCodeSharing(Z)V
    .registers 5

    .line 27
    sget-object v0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisableWifiQRCodeSharing: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->isDisableWifiQRCodeSharingEnforced()Z

    move-result v0

    if-ne v0, p1, :cond_22

    .line 30
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 34
    :cond_22
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisableWifiQRCodeSharingEnforced:Z

    .line 35
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 37
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;->sendWifiQrCodeSharingRestrictionChangeBroadcast()V

    return-void
.end method
