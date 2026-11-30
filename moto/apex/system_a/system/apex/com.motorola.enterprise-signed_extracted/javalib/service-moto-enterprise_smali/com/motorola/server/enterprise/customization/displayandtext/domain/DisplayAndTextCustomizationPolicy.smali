.class public Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;
.super Ljava/lang/Object;
.source "DisplayAndTextCustomizationPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DisplayAndTextCustomizationPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDisplayCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;)V
    .registers 5

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mContext:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 39
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    .line 40
    iput-object p4, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mDisplayCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;

    return-void
.end method

.method private isNewValuesSameAsOld(Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;)Z
    .registers 4

    .line 73
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 74
    iget v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDisplaySize:I

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getDisplaySize()I

    move-result v1

    if-ne v0, v1, :cond_28

    iget v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFontSize:I

    .line 75
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getFontSize()I

    move-result v1

    if-ne v0, v1, :cond_28

    iget v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBoldText:I

    .line 76
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getBoldText()I

    move-result v1

    if-ne v0, v1, :cond_28

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mHighContrastText:I

    .line 77
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getHighContrastText()I

    move-result p1

    if-ne p0, p1, :cond_28

    const/4 p0, 0x1

    goto :goto_29

    :cond_28
    const/4 p0, 0x0

    :goto_29
    return p0
.end method


# virtual methods
.method public setPolicy(Landroid/os/Bundle;)V
    .registers 6

    .line 44
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;

    move-result-object p1

    .line 46
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->isNewValuesSameAsOld(Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 47
    sget-object p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->TAG:Ljava/lang/String;

    const-string p1, "User is trying to apply same configuration as before."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 51
    :cond_12
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->isDisplaySizeValid()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 52
    new-instance v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mDisplayCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;

    invoke-direct {v0, v1, v2, v3}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/DisplayCustomization;)V

    .line 53
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getDisplaySize()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetDisplaySize;->execute(I)V

    .line 56
    :cond_2a
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->isFontSizeValid()Z

    move-result v0

    if-eqz v0, :cond_42

    .line 57
    new-instance v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    invoke-direct {v0, v1, v2, v3}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;)V

    .line 58
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getFontSize()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetFontSize;->execute(I)V

    .line 61
    :cond_42
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->isBoldTextValid()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 62
    new-instance v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetBoldText;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    invoke-direct {v0, v1, v2, v3}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetBoldText;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;)V

    .line 63
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getBoldText()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetBoldText;->execute(I)V

    .line 66
    :cond_5a
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->isHighContrastTextValid()Z

    move-result v0

    if-eqz v0, :cond_72

    .line 67
    new-instance v0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/displayandtext/domain/DisplayAndTextCustomizationPolicy;->mTextCustomization:Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/displayandtext/domain/interfaces/TextCustomization;)V

    .line 68
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/models/DisplayAndTextPolicyModel;->getHighContrastText()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/motorola/server/enterprise/customization/displayandtext/domain/usecases/SetHighContrastText;->execute(I)V

    :cond_72
    return-void
.end method
