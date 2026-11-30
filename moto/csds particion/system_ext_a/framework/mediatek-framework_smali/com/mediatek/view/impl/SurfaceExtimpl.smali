.class public Lcom/mediatek/view/impl/SurfaceExtimpl;
.super Lcom/mediatek/view/SurfaceExt;
.source "SurfaceExtimpl.java"


# static fields
.field private static final blacklist APP_RESOLUTION_TUNING_AI_ENABLE:Z

.field private static final blacklist ENABLE_RESOLUTION_TUNING:I

.field private static final blacklist ENABLE_WHITE_LIST:Z

.field private static final blacklist TAG:Ljava/lang/String; = "SurfaceExt"

.field private static final blacklist WHITE_LIST:[Ljava/lang/String;

.field private static blacklist mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;


# instance fields
.field private blacklist mIsContainPackageName:Z

.field private blacklist mIsScaledByGameMode:Z

.field private blacklist mPackageName:Ljava/lang/String;

.field private blacklist mXScaleValue:F

.field private blacklist mYScaleValue:F


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 18
    const-string v0, "debug.enable.whitelist"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->ENABLE_WHITE_LIST:Z

    .line 20
    const-string v0, "ro.vendor.app_resolution_tuner"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->ENABLE_RESOLUTION_TUNING:I

    .line 22
    new-array v0, v1, [Ljava/lang/String;

    sput-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->WHITE_LIST:[Ljava/lang/String;

    .line 28
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    .line 29
    nop

    .line 30
    const-string v0, "ro.vendor.game_aisr_enable"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 29
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->APP_RESOLUTION_TUNING_AI_ENABLE:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Lcom/mediatek/view/SurfaceExt;-><init>()V

    .line 24
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mIsContainPackageName:Z

    .line 25
    iput-boolean v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mIsScaledByGameMode:Z

    .line 26
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mXScaleValue:F

    .line 27
    iput v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mYScaleValue:F

    .line 33
    return-void
.end method

.method private blacklist getCallerProcessName()Ljava/lang/String;
    .registers 6

    .line 101
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 102
    .local v0, "binderuid":I
    const-string v1, "package"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/content/pm/IPackageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/pm/IPackageManager;

    move-result-object v1

    .line 103
    .local v1, "pm":Landroid/content/pm/IPackageManager;
    if-eqz v1, :cond_2e

    .line 105
    :try_start_10
    invoke-interface {v1, v0}, Landroid/content/pm/IPackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v2
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_14} :catch_15

    .line 107
    .local v2, "callingApp":Ljava/lang/String;
    return-object v2

    .line 108
    .end local v2    # "callingApp":Ljava/lang/String;
    :catch_15
    move-exception v2

    .line 109
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCallerProcessName exception :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SurfaceExt"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_2e
    const/4 v2, 0x0

    return-object v2
.end method

.method private blacklist getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;
    .registers 2

    .line 95
    invoke-static {}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getInstance()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v0

    .line 96
    .local v0, "applist":Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;
    invoke-virtual {v0}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->loadTunerAppList()Ljava/util/ArrayList;

    .line 97
    return-object v0
.end method


# virtual methods
.method public blacklist getXScale()F
    .registers 2

    .line 86
    iget v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mXScaleValue:F

    return v0
.end method

.method public blacklist getYScale()F
    .registers 2

    .line 91
    iget v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mYScaleValue:F

    return v0
.end method

.method public blacklist initResolutionTunner()V
    .registers 4

    .line 55
    sget v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->ENABLE_RESOLUTION_TUNING:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a4

    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    if-nez v0, :cond_a4

    .line 56
    invoke-direct {p0}, Lcom/mediatek/view/impl/SurfaceExtimpl;->getCallerProcessName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    .line 57
    invoke-direct {p0}, Lcom/mediatek/view/impl/SurfaceExtimpl;->getTunerList()Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    move-result-object v0

    sput-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    .line 58
    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    iget-object v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->isScaledBySurfaceView(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mIsContainPackageName:Z

    .line 59
    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    iget-object v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->isScaledByGameMode(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mIsScaledByGameMode:Z

    .line 60
    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    iget-object v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleWidth(Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_58

    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    iget-object v2, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleHeight(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_43

    goto :goto_58

    .line 64
    :cond_43
    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    iget-object v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleWidth(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mXScaleValue:F

    .line 65
    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    iget-object v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleHeight(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mYScaleValue:F

    goto :goto_66

    .line 61
    :cond_58
    :goto_58
    sget-object v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mApplist:Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;

    iget-object v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mediatek/appresolutiontuner/ResolutionTunerAppList;->getScaleValue(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mXScaleValue:F

    .line 62
    iget v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mXScaleValue:F

    iput v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mYScaleValue:F

    .line 67
    :goto_66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initResolutionTunner, mPackageName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mContainPackageName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mIsContainPackageName:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mXScaleValue:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mXScaleValue:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",mYScaleValue:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mYScaleValue:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SurfaceExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :cond_a4
    return-void
.end method

.method public blacklist isInWhiteList()Z
    .registers 8

    .line 37
    sget-boolean v0, Lcom/mediatek/view/impl/SurfaceExtimpl;->ENABLE_WHITE_LIST:Z

    if-eqz v0, :cond_6

    .line 38
    const/4 v0, 0x1

    return v0

    .line 40
    :cond_6
    const/4 v0, 0x0

    .line 41
    .local v0, "isContained":Z
    invoke-direct {p0}, Lcom/mediatek/view/impl/SurfaceExtimpl;->getCallerProcessName()Ljava/lang/String;

    move-result-object v1

    .line 42
    .local v1, "packageName":Ljava/lang/String;
    sget-object v2, Lcom/mediatek/view/impl/SurfaceExtimpl;->WHITE_LIST:[Ljava/lang/String;

    if-eqz v2, :cond_24

    if-eqz v1, :cond_24

    .line 43
    sget-object v2, Lcom/mediatek/view/impl/SurfaceExtimpl;->WHITE_LIST:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_15
    if-ge v4, v3, :cond_24

    aget-object v5, v2, v4

    .line 44
    .local v5, "item":Ljava/lang/String;
    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_21

    .line 45
    const/4 v0, 0x1

    .line 46
    goto :goto_24

    .line 43
    .end local v5    # "item":Ljava/lang/String;
    :cond_21
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    .line 50
    :cond_24
    :goto_24
    return v0
.end method

.method public blacklist isResolutionTuningPackage()Z
    .registers 2

    .line 76
    iget-boolean v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mIsContainPackageName:Z

    return v0
.end method

.method public blacklist isScaledByGameMode()Z
    .registers 2

    .line 81
    iget-boolean v0, p0, Lcom/mediatek/view/impl/SurfaceExtimpl;->mIsScaledByGameMode:Z

    return v0
.end method
