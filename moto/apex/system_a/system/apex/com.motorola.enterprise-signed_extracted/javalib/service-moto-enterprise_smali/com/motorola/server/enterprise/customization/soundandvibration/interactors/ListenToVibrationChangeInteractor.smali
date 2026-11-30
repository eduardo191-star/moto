.class public Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;
.super Ljava/lang/Object;
.source "ListenToVibrationChangeInteractor.java"


# instance fields
.field private final mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;->mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    return-void
.end method


# virtual methods
.method public registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V
    .registers 3

    .line 23
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditVibration()Z

    move-result p1

    if-nez p1, :cond_12

    .line 24
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;->mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->registerToAll()V

    goto :goto_17

    .line 26
    :cond_12
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;->mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->unregisterFromAll()V

    :goto_17
    return-void
.end method

.method public unregisterFromAll()V
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToVibrationChangeInteractor;->mVibrationChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->unregisterFromAll()V

    return-void
.end method
