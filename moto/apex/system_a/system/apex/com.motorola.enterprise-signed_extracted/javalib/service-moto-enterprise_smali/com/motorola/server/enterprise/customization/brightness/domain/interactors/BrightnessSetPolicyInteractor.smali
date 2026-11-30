.class public Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;
.super Ljava/lang/Object;
.source "BrightnessSetPolicyInteractor.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "BrightnessSetPolicyInteractor"


# instance fields
.field private mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

.field private final mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

.field private final mListenToBrightnessChangeInteractor:Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mPolicyChangeNotifier:Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;)V
    .registers 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 36
    new-instance p2, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    .line 37
    new-instance p2, Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;

    invoke-direct {p2, p1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mPolicyChangeNotifier:Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;

    .line 38
    new-instance p1, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;

    invoke-direct {p1, p3}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;-><init>(Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mListenToBrightnessChangeInteractor:Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;

    return-void
.end method

.method private enforce()V
    .registers 3

    .line 68
    sget-object v0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Policy enabled, enforcing..."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->setBrightness()V

    .line 70
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->savePolicyData()V

    return-void
.end method

.method private isDataInvalid()Z
    .registers 4

    .line 116
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 117
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1a

    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    .line 119
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2d

    :cond_1a
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    .line 121
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result v0

    if-lt v0, v1, :cond_2c

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    .line 122
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result p0

    const/16 v0, 0x64

    if-le p0, v0, :cond_2d

    :cond_2c
    return v1

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method private release()V
    .registers 3

    .line 63
    sget-object v0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Policy disabled, releasing..."

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->erasePolicyData()V

    return-void
.end method

.method private savePolicyData()V
    .registers 3

    .line 99
    sget-object v0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Saving sound and vibration data... "

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 101
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled()Z

    move-result v1

    iput-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessState:Z

    .line 102
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result v1

    iput v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessPriority:I

    .line 103
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result v1

    iput v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessLevel:I

    .line 104
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setBrightness()V
    .registers 5

    .line 75
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2a

    const/4 v3, 0x2

    if-eq v0, v3, :cond_24

    const/4 v2, 0x3

    if-eq v0, v2, :cond_18

    .line 94
    sget-object p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v0, "the brightness priority selected is unavailable."

    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_35

    .line 88
    :cond_18
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    .line 89
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result p0

    .line 88
    invoke-virtual {v0, p0, v1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessUserDefined(II)V

    goto :goto_35

    .line 83
    :cond_24
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    invoke-virtual {p0, v2}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessAutomatic(I)V

    goto :goto_35

    .line 77
    :cond_2a
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessSettings:Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    .line 78
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessLevel()I

    move-result p0

    .line 77
    invoke-virtual {v0, p0, v1}, Lcom/motorola/server/enterprise/customization/brightness/gateway/BrightnessSettings;->setBrightnessManual(II)V

    :goto_35
    return-void
.end method


# virtual methods
.method public erasePolicyData()V
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    const/4 v1, 0x0

    .line 109
    iput-boolean v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessState:Z

    const/4 v1, -0x1

    .line 110
    iput v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessPriority:I

    .line 111
    iput v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBrightnessLevel:I

    .line 112
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method public setPolicy(Landroid/os/Bundle;)V
    .registers 4

    .line 43
    sget-object v0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Set() ->  setting brightness policy"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    invoke-static {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->from(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    .line 46
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->isDataInvalid()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 47
    const-string p0, "Data invalid."

    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 52
    :cond_19
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled()Z

    move-result p1

    if-eqz p1, :cond_25

    .line 53
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->enforce()V

    goto :goto_28

    .line 55
    :cond_25
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->release()V

    .line 58
    :goto_28
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mListenToBrightnessChangeInteractor:Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;

    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {p1, v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;)V

    .line 59
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mPolicyChangeNotifier:Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/BrightnessSetPolicyInteractor;->mBrightnessModel:Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;

    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/brightness/gateway/PolicyChangeNotifier;->notifyChange(Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;)V

    return-void
.end method
