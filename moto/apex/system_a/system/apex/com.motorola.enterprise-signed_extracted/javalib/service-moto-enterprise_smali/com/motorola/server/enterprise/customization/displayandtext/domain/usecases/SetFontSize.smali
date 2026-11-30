.class public Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;
.super Ljava/lang/Object;
.source "SetFontSize.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;)V
    .registers 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mContext:Landroid/content/Context;

    .line 29
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    .line 30
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 31
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private getValueOfFontSize(I)F
    .registers 3

    .line 41
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    invoke-interface {p0}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;->getAvailableFontSizeValues()Ljava/util/List;

    move-result-object p0

    .line 42
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-le p1, v0, :cond_19

    add-int/lit8 v0, v0, -0x1

    .line 46
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    :cond_19
    add-int/lit8 p1, p1, -0x1

    .line 48
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private savePolicyData(I)V
    .registers 3

    .line 53
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFontSize:I

    .line 54
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(I)V
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->getValueOfFontSize(I)F

    move-result v1

    invoke-interface {v0, v1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;->setFontSize(F)V

    .line 37
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->savePolicyData(I)V

    return-void
.end method
