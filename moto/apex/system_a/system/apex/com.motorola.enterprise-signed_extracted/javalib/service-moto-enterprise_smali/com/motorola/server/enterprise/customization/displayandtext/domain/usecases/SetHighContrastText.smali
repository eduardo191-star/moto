.class public Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;
.super Ljava/lang/Object;
.source "SetHighContrastText.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;)V
    .registers 4

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->mContext:Landroid/content/Context;

    .line 28
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    .line 29
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 30
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private savePolicyData(I)V
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mHighContrastText:I

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method


# virtual methods
.method public execute(I)V
    .registers 4

    .line 34
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->convertValueToState(I)Z

    move-result v0

    .line 35
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    invoke-interface {v1, v0}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;->setHighContrastTextState(Z)V

    .line 37
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->savePolicyData(I)V

    return-void
.end method
