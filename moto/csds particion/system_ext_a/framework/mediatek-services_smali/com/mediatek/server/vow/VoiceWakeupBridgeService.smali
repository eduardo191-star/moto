.class public Lcom/mediatek/server/vow/VoiceWakeupBridgeService;
.super Lcom/android/server/SystemService;
.source "VoiceWakeupBridgeService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;
    }
.end annotation


# static fields
.field private static final BINDER_TAG:Ljava/lang/String; = "vow_bridge"

.field private static final TAG:Ljava/lang/String; = "VoiceWakeupBridgeService"


# instance fields
.field private mBinder:Landroid/os/IBinder;

.field private final mContext:Landroid/content/Context;

.field private final mServiceStub:Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;

.field private mSoundTriggerInternalSession:Lcom/android/server/SoundTriggerInternal$Session;


# direct methods
.method static bridge synthetic -$$Nest$fgetmSoundTriggerInternalSession(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)Lcom/android/server/SoundTriggerInternal$Session;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mSoundTriggerInternalSession:Lcom/android/server/SoundTriggerInternal$Session;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 93
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 94
    iput-object p1, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mContext:Landroid/content/Context;

    .line 95
    new-instance v0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;

    invoke-direct {v0, p0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;-><init>(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)V

    iput-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mServiceStub:Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;

    .line 96
    return-void
.end method


# virtual methods
.method public enforceCallingPermission()V
    .registers 6

    .line 208
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    if-ne v0, v1, :cond_b

    .line 209
    return-void

    .line 211
    :cond_b
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mContext:Landroid/content/Context;

    .line 212
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 211
    const-string v3, "android.permission.MANAGE_SOUND_TRIGGER"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 213
    return-void
.end method

.method public onBootPhase(I)V
    .registers 10
    .param p1, "phase"    # I

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onBootPhase: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VoiceWakeupBridgeService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    const/16 v0, 0x258

    if-ne v0, p1, :cond_d8

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBootPhase: mServiceStub:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mServiceStub:Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    :try_start_34
    const-class v0, Lcom/android/server/SoundTriggerInternal;

    .line 111
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/SoundTriggerInternal;

    .line 113
    .local v0, "mSoundTriggerInternal":Lcom/android/server/SoundTriggerInternal;
    const-string v2, "vow_bridge"

    invoke-virtual {p0, v2}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->getBinderService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mBinder:Landroid/os/IBinder;

    .line 114
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onBootPhase: mBinder:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mBinder:Landroid/os/IBinder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    new-instance v2, Landroid/media/permission/Identity;

    invoke-direct {v2}, Landroid/media/permission/Identity;-><init>()V

    .line 117
    .local v2, "identity":Landroid/media/permission/Identity;
    invoke-static {}, Landroid/app/ActivityThread;->currentOpPackageName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/media/permission/Identity;->packageName:Ljava/lang/String;

    .line 119
    invoke-static {v2}, Landroid/media/permission/PermissionUtil;->establishIdentityDirect(Landroid/media/permission/Identity;)Landroid/media/permission/SafeCloseable;

    move-result-object v3

    .line 120
    .local v3, "ignored":Landroid/media/permission/SafeCloseable;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onBootPhase: SafeCloseable ignored:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    nop

    .line 124
    invoke-interface {v0, v2}, Lcom/android/server/SoundTriggerInternal;->listModuleProperties(Landroid/media/permission/Identity;)Ljava/util/List;

    move-result-object v4

    .line 125
    .local v4, "modulePropertiesList":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/soundtrigger/SoundTrigger$ModuleProperties;>;"
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b4

    .line 126
    iget-object v5, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mBinder:Landroid/os/IBinder;

    .line 127
    const/4 v6, 0x0

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/soundtrigger/SoundTrigger$ModuleProperties;

    const/4 v7, 0x1

    invoke-interface {v0, v5, v6, v7}, Lcom/android/server/SoundTriggerInternal;->attach(Landroid/os/IBinder;Landroid/hardware/soundtrigger/SoundTrigger$ModuleProperties;Z)Lcom/android/server/SoundTriggerInternal$Session;

    move-result-object v5

    iput-object v5, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mSoundTriggerInternalSession:Lcom/android/server/SoundTriggerInternal$Session;

    .line 128
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onBootPhase: mSoundTriggerInternalSession:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mSoundTriggerInternalSession:Lcom/android/server/SoundTriggerInternal$Session;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b4
    .catchall {:try_start_34 .. :try_end_b4} :catchall_b5

    .line 136
    .end local v0    # "mSoundTriggerInternal":Lcom/android/server/SoundTriggerInternal;
    .end local v2    # "identity":Landroid/media/permission/Identity;
    .end local v3    # "ignored":Landroid/media/permission/SafeCloseable;
    .end local v4    # "modulePropertiesList":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/soundtrigger/SoundTrigger$ModuleProperties;>;"
    :cond_b4
    goto :goto_d8

    .line 132
    :catchall_b5
    move-exception v0

    .line 133
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onBootPhase: Error:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    const-string v2, "onBootPhaseError"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 135
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 138
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_d8
    :goto_d8
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 100
    const-string v0, "VoiceWakeupBridgeService"

    const-string v1, "onStart"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    const-string v0, "vow_bridge"

    iget-object v1, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->mServiceStub:Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 102
    return-void
.end method
