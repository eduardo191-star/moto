.class public Lcom/android/server/display/color/TnColorDisplayServiceExImpl;
.super Ljava/lang/Object;
.source "TnColorDisplayServiceExImpl.java"

# interfaces
.implements Lcom/android/server/display/color/ITnColorDisplayServiceEx;


# static fields
.field private static final DEFAULT_COLOR_TEMPERATURE:Ljava/lang/String; = "1.0,1.0,1.0"

.field static final MATRIX_IDENTITY:[F

.field public static final TAG:Ljava/lang/String; = "TnColorDisplayServiceExImpl"


# instance fields
.field private mColorDisplayService:Lcom/android/server/display/color/ColorDisplayService;

.field private mColorTemperatureObserver:Landroid/database/ContentObserver;

.field private mContext:Landroid/content/Context;

.field private mDtm:Lcom/android/server/display/color/DisplayTransformManager;

.field private mHandler:Landroid/os/Handler;

.field private mMatrixGeneral:[F

.field private mSavedColorTemperature:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$mreadColorTemperatureFromDB(Lcom/android/server/display/color/TnColorDisplayServiceExImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->readColorTemperatureFromDB()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 47
    const/16 v0, 0x10

    new-array v0, v0, [F

    sput-object v0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->MATRIX_IDENTITY:[F

    .line 50
    sget-object v0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->MATRIX_IDENTITY:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 51
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/display/color/ColorDisplayService;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "colorDisplayService"    # Lcom/android/server/display/color/ColorDisplayService;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    const-string v0, "1.0,1.0,1.0"

    iput-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mSavedColorTemperature:Ljava/lang/String;

    .line 57
    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    .line 64
    iput-object p1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mContext:Landroid/content/Context;

    .line 65
    iput-object p2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mHandler:Landroid/os/Handler;

    .line 66
    iput-object p3, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorDisplayService:Lcom/android/server/display/color/ColorDisplayService;

    .line 67
    return-void
.end method

.method private applyColorTemperature(Ljava/lang/String;)V
    .registers 8
    .param p1, "colorTemperature"    # Ljava/lang/String;

    .line 121
    iget-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorDisplayService:Lcom/android/server/display/color/ColorDisplayService;

    invoke-virtual {v0}, Lcom/android/server/display/color/ColorDisplayService;->resetControllerAnimatorForMoto()V

    .line 122
    iget-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    .line 123
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 124
    .local v0, "colorMatrixs":[Ljava/lang/String;
    array-length v2, v0

    const/4 v3, 0x3

    if-eq v2, v3, :cond_16

    .line 125
    return-void

    .line 128
    :cond_16
    :try_start_16
    iget-object v2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    aget-object v3, v0, v1

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    aput v3, v2, v1

    .line 129
    iget-object v1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    const/4 v2, 0x1

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/4 v3, 0x5

    aput v2, v1, v3

    .line 130
    iget-object v1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    const/4 v2, 0x2

    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/16 v3, 0xa

    aput v2, v1, v3
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_39} :catch_3a

    .line 133
    goto :goto_3f

    .line 131
    :catch_3a
    move-exception v1

    .line 132
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->MATRIX_IDENTITY:[F

    iput-object v2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    .line 134
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_3f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ColorTemp] applyColorTemperature mMatrixGeneral ="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    invoke-static {v2}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnColorDisplayServiceExImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mDtm:Lcom/android/server/display/color/DisplayTransformManager;

    iget-object v2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorDisplayService:Lcom/android/server/display/color/ColorDisplayService;

    invoke-virtual {v2}, Lcom/android/server/display/color/ColorDisplayService;->getColorModeInternalForMoto()I

    move-result v2

    iget-object v3, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    iget-object v4, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorDisplayService:Lcom/android/server/display/color/ColorDisplayService;

    iget-object v5, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorDisplayService:Lcom/android/server/display/color/ColorDisplayService;

    .line 136
    invoke-virtual {v5}, Lcom/android/server/display/color/ColorDisplayService;->getColorModeInternalForMoto()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/display/color/ColorDisplayService;->getCompositionColorSpaceForMoto(I)I

    move-result v4

    .line 135
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/display/color/DisplayTransformManager;->setColorMode(I[FI)Z

    .line 138
    return-void
.end method

.method private readColorTemperatureFromDB()V
    .registers 5

    .line 142
    :try_start_0
    iget-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "moto_custom_color_temperature"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 144
    .local v0, "colorTemperature":Ljava/lang/String;
    const-string v1, "TnColorDisplayServiceExImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[ColorTemp] readColorTemperatureFromDB with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mSavedColorTemperature ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mSavedColorTemperature:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    if-eqz v0, :cond_3f

    iget-object v1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mSavedColorTemperature:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3f

    .line 146
    invoke-direct {p0, v0}, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->applyColorTemperature(Ljava/lang/String;)V

    .line 147
    iput-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mSavedColorTemperature:Ljava/lang/String;
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3f} :catch_40

    .line 152
    .end local v0    # "colorTemperature":Ljava/lang/String;
    :cond_3f
    goto :goto_48

    .line 149
    :catch_40
    move-exception v0

    .line 150
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 151
    const-string v1, "1.0,1.0,1.0"

    iput-object v1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mSavedColorTemperature:Ljava/lang/String;

    .line 153
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_48
    return-void
.end method

.method private updatePQState()V
    .registers 2

    .line 96
    iget-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorDisplayService:Lcom/android/server/display/color/ColorDisplayService;

    invoke-virtual {v0}, Lcom/android/server/display/color/ColorDisplayService;->getColorModeInternalForMoto()I

    move-result v0

    .line 97
    .local v0, "colormode":I
    invoke-virtual {p0, v0}, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->updateMtkPQState(I)V

    .line 98
    return-void
.end method


# virtual methods
.method public getMatrixForMoto()[F
    .registers 4

    .line 114
    const-string v0, "1.0,1.0,1.0"

    iget-object v1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mSavedColorTemperature:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mMatrixGeneral:[F

    goto :goto_f

    :cond_d
    sget-object v0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->MATRIX_IDENTITY:[F

    .line 115
    .local v0, "matrix":[F
    :goto_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ColorTemp] getMatrixForMoto matrix = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnColorDisplayServiceExImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    return-object v0
.end method

.method public initContentObserver(Landroid/content/Context;Lcom/android/server/display/color/DisplayTransformManager;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "dtm"    # Lcom/android/server/display/color/DisplayTransformManager;

    .line 70
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_COLORS:Z

    if-eqz v0, :cond_2a

    .line 71
    iput-object p2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mDtm:Lcom/android/server/display/color/DisplayTransformManager;

    .line 72
    const-string v0, "TnColorDisplayServiceExImpl"

    const-string v1, "[ColorTemp] Settings.Global.MOTO_CUSTOM_COLOR_TEMPERATURE"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 74
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    new-instance v1, Lcom/android/server/display/color/TnColorDisplayServiceExImpl$1;

    iget-object v2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v2}, Lcom/android/server/display/color/TnColorDisplayServiceExImpl$1;-><init>(Lcom/android/server/display/color/TnColorDisplayServiceExImpl;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorTemperatureObserver:Landroid/database/ContentObserver;

    .line 81
    nop

    .line 82
    const-string v1, "moto_custom_color_temperature"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->mColorTemperatureObserver:Landroid/database/ContentObserver;

    .line 81
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 86
    invoke-direct {p0}, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->readColorTemperatureFromDB()V

    .line 92
    .end local v0    # "contentResolver":Landroid/content/ContentResolver;
    :cond_2a
    return-void
.end method

.method public updateMtkPQState(I)V
    .registers 4
    .param p1, "colormode"    # I

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ColorTemp] updateMtkPQState colormode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnColorDisplayServiceExImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    invoke-static {}, Lcom/mediatek/pq/PictureQuality;->getGammaIndexRange()Lcom/mediatek/pq/PictureQuality$Range;

    move-result-object v0

    iget v0, v0, Lcom/mediatek/pq/PictureQuality$Range;->defaultValue:I

    invoke-static {v0}, Lcom/mediatek/pq/PictureQuality;->setGammaIndex(I)V

    .line 103
    const/4 v0, 0x1

    if-nez p1, :cond_29

    .line 104
    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/mediatek/pq/PictureQuality;->setPictureMode(II)Z

    goto :goto_2f

    .line 105
    :cond_29
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2f

    .line 106
    invoke-static {v0, v0}, Lcom/mediatek/pq/PictureQuality;->setPictureMode(II)Z

    .line 108
    :cond_2f
    :goto_2f
    return-void
.end method
