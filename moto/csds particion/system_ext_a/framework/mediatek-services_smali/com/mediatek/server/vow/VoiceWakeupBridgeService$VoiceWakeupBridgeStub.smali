.class Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;
.super Lcom/mediatek/vow/IVoiceWakeupBridge$Stub;
.source "VoiceWakeupBridgeService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/vow/VoiceWakeupBridgeService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "VoiceWakeupBridgeStub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;


# direct methods
.method constructor <init>(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/server/vow/VoiceWakeupBridgeService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-direct {p0}, Lcom/mediatek/vow/IVoiceWakeupBridge$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public startRecognition(ILandroid/hardware/soundtrigger/SoundTrigger$KeyphraseSoundModel;Landroid/hardware/soundtrigger/IRecognitionStatusCallback;Landroid/hardware/soundtrigger/SoundTrigger$RecognitionConfig;)I
    .registers 12
    .param p1, "keyphraseId"    # I
    .param p2, "soundModel"    # Landroid/hardware/soundtrigger/SoundTrigger$KeyphraseSoundModel;
    .param p3, "listener"    # Landroid/hardware/soundtrigger/IRecognitionStatusCallback;
    .param p4, "recognitionConfig"    # Landroid/hardware/soundtrigger/SoundTrigger$RecognitionConfig;

    .line 167
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-virtual {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->enforceCallingPermission()V

    .line 168
    const-string v0, "startRecognition"

    const-string v1, "VoiceWakeupBridgeService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-static {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->-$$Nest$fgetmSoundTriggerInternalSession(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)Lcom/android/server/SoundTriggerInternal$Session;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 170
    const-string v0, "startRecognition mSoundTriggerInternalSession"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-static {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->-$$Nest$fgetmSoundTriggerInternalSession(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)Lcom/android/server/SoundTriggerInternal$Session;

    move-result-object v1

    const/4 v6, 0x0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-interface/range {v1 .. v6}, Lcom/android/server/SoundTriggerInternal$Session;->startRecognition(ILandroid/hardware/soundtrigger/SoundTrigger$KeyphraseSoundModel;Landroid/hardware/soundtrigger/IRecognitionStatusCallback;Landroid/hardware/soundtrigger/SoundTrigger$RecognitionConfig;Z)I

    move-result v0

    return v0

    .line 174
    :cond_29
    const-string v0, "startRecognition mSoundTriggerInternalSession null obj"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    const/4 v0, 0x0

    return v0
.end method

.method public stopRecognition(ILandroid/hardware/soundtrigger/IRecognitionStatusCallback;)I
    .registers 5
    .param p1, "keyphraseId"    # I
    .param p2, "listener"    # Landroid/hardware/soundtrigger/IRecognitionStatusCallback;

    .line 182
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-virtual {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->enforceCallingPermission()V

    .line 183
    const-string v0, "stopRecognition"

    const-string v1, "VoiceWakeupBridgeService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-static {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->-$$Nest$fgetmSoundTriggerInternalSession(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)Lcom/android/server/SoundTriggerInternal$Session;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 185
    const-string v0, "stopRecognition mSoundTriggerInternalSession"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-static {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->-$$Nest$fgetmSoundTriggerInternalSession(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)Lcom/android/server/SoundTriggerInternal$Session;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/server/SoundTriggerInternal$Session;->stopRecognition(ILandroid/hardware/soundtrigger/IRecognitionStatusCallback;)I

    move-result v0

    return v0

    .line 188
    :cond_24
    const-string v0, "stopRecognition mSoundTriggerInternalSession null obj"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    const/4 v0, 0x0

    return v0
.end method

.method public unloadKeyphraseModel(I)I
    .registers 4
    .param p1, "keyphaseId"    # I

    .line 195
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-virtual {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->enforceCallingPermission()V

    .line 196
    const-string v0, "unloadKeyphraseModel"

    const-string v1, "VoiceWakeupBridgeService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-static {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->-$$Nest$fgetmSoundTriggerInternalSession(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)Lcom/android/server/SoundTriggerInternal$Session;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 198
    const-string v0, "unloadKeyphraseModel mSoundTriggerInternalSession"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    iget-object v0, p0, Lcom/mediatek/server/vow/VoiceWakeupBridgeService$VoiceWakeupBridgeStub;->this$0:Lcom/mediatek/server/vow/VoiceWakeupBridgeService;

    invoke-static {v0}, Lcom/mediatek/server/vow/VoiceWakeupBridgeService;->-$$Nest$fgetmSoundTriggerInternalSession(Lcom/mediatek/server/vow/VoiceWakeupBridgeService;)Lcom/android/server/SoundTriggerInternal$Session;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/android/server/SoundTriggerInternal$Session;->unloadKeyphraseModel(I)I

    move-result v0

    return v0

    .line 201
    :cond_24
    const-string v0, "unloadKeyphraseModel mSoundTriggerInternalSession null obj"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    const/4 v0, 0x0

    return v0
.end method
