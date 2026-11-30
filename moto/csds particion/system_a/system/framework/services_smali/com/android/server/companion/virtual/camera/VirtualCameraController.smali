.class public final Lcom/android/server/companion/virtual/camera/VirtualCameraController;
.super Ljava/lang/Object;
.source "VirtualCameraController.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "VirtualCameraController"

.field private static final VIRTUAL_CAMERA_SERVICE_NAME:Ljava/lang/String; = "virtual_camera"


# instance fields
.field private final mCameraPolicy:I

.field private final mCameras:Ljava/util/Map;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mCameras"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private final mDeviceId:I

.field private final mServiceLock:Ljava/lang/Object;

.field private mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mServiceLock"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(II)V
    .registers 4
    .param p1, "cameraPolicy"    # I
    .param p2, "deviceId"    # I

    .line 67
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;-><init>(Landroid/companion/virtualcamera/IVirtualCameraService;II)V

    .line 68
    return-void
.end method

.method constructor <init>(Landroid/companion/virtualcamera/IVirtualCameraService;II)V
    .registers 5
    .param p1, "virtualCameraService"    # Landroid/companion/virtualcamera/IVirtualCameraService;
    .param p2, "cameraPolicy"    # I
    .param p3, "deviceId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    .line 63
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    .line 73
    iput-object p1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    .line 74
    iput p2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameraPolicy:I

    .line 75
    iput p3, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mDeviceId:I

    .line 76
    return-void
.end method

.method private checkConfigByPolicy(Landroid/companion/virtual/camera/VirtualCameraConfig;)V
    .registers 5
    .param p1, "config"    # Landroid/companion/virtual/camera/VirtualCameraConfig;

    .line 198
    iget v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameraPolicy:I

    if-eqz v0, :cond_2a

    .line 202
    invoke-virtual {p1}, Landroid/companion/virtual/camera/VirtualCameraConfig;->getLensFacing()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->isLensFacingAlreadyPresent(I)Z

    move-result v0

    if-nez v0, :cond_f

    .line 207
    return-void

    .line 203
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only a single virtual camera can be created with lens facing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    invoke-virtual {p1}, Landroid/companion/virtual/camera/VirtualCameraConfig;->getLensFacing()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 199
    :cond_2a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot create virtual camera with DEVICE_POLICY_DEFAULT for POLICY_TYPE_CAMERA"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private connectVirtualCameraService()V
    .registers 6

    .line 234
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 236
    .local v0, "callingId":J
    :try_start_4
    const-string/jumbo v2, "virtual_camera"

    .line 237
    invoke-static {v2}, Landroid/os/ServiceManager;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 238
    .local v2, "virtualCameraBinder":Landroid/os/IBinder;
    if-nez v2, :cond_1c

    .line 239
    const-string v3, "VirtualCameraController"

    const-string v4, "connectVirtualCameraService: Failed to connect to the virtual camera service"

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_14} :catch_1a
    .catchall {:try_start_4 .. :try_end_14} :catchall_18

    .line 248
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 241
    return-void

    .line 248
    .end local v2    # "virtualCameraBinder":Landroid/os/IBinder;
    :catchall_18
    move-exception v2

    goto :goto_32

    .line 245
    :catch_1a
    move-exception v2

    goto :goto_2b

    .line 243
    .restart local v2    # "virtualCameraBinder":Landroid/os/IBinder;
    :cond_1c
    const/4 v3, 0x0

    :try_start_1d
    invoke-interface {v2, p0, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 244
    invoke-static {v2}, Landroid/companion/virtualcamera/IVirtualCameraService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/companion/virtualcamera/IVirtualCameraService;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_26} :catch_1a
    .catchall {:try_start_1d .. :try_end_26} :catchall_18

    .line 248
    .end local v2    # "virtualCameraBinder":Landroid/os/IBinder;
    nop

    :goto_27
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 249
    goto :goto_31

    .line 245
    :goto_2b
    nop

    .line 246
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_2c
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_18

    .line 248
    nop

    .end local v2    # "e":Landroid/os/RemoteException;
    goto :goto_27

    .line 250
    :goto_31
    return-void

    .line 248
    :goto_32
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 249
    throw v2
.end method

.method private connectVirtualCameraServiceIfNeeded()V
    .registers 4

    .line 221
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 223
    :try_start_3
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    if-nez v1, :cond_d

    .line 224
    invoke-direct {p0}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->connectVirtualCameraService()V

    goto :goto_d

    .line 230
    :catchall_b
    move-exception v1

    goto :goto_1b

    .line 227
    :cond_d
    :goto_d
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    if-eqz v1, :cond_13

    .line 230
    monitor-exit v0

    .line 231
    return-void

    .line 228
    :cond_13
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Virtual camera service is not connected."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    throw v1

    .line 230
    .restart local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_b

    throw v1
