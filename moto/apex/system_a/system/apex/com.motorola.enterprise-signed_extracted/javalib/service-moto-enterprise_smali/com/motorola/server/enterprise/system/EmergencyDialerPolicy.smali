.class public Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;
.super Ljava/lang/Object;
.source "EmergencyDialerPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "EmergencyDialerPolicy"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 56
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 57
    sget-object p0, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private savePolicy(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 65
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public isEmergencyDialerDisabled()Z
    .registers 4

    .line 40
    const-string v0, "isEmergencyDialerDisabled... "

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 42
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isEmergencyDialerDisabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 45
    iget-boolean p0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    return p0
.end method

.method public reset()V
    .registers 3

    .line 49
    const-string v0, "Resetting Emergency Dialer Disabled Policy... "

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    const/4 v1, 0x0

    .line 51
    iput-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    .line 52
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->savePolicy(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setEmergencyDialerDisabled(Z)V
    .registers 5

    .line 26
    sget-object v0, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setEmergencyDialerDisabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->getData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 29
    iget-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    if-ne v1, p1, :cond_24

    .line 30
    const-string p1, "setEmergencyDialerDisabled new value is equal to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 34
    :cond_24
    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mEmergencyDialerDisabled:Z

    .line 35
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->savePolicy(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Emergency Dialer Disabled successfully set to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/EmergencyDialerPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void
.end method
