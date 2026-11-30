.class public Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;
.super Ljava/lang/Object;
.source "SetDisplaySize.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDisplayCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;)V
    .registers 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mContext:Landroid/content/Context;

    .line 27
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mDisplayCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;

    .line 28
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 29
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private getValueOfDisplaySize(I)I
    .registers 2

    .line 39
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mDisplayCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;->getAvailableDisplayDensityValues()Ljava/util/List;

    move-result-object p0

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private savePolicyData(I)V
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplaySize:I

    .line 44
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(I)V
    .registers 4

    .line 33
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->mDisplayCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->getValueOfDisplaySize(I)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;->setDisplaySize(I)V

    .line 35
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->savePolicyData(I)V

    return-void
.end method
