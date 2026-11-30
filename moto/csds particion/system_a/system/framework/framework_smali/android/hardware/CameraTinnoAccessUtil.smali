.class public Landroid/hardware/CameraTinnoAccessUtil;
.super Ljava/lang/Object;
.source "CameraTinnoAccessUtil.java"


# static fields
.field private static final blacklist DEBUG:Z = false

.field private static final blacklist EXTERNAL_CAMERA_HAL_STARTING_ID:I = 0x64

.field private static final blacklist MAX_CAMERA_ONE_WITH_AUX_CAM_COUNT:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "CameraTinnoAccessUtil"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getNumberOfExposedCameras(I)I
    .registers 3
    .param p0, "numberOfCameras"    # I

    .line 55
    invoke-static {}, Landroid/hardware/CameraTinnoAccessUtil;->isAuxCameraSupported()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Landroid/hardware/CameraTinnoAccessUtil;->isAuxCameraExposed()Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x2

    if-le p0, v0, :cond_10

    .line 57
    const/4 p0, 0x2

    .line 59
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tinno getNumberOfExposedCameras() numberOfCameras "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CameraTinnoAccessUtil"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    return p0
.end method

.method public static blacklist getNumberofPhysicalCamera()I
    .registers 5

    .line 70
    const-string/jumbo v0, "ro.camera.physical_num"

    const-string v1, "0xFF"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 72
    .local v0, "physicalcamera_num":Ljava/lang/String;
    const/16 v1, 0xff

    if-eqz v0, :cond_2d

    .line 74
    :try_start_d
    const-string v2, "CameraTinnoAccessUtil"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "tinno getNumberofPhysicalCamera() physicalcamera_num "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_2a
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_2a} :catch_2b

    return v1

    .line 76
    :catch_2b
    move-exception v2

    .line 77
    .local v2, "e":Ljava/lang/NumberFormatException;
    return v1

    .line 80
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :cond_2d
    return v1
.end method

.method private static blacklist isAuxCameraExposed()Z
    .registers 7

    .line 93
    const/4 v0, 0x0

    .line 94
    .local v0, "exposeAuxCamera":Z
    invoke-static {}, Landroid/app/ActivityThread;->currentOpPackageName()Ljava/lang/String;

    move-result-object v1

    .line 95
    .local v1, "packageName":Ljava/lang/String;
    const-string/jumbo v2, "ro.camera.aux.packagelist"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 97
    .local v2, "packageList":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_3c

    .line 99
    new-instance v3, Landroid/text/TextUtils$SimpleStringSplitter;

    const/16 v4, 0x2c

    invoke-direct {v3, v4}, Landroid/text/TextUtils$SimpleStringSplitter;-><init>(C)V

    .line 100
    .local v3, "splitter":Landroid/text/TextUtils$StringSplitter;
    invoke-interface {v3, v2}, Landroid/text/TextUtils$StringSplitter;->setString(Ljava/lang/String;)V

    .line 101
    invoke-interface {v3}, Landroid/text/TextUtils$StringSplitter;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_21
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 104
    .local v5, "str":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3b

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3b

    .line 105
    const/4 v0, 0x1

    .line 106
    goto :goto_3c

    .line 108
    .end local v5    # "str":Ljava/lang/String;
    :cond_3b
    goto :goto_21

    .line 111
    .end local v3    # "splitter":Landroid/text/TextUtils$StringSplitter;
    :cond_3c
    :goto_3c
    return v0
.end method

.method private static blacklist isAuxCameraSupported()Z
    .registers 2

    .line 84
    const-string/jumbo v0, "ro.camera.expose_aux"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 86
    .local v0, "auxProperty":Ljava/lang/String;
    if-eqz v0, :cond_13

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 87
    const/4 v1, 0x1

    return v1

    .line 89
    :cond_13
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist isCameraHiddenFromApp(Ljava/lang/String;)Z
    .registers 6
    .param p0, "id"    # Ljava/lang/String;

    .line 31
    const/4 v0, 0x0

    .line 34
    .local v0, "isHidden":Z
    :try_start_1
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_5} :catch_71

    .line 38
    .local v1, "cameraId":I
    nop

    .line 39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "tinno checking isCameraHiddenFromApp() cameraId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "isAuxCameraSupported "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Landroid/hardware/CameraTinnoAccessUtil;->isAuxCameraSupported()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "isAuxCameraExposed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 40
    invoke-static {}, Landroid/hardware/CameraTinnoAccessUtil;->isAuxCameraExposed()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 39
    const-string v3, "CameraTinnoAccessUtil"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    invoke-static {}, Landroid/hardware/CameraTinnoAccessUtil;->isAuxCameraSupported()Z

    move-result v2

    if-eqz v2, :cond_4f

    const/4 v2, 0x2

    if-lt v1, v2, :cond_4f

    .line 42
    invoke-static {}, Landroid/hardware/CameraTinnoAccessUtil;->isAuxCameraExposed()Z

    move-result v2

    if-nez v2, :cond_4f

    const/16 v2, 0x64

    if-ge v1, v2, :cond_4f

    .line 43
    const/4 v0, 0x1

    .line 44
    :cond_4f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "tinno checking1 isCameraHiddenFromApp() id "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " hidden camera IDs: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    return v0

    .line 35
    .end local v1    # "cameraId":I
    :catch_71
    move-exception v1

    .line 36
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Expected cameraId to be numeric, but it was: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
