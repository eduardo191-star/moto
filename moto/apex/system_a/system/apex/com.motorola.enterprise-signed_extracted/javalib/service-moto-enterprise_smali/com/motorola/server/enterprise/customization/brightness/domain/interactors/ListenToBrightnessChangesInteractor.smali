.class public Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;
.super Ljava/lang/Object;
.source "ListenToBrightnessChangesInteractor.java"


# instance fields
.field private final mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;)V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    return-void
.end method

.method private isAdaptiveEnforced(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x2

    if-ne p1, p0, :cond_5

    const/4 p0, 0x1

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return p0
.end method

.method private shouldObserve(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_8

    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :cond_8
    :goto_8
    return p0
.end method


# virtual methods
.method public registerAndUnregisterAsNeeded(Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;)V
    .registers 3

    .line 20
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->unregisterObserver()V

    .line 22
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->isPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->shouldObserve(I)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 23
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->observeAdaptiveBrightnessChanges()V

    .line 25
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/model/BrightnessModel;->getBrightnessPriority()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->isAdaptiveEnforced(I)Z

    move-result p1

    if-nez p1, :cond_29

    .line 26
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/domain/interactors/ListenToBrightnessChangesInteractor;->mBrightnessObserver:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->observeBrightnessValueChanges()V

    :cond_29
    return-void
.end method
