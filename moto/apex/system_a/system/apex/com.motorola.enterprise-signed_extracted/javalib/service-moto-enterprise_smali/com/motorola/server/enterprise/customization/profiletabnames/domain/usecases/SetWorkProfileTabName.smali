.class public Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;
.super Ljava/lang/Object;
.source "SetWorkProfileTabName.java"


# instance fields
.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 19
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private savePolicyData(Ljava/lang/String;)V
    .registers 3

    .line 27
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {v0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setWorkProfileTabName(Ljava/lang/String;)V

    .line 28
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/String;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/profiletabnames/domain/usecases/SetWorkProfileTabName;->savePolicyData(Ljava/lang/String;)V

    return-void
.end method
