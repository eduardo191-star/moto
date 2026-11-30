.class public Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;
.super Ljava/lang/Object;
.source "ListenToSoundChangesInteractor.java"


# instance fields
.field private final mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;->mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    return-void
.end method


# virtual methods
.method public registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;)V
    .registers 3

    .line 22
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isPolicyEnable()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/soundandvibration/models/SoundsAndVibPolicyModel;->isAllowUserEditSound()Z

    move-result p1

    if-nez p1, :cond_12

    .line 23
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;->mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->registerToAll()V

    goto :goto_17

    .line 25
    :cond_12
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;->mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->unregisterFromAll()V

    :goto_17
    return-void
.end method

.method public unregisterFromAll()V
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/interactors/ListenToSoundChangesInteractor;->mSoundChangeListener:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->unregisterFromAll()V

    return-void
.end method