.end method

.method private isLensFacingAlreadyPresent(I)Z
    .registers 6
    .param p1, "lensFacing"    # I

    .line 210
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    monitor-enter v0

    .line 211
    :try_start_3
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;

    .line 212
    .local v2, "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    invoke-static {v2}, Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;->-$$Nest$fgetmConfig(Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;)Landroid/companion/virtual/camera/VirtualCameraConfig;

    move-result-object v3

    invoke-virtual {v3}, Landroid/companion/virtual/camera/VirtualCameraConfig;->getLensFacing()I

    move-result v3

    if-ne v3, p1, :cond_28

    .line 213
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 216
    .end local v2    # "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    :catchall_26
    move-exception v1

    goto :goto_2d

    .line 212
    .restart local v2    # "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    :cond_28
    nop

    .line 215
    .end local v2    # "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    goto :goto_d

    .line 216
    :cond_2a
    monitor-exit v0

    .line 217
    const/4 v0, 0x0

    return v0

    .line 216
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_26

    throw v1
.end method

.method private registerCameraWithService(Landroid/companion/virtual/camera/VirtualCameraConfig;)Z
    .registers 7
    .param p1, "config"    # Landroid/companion/virtual/camera/VirtualCameraConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 253
    invoke-static {p1}, Lcom/android/server/companion/virtual/camera/VirtualCameraConversionUtil;->getServiceCameraConfiguration(Landroid/companion/virtual/camera/VirtualCameraConfig;)Landroid/companion/virtualcamera/VirtualCameraConfiguration;

    move-result-object v0

    .line 254
    .local v0, "serviceConfiguration":Landroid/companion/virtualcamera/VirtualCameraConfiguration;
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    monitor-enter v1

    .line 255
    :try_start_7
    iget-object v2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    invoke-virtual {p1}, Landroid/companion/virtual/camera/VirtualCameraConfig;->getCallback()Landroid/companion/virtual/camera/IVirtualCameraCallback;

    move-result-object v3

    invoke-interface {v3}, Landroid/companion/virtual/camera/IVirtualCameraCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    iget v4, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mDeviceId:I

    invoke-interface {v2, v3, v0, v4}, Landroid/companion/virtualcamera/IVirtualCameraService;->registerCamera(Landroid/os/IBinder;Landroid/companion/virtualcamera/VirtualCameraConfiguration;I)Z

    move-result v2

    monitor-exit v1

    return v2

    .line 257
    :catchall_19
    move-exception v2

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_19

    throw v2
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 152
    const-string v0, "VirtualCameraController"

    const-string v1, "Virtual camera service died."

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    monitor-enter v0

    .line 154
    const/4 v1, 0x0

    :try_start_b
    iput-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    .line 155
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_1b

    .line 156
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    monitor-enter v1

    .line 157
    :try_start_11
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 158
    monitor-exit v1

    .line 159
    return-void

    .line 158
    :catchall_18
    move-exception v0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_11 .. :try_end_1a} :catchall_18

    throw v0

    .line 155
    :catchall_1b
    move-exception v1

    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method public close()V
    .registers 8

    .line 163
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    monitor-enter v0

    .line 164
    :try_start_3
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_44

    .line 165
    invoke-direct {p0}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->connectVirtualCameraServiceIfNeeded()V

    .line 167
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_40

    .line 168
    :try_start_11
    iget-object v2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;
    :try_end_27
    .catchall {:try_start_11 .. :try_end_27} :catchall_2d

    .line 170
    .local v3, "binder":Landroid/os/IBinder;
    :try_start_27
    iget-object v4, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    invoke-interface {v4, v3}, Landroid/companion/virtualcamera/IVirtualCameraService;->unregisterCamera(Landroid/os/IBinder;)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2c} :catch_2f
    .catchall {:try_start_27 .. :try_end_2c} :catchall_2d

    .line 174
    goto :goto_38

    .line 176
    .end local v3    # "binder":Landroid/os/IBinder;
    :catchall_2d
    move-exception v2

    goto :goto_42

    .line 171
    .restart local v3    # "binder":Landroid/os/IBinder;
    :catch_2f
    move-exception v4

    nop

    .line 172
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_31
    const-string v5, "VirtualCameraController"

    const-string v6, "close(): Camera failed to be removed on camera service."

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    .end local v3    # "binder":Landroid/os/IBinder;
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_38
    goto :goto_1b

    .line 176
    :cond_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_31 .. :try_end_3a} :catchall_2d

    .line 177
    :try_start_3a
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V
    :try_end_3f
    .catchall {:try_start_3a .. :try_end_3f} :catchall_40

    goto :goto_44

    .line 179
    :catchall_40
    move-exception v1

    goto :goto_50

    .line 176
    :goto_42
    :try_start_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_2d

    .end local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    :try_start_43
    throw v2

    .line 179
    .restart local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    :cond_44
    :goto_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_43 .. :try_end_45} :catchall_40

    .line 180
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    monitor-enter v1

    .line 181
    const/4 v0, 0x0

    :try_start_49
    iput-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    .line 182
    monitor-exit v1

    .line 183
    return-void

    .line 182
    :catchall_4d
    move-exception v0

    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_49 .. :try_end_4f} :catchall_4d

    throw v0

    .line 179
    :goto_50
    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_40

    throw v1
