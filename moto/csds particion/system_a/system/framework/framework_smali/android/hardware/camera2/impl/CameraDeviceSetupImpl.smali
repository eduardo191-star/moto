.class public Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
.super Landroid/hardware/camera2/CameraDevice$CameraDeviceSetup;
.source "CameraDeviceSetupImpl.java"


# instance fields
.field private final blacklist mCameraId:Ljava/lang/String;

.field private final blacklist mCameraManager:Landroid/hardware/camera2/CameraManager;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mInterfaceLock:Ljava/lang/Object;

.field private final blacklist mTargetSdkVersion:I


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Landroid/hardware/camera2/CameraManager;Landroid/content/Context;)V
    .registers 5
    .param p1, "cameraId"    # Ljava/lang/String;
    .param p2, "cameraManager"    # Landroid/hardware/camera2/CameraManager;
    .param p3, "context"    # Landroid/content/Context;

    .line 51
    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$CameraDeviceSetup;-><init>()V

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mInterfaceLock:Ljava/lang/Object;

    .line 52
    iput-object p1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    .line 53
    iput-object p2, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 54
    iput-object p3, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 55
    invoke-virtual {p3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    iput v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mTargetSdkVersion:I

    .line 56
    return-void
.end method

.method public static blacklist isCameraDeviceSetupSupported(Landroid/hardware/camera2/CameraCharacteristics;)Z
    .registers 5
    .param p0, "chars"    # Landroid/hardware/camera2/CameraCharacteristics;

    .line 201
    invoke-static {}, Lcom/android/internal/camera/flags/Flags;->featureCombinationQuery()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 202
    return v1

    .line 205
    :cond_8
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SESSION_CONFIGURATION_QUERY_VERSION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 207
    .local v0, "queryVersion":Ljava/lang/Integer;
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x22

    if-le v2, v3, :cond_1b

    const/4 v1, 0x1

    :cond_1b
    return v1
.end method


# virtual methods
.method public whitelist createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;
    .registers 12
    .param p1, "templateType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 63
    :try_start_3
    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->isCameraServiceDisabled()Z

    move-result v1

    if-nez v1, :cond_4f

    .line 67
    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraService()Landroid/hardware/ICameraService;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_57

    .line 68
    .local v1, "cameraService":Landroid/hardware/ICameraService;
    if-eqz v1, :cond_46

    .line 74
    :try_start_13
    iget-object v2, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    iget-object v3, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 75
    invoke-virtual {v3}, Landroid/content/Context;->getDeviceId()I

    move-result v3

    iget-object v4, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v5, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 76
    invoke-virtual {v4, v5}, Landroid/hardware/camera2/CameraManager;->getDevicePolicyFromContext(Landroid/content/Context;)I

    move-result v4

    .line 74
    invoke-interface {v1, v2, p1, v3, v4}, Landroid/hardware/ICameraService;->createDefaultRequest(Ljava/lang/String;III)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object v2

    .line 77
    .local v2, "defaultRequest":Landroid/hardware/camera2/impl/CameraMetadataNative;
    iget v3, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mTargetSdkVersion:I

    invoke-static {v2, v3, p1}, Landroid/hardware/camera2/impl/CameraDeviceImpl;->disableZslIfNeeded(Landroid/hardware/camera2/impl/CameraMetadataNative;II)V

    .line 80
    new-instance v9, Landroid/hardware/camera2/CaptureRequest$Builder;

    iget-object v7, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    move-object v3, v9

    move-object v4, v2

    invoke-direct/range {v3 .. v8}, Landroid/hardware/camera2/CaptureRequest$Builder;-><init>(Landroid/hardware/camera2/impl/CameraMetadataNative;ZILjava/lang/String;Ljava/util/Set;)V
    :try_end_38
    .catch Landroid/os/ServiceSpecificException; {:try_start_13 .. :try_end_38} :catch_40
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_38} :catch_3a
    .catchall {:try_start_13 .. :try_end_38} :catchall_57

    :try_start_38
    monitor-exit v0

    return-object v9

    .line 86
    .end local v2    # "defaultRequest":Landroid/hardware/camera2/impl/CameraMetadataNative;
    :catch_3a
    move-exception v2

    .line 87
    .local v2, "e":Landroid/os/RemoteException;
    invoke-static {v2}, Landroid/hardware/camera2/utils/ExceptionUtils;->throwAsPublicException(Landroid/os/RemoteException;)Landroid/hardware/camera2/CameraAccessException;

    move-result-object v3

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "templateType":I
    throw v3

    .line 84
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "templateType":I
    :catch_40
    move-exception v2

    .line 85
    .local v2, "e":Landroid/os/ServiceSpecificException;
    invoke-static {v2}, Landroid/hardware/camera2/utils/ExceptionUtils;->throwAsPublicException(Landroid/os/ServiceSpecificException;)Landroid/hardware/camera2/CameraAccessException;

    move-result-object v3

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "templateType":I
    throw v3

    .line 69
    .end local v2    # "e":Landroid/os/ServiceSpecificException;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "templateType":I
    :cond_46
    new-instance v2, Landroid/hardware/camera2/CameraAccessException;

    const-string v3, "Camera service is currently unavailable."

    const/4 v4, 0x2

    invoke-direct {v2, v4, v3}, Landroid/hardware/camera2/CameraAccessException;-><init>(ILjava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "templateType":I
    throw v2

    .line 64
    .end local v1    # "cameraService":Landroid/hardware/ICameraService;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "templateType":I
    :cond_4f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "No cameras available on device"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "templateType":I
    throw v1

    .line 89
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "templateType":I
    :catchall_57
    move-exception v1

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_38 .. :try_end_59} :catchall_57

    throw v1
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 179
    instance-of v0, p1, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;

    if-eqz v0, :cond_10

    move-object v0, p1

    check-cast v0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;

    .line 180
    .local v0, "other":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    iget-object v2, v0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 182
    .end local v0    # "other":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getId()Ljava/lang/String;
    .registers 2

    .line 169
    iget-object v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getSessionCharacteristics(Landroid/hardware/camera2/params/SessionConfiguration;)Landroid/hardware/camera2/CameraCharacteristics;
    .registers 12
    .param p1, "sessionConfig"    # Landroid/hardware/camera2/params/SessionConfiguration;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 124
    :try_start_3
    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->isCameraServiceDisabled()Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_66

    .line 129
    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraService()Landroid/hardware/ICameraService;

    move-result-object v1
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_6e

    .line 130
    .local v1, "cameraService":Landroid/hardware/ICameraService;
    if-eqz v1, :cond_5e

    .line 136
    :try_start_14
    iget-object v4, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    iget v5, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mTargetSdkVersion:I

    iget-object v2, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 138
    invoke-static {v2}, Landroid/hardware/camera2/CameraManager;->getRotationOverride(Landroid/content/Context;)I

    move-result v6

    iget-object v2, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 140
    invoke-virtual {v2}, Landroid/content/Context;->getDeviceId()I

    move-result v8

    iget-object v2, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v3, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 141
    invoke-virtual {v2, v3}, Landroid/hardware/camera2/CameraManager;->getDevicePolicyFromContext(Landroid/content/Context;)I

    move-result v9

    .line 136
    move-object v3, v1

    move-object v7, p1

    invoke-interface/range {v3 .. v9}, Landroid/hardware/ICameraService;->getSessionCharacteristics(Ljava/lang/String;IILandroid/hardware/camera2/params/SessionConfiguration;II)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object v2

    .line 143
    .local v2, "metadata":Landroid/hardware/camera2/impl/CameraMetadataNative;
    iget-object v3, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v4, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    invoke-virtual {v3, v4, v2, v1}, Landroid/hardware/camera2/CameraManager;->prepareCameraCharacteristics(Ljava/lang/String;Landroid/hardware/camera2/impl/CameraMetadataNative;Landroid/hardware/ICameraService;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v3
    :try_end_3a
    .catch Landroid/os/ServiceSpecificException; {:try_start_14 .. :try_end_3a} :catch_42
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_3a} :catch_3c
    .catchall {:try_start_14 .. :try_end_3a} :catchall_6e

    :try_start_3a
    monitor-exit v0

    return-object v3

    .line 154
    .end local v2    # "metadata":Landroid/hardware/camera2/impl/CameraMetadataNative;
    :catch_3c
    move-exception v2

    .line 155
    .local v2, "e":Landroid/os/RemoteException;
    invoke-static {v2}, Landroid/hardware/camera2/utils/ExceptionUtils;->throwAsPublicException(Landroid/os/RemoteException;)Landroid/hardware/camera2/CameraAccessException;

    move-result-object v3

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v3

    .line 145
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    :catch_42
    move-exception v2

    .line 146
    .local v2, "e":Landroid/os/ServiceSpecificException;
    iget v3, v2, Landroid/os/ServiceSpecificException;->errorCode:I

    sparse-switch v3, :sswitch_data_72

    .line 152
    invoke-static {v2}, Landroid/hardware/camera2/utils/ExceptionUtils;->throwAsPublicException(Landroid/os/ServiceSpecificException;)Landroid/hardware/camera2/CameraAccessException;

    move-result-object v3

    goto :goto_5d

    .line 148
    :sswitch_4d
    new-instance v3, Ljava/lang/UnsupportedOperationException;

    const-string v4, "Session Characteristics Query not supported by device."

    invoke-direct {v3, v4}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v3

    .line 151
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    :sswitch_55
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Invalid Session Configuration"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v3

    .line 152
    :goto_5d
    throw v3

    .line 131
    .end local v2    # "e":Landroid/os/ServiceSpecificException;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    :cond_5e
    new-instance v3, Landroid/hardware/camera2/CameraAccessException;

    const-string v4, "Camera service is currently unavailable"

    invoke-direct {v3, v2, v4}, Landroid/hardware/camera2/CameraAccessException;-><init>(ILjava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v3

    .line 125
    .end local v1    # "cameraService":Landroid/hardware/ICameraService;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    :cond_66
    new-instance v1, Landroid/hardware/camera2/CameraAccessException;

    const-string v3, "Camera service is currently disabled"

    invoke-direct {v1, v2, v3}, Landroid/hardware/camera2/CameraAccessException;-><init>(ILjava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v1

    .line 157
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "sessionConfig":Landroid/hardware/camera2/params/SessionConfiguration;
    :catchall_6e
    move-exception v1

    monitor-exit v0
    :try_end_70
    .catchall {:try_start_3a .. :try_end_70} :catchall_6e

    throw v1

    nop

    :sswitch_data_72
    .sparse-switch
        0x3 -> :sswitch_55
        0xa -> :sswitch_4d
    .end sparse-switch
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 174
    iget-object v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public whitelist isSessionConfigurationSupported(Landroid/hardware/camera2/params/SessionConfiguration;)Z
    .registers 10
    .param p1, "config"    # Landroid/hardware/camera2/params/SessionConfiguration;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 95
    iget-object v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mInterfaceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 96
    :try_start_3
    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->isCameraServiceDisabled()Z

    move-result v1

    if-nez v1, :cond_42

    .line 100
    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraService()Landroid/hardware/ICameraService;

    move-result-object v1
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_4a

    .line 101
    .local v1, "cameraService":Landroid/hardware/ICameraService;
    if-eqz v1, :cond_39

    .line 107
    :try_start_13
    iget-object v3, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    iget v4, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mTargetSdkVersion:I

    iget-object v2, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 109
    invoke-virtual {v2}, Landroid/content/Context;->getDeviceId()I

    move-result v6

    iget-object v2, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v5, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mContext:Landroid/content/Context;

    .line 110
    invoke-virtual {v2, v5}, Landroid/hardware/camera2/CameraManager;->getDevicePolicyFromContext(Landroid/content/Context;)I

    move-result v7

    .line 107
    move-object v2, v1

    move-object v5, p1

    invoke-interface/range {v2 .. v7}, Landroid/hardware/ICameraService;->isSessionConfigurationWithParametersSupported(Ljava/lang/String;ILandroid/hardware/camera2/params/SessionConfiguration;II)Z

    move-result v2
    :try_end_2b
    .catch Landroid/os/ServiceSpecificException; {:try_start_13 .. :try_end_2b} :catch_33
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_2b} :catch_2d
    .catchall {:try_start_13 .. :try_end_2b} :catchall_4a

    :try_start_2b
    monitor-exit v0

    return v2

    .line 113
    :catch_2d
    move-exception v2

    .line 114
    .local v2, "e":Landroid/os/RemoteException;
    invoke-static {v2}, Landroid/hardware/camera2/utils/ExceptionUtils;->throwAsPublicException(Landroid/os/RemoteException;)Landroid/hardware/camera2/CameraAccessException;

    move-result-object v3

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v3

    .line 111
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    :catch_33
    move-exception v2

    .line 112
    .local v2, "e":Landroid/os/ServiceSpecificException;
    invoke-static {v2}, Landroid/hardware/camera2/utils/ExceptionUtils;->throwAsPublicException(Landroid/os/ServiceSpecificException;)Landroid/hardware/camera2/CameraAccessException;

    move-result-object v3

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v3

    .line 102
    .end local v2    # "e":Landroid/os/ServiceSpecificException;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    :cond_39
    new-instance v2, Landroid/hardware/camera2/CameraAccessException;

    const-string v3, "Camera service is currently unavailable."

    const/4 v4, 0x2

    invoke-direct {v2, v4, v3}, Landroid/hardware/camera2/CameraAccessException;-><init>(ILjava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v2

    .line 97
    .end local v1    # "cameraService":Landroid/hardware/ICameraService;
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    :cond_42
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "No cameras available on device"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .end local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    throw v1

    .line 116
    .restart local p0    # "this":Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;
    .restart local p1    # "config":Landroid/hardware/camera2/params/SessionConfiguration;
    :catchall_4a
    move-exception v1

    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_2b .. :try_end_4c} :catchall_4a

    throw v1
.end method

.method public whitelist openCamera(Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraDevice$StateCallback;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/hardware/camera2/CameraDevice$StateCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    .line 163
    iget-object v0, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraDevice$StateCallback;)V

    .line 164
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CameraDeviceSetup(cameraId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/hardware/camera2/impl/CameraDeviceSetupImpl;->mCameraId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\')"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
