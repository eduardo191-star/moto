.class public Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;
.super Ljava/lang/Object;
.source "ProfileTabNamesPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ProfileTabNamesPolicy"


# instance fields
.field private final mLauncherComponent:Lcom/motorola/server/enterprise/customization/profiletabnames/gateways/LauncherComponent;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 31
    new-instance p1, Lcom/motorola/server/enterprise/customization/profiletabnames/gateways/LauncherComponent;

    invoke-direct {p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/gateways/LauncherComponent;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mLauncherComponent:Lcom/motorola/server/enterprise/customization/profiletabnames/gateways/LauncherComponent;

    return-void
.end method

.method private isNewValuesSameAsOld(Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;)Z
    .registers 4

    .line 55
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 56
    iget-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPersonalProfileTabName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->getPersonalProfileTabName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWorkProfileTabName:Ljava/lang/String;

    .line 57
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    :goto_21
    return p0
.end method


# virtual methods
.method public getPersonalProfileTabName()Ljava/lang/String;
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPersonalProfileTabName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getWorkProfileTabName()Ljava/lang/String;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isPersonalProfileTabNameEnforced()Z
    .registers 1

    .line 61
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->getPersonalProfileTabName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isWorkProfileTabNameEnforced()Z
    .registers 1

    .line 65
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public setPolicy(Landroid/os/Bundle;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 35
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;

    move-result-object p1

    .line 37
    sget-object p2, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->TAG:Ljava/lang/String;

    const-string v0, "Applying Profile tab names policy"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->isNewValuesSameAsOld(Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 40
    const-string p0, "User is trying to apply same configuration as before."

    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 46
    :cond_17
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->isWorkProfileTabNameValid()Z

    move-result p2

    if-eqz p2, :cond_2b

    .line 47
    new-instance p2, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;

    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {p2, v0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 48
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/models/ProfileTabNamesPolicyModel;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;->execute(Ljava/lang/String;)V

    .line 51
    :cond_2b
    new-instance p1, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;

    iget-object p2, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/ProfileTabNamesPolicy;->mLauncherComponent:Lcom/motorola/server/enterprise/customization/profiletabnames/gateways/LauncherComponent;

    invoke-direct {p1, p2, p0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/profiletabnames/domain/interfaces/TabNameAwareExternalComponent;)V

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;->execute()V

    return-void
.end method