.end method

.method public dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 8
    .param p1, "fout"    # Ljava/io/PrintWriter;
    .param p2, "indent"    # Ljava/lang/String;

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "VirtualCameraController:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 189
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    monitor-enter v0

    .line 190
    :try_start_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Registered cameras: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 191
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_77

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;

    .line 192
    .local v2, "descriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " token: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;->-$$Nest$fgetmConfig(Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;)Landroid/companion/virtual/camera/VirtualCameraConfig;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 193
    .end local v2    # "descriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    goto :goto_4d

    .line 194
    :catchall_75
    move-exception v1

    goto :goto_79

    :cond_77
    monitor-exit v0

    .line 195
    return-void

    .line 194
    :goto_79
    monitor-exit v0
    :try_end_7a
    .catchall {:try_start_26 .. :try_end_7a} :catchall_75

    throw v1
.end method

.method public getCameraId(Landroid/companion/virtual/camera/VirtualCameraConfig;)Ljava/lang/String;
    .registers 5
    .param p1, "cameraConfig"    # Landroid/companion/virtual/camera/VirtualCameraConfig;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 139
    invoke-direct {p0}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->connectVirtualCameraServiceIfNeeded()V

    .line 142
    :try_start_3
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_6} :catch_19

    .line 143
    :try_start_6
    iget-object v1, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    invoke-virtual {p1}, Landroid/companion/virtual/camera/VirtualCameraConfig;->getCallback()Landroid/companion/virtual/camera/IVirtualCameraCallback;

    move-result-object v2

    invoke-interface {v2}, Landroid/companion/virtual/camera/IVirtualCameraCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/companion/virtualcamera/IVirtualCameraService;->getCameraId(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 144
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_16

    .end local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .end local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    :try_start_18
    throw v1
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_19} :catch_19

    .line 145
    .restart local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .restart local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    :catch_19
    move-exception v0

    nop

    .line 146
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public registerCamera(Landroid/companion/virtual/camera/VirtualCameraConfig;Landroid/content/AttributionSource;)V
    .registers 7
    .param p1, "cameraConfig"    # Landroid/companion/virtual/camera/VirtualCameraConfig;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "attributionSource"    # Landroid/content/AttributionSource;

    .line 85
    invoke-direct {p0, p1}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->checkConfigByPolicy(Landroid/companion/virtual/camera/VirtualCameraConfig;)V

    .line 87
    invoke-direct {p0}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->connectVirtualCameraServiceIfNeeded()V

    .line 90
    :try_start_6
    invoke-direct {p0, p1}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->registerCameraWithService(Landroid/companion/virtual/camera/VirtualCameraConfig;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 91
    new-instance v0, Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;

    invoke-direct {v0, p0, p1}, Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;-><init>(Lcom/android/server/companion/virtual/camera/VirtualCameraController;Landroid/companion/virtual/camera/VirtualCameraConfig;)V

    .line 93
    .local v0, "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    invoke-virtual {p1}, Landroid/companion/virtual/camera/VirtualCameraConfig;->getCallback()Landroid/companion/virtual/camera/IVirtualCameraCallback;

    move-result-object v1

    invoke-interface {v1}, Landroid/companion/virtual/camera/IVirtualCameraCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 94
    .local v1, "binder":Landroid/os/IBinder;
    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 95
    iget-object v2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    monitor-enter v2
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_20} :catch_2b

    .line 96
    :try_start_20
    iget-object v3, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    monitor-exit v2

    .line 98
    .end local v0    # "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    .end local v1    # "binder":Landroid/os/IBinder;
    nop

    .line 104
    goto :goto_39

    .line 97
    .restart local v0    # "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    .restart local v1    # "binder":Landroid/os/IBinder;
    :catchall_28
    move-exception v3

    monitor-exit v2
    :try_end_2a
    .catchall {:try_start_20 .. :try_end_2a} :catchall_28

    .end local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .end local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    .end local p2    # "attributionSource":Landroid/content/AttributionSource;
    :try_start_2a
    throw v3

    .line 102
    .end local v0    # "cameraDescriptor":Lcom/android/server/companion/virtual/camera/VirtualCameraController$CameraDescriptor;
    .end local v1    # "binder":Landroid/os/IBinder;
    .restart local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .restart local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    .restart local p2    # "attributionSource":Landroid/content/AttributionSource;
    :catch_2b
    move-exception v0

    goto :goto_35

    .line 100
    :cond_2d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Failed to register virtual camera."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .end local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    .end local p2    # "attributionSource":Landroid/content/AttributionSource;
    throw v0
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_35} :catch_2b

    .line 102
    .restart local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .restart local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    .restart local p2    # "attributionSource":Landroid/content/AttributionSource;
    :goto_35
    nop

    .line 103
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 105
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_39
    invoke-static {}, Landroid/companion/virtualdevice/flags/Flags;->metricsCollection()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 106
    const-string/jumbo v0, "virtual_devices.value_virtual_camera_created_count"

    .line 108
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result v1

    .line 106
    invoke-static {v0, v1}, Lcom/android/modules/expresslog/Counter;->logIncrementWithUid(Ljava/lang/String;I)V

    .line 110
    :cond_49
    return-void
