.class public Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;
.super Ljava/lang/Object;
.source "SetTabNamesExternally.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mTabNameAwareExternalComponent:Lcom/motorola/server/enterprise/customization/profiletabnames/domain/interfaces/TabNameAwareExternalComponent;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/profiletabnames/domain/interfaces/TabNameAwareExternalComponent;)V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 20
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;->mTabNameAwareExternalComponent:Lcom/motorola/server/enterprise/customization/profiletabnames/domain/interfaces/TabNameAwareExternalComponent;

    return-void
.end method


# virtual methods
.method public execute()V
    .registers 3

    .line 24
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 25
    iget-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mPersonalProfileTabName:Ljava/lang/String;

    .line 26
    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWorkProfileTabName:Ljava/lang/String;

    .line 27
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetTabNamesExternally;->mTabNameAwareExternalComponent:Lcom/motorola/server/enterprise/customization/profiletabnames/domain/interfaces/TabNameAwareExternalComponent;

    .line 28
    invoke-interface {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/interfaces/TabNameAwareExternalComponent;->setProfileTabNamesInExternalComponent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
