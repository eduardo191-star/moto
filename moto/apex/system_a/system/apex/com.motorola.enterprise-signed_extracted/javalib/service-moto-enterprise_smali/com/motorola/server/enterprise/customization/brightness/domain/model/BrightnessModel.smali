.class public Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;
.super Ljava/lang/Object;
.source "BrightnessModel.java"


# instance fields
.field private brightnessLevel:I

.field private brightnessPriority:I

.field private isPolicyEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;
    .registers 3

    .line 30
    new-instance v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;-><init>()V

    .line 31
    const-string v1, "1"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled:Z

    .line 33
    const-string v1, "2"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->brightnessPriority:I

    .line 35
    const-string v1, "3"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->brightnessLevel:I

    return-object v0
.end method

.method public static from(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;
    .registers 3

    .line 21
    new-instance v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;-><init>()V

    .line 22
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    iget-boolean v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessState:Z

    iput-boolean v1, v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled:Z

    .line 23
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v1

    iget v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessPriority:I

    iput v1, v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->brightnessPriority:I

    .line 24
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessLevel:I

    iput p0, v0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->brightnessLevel:I

    return-object v0
.end method


# virtual methods
.method public getBrightnessLevel()I
    .registers 1

    .line 50
    iget p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->brightnessLevel:I

    return p0
.end method

.method public getBrightnessPriority()I
    .registers 1

    .line 46
    iget p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->brightnessPriority:I

    return p0
.end method

.method public isPolicyEnabled()Z
    .registers 1

    .line 42
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled:Z

    return p0
.end method