.end method

.method public unregisterCamera(Landroid/companion/virtual/camera/VirtualCameraConfig;)V
    .registers 6
    .param p1, "cameraConfig"    # Landroid/companion/virtual/camera/VirtualCameraConfig;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 118
    iget-object v0, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    monitor-enter v0

    .line 119
    :try_start_3
    invoke-virtual {p1}, Landroid/companion/virtual/camera/VirtualCameraConfig;->getCallback()Landroid/companion/virtual/camera/IVirtualCameraCallback;

    move-result-object v1

    invoke-interface {v1}, Landroid/companion/virtual/camera/IVirtualCameraCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 120
    .local v1, "binder":Landroid/os/IBinder;
    iget-object v2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 121
    const-string v2, "VirtualCameraController"

    const-string v3, "Virtual camera was not registered."

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_38

    .line 134
    .end local v1    # "binder":Landroid/os/IBinder;
    :catchall_1b
    move-exception v1

    goto :goto_3a

    .line 123
    .restart local v1    # "binder":Landroid/os/IBinder;
    :cond_1d
    invoke-direct {p0}, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->connectVirtualCameraServiceIfNeeded()V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1b

    .line 126
    :try_start_20
    iget-object v2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mServiceLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_23} :catch_2f
    .catchall {:try_start_20 .. :try_end_23} :catchall_1b

    .line 127
    :try_start_23
    iget-object v3, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mVirtualCameraService:Landroid/companion/virtualcamera/IVirtualCameraService;

    invoke-interface {v3, v1}, Landroid/companion/virtualcamera/IVirtualCameraService;->unregisterCamera(Landroid/os/IBinder;)V

    .line 128
    monitor-exit v2
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_31

    .line 129
    :try_start_29
    iget-object v2, p0, Lcom/android/server/companion/virtual/camera/VirtualCameraController;->mCameras:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f
    .catchall {:try_start_29 .. :try_end_2e} :catchall_1b

    .line 132
    goto :goto_38

    .line 130
    :catch_2f
    move-exception v2

    goto :goto_34

    .line 128
    :catchall_31
    move-exception v3

    :try_start_32
    monitor-exit v2
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    .end local v1    # "binder":Landroid/os/IBinder;
    .end local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .end local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    :try_start_33
    throw v3
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_34} :catch_2f
    .catchall {:try_start_33 .. :try_end_34} :catchall_1b

    .line 130
    .restart local v1    # "binder":Landroid/os/IBinder;
    .restart local p0    # "this":Lcom/android/server/companion/virtual/camera/VirtualCameraController;
    .restart local p1    # "cameraConfig":Landroid/companion/virtual/camera/VirtualCameraConfig;
    :goto_34
    nop

    .line 131
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_35
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 134
    .end local v1    # "binder":Landroid/os/IBinder;
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_38
    monitor-exit v0

    .line 135
    return-void

    .line 134
    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_35 .. :try_end_3b} :catchall_1b

    throw v1
.end method
