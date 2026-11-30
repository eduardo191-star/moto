.class public Lcom/mediatek/server/audio/AudioServiceExt;
.super Ljava/lang/Object;
.source "AudioServiceExt.java"


# static fields
.field protected static final LOGD:Z

.field private static final TAG:Ljava/lang/String; = "AS.AudioServiceExt"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 60
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_18

    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 61
    const-string v1, "userdebug"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_18

    :cond_16
    const/4 v0, 0x0

    goto :goto_19

    :cond_18
    :goto_18
    const/4 v0, 0x1

    :goto_19
    sput-boolean v0, Lcom/mediatek/server/audio/AudioServiceExt;->LOGD:Z

    .line 60
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3
    .param p1, "msg"    # Ljava/lang/String;

    .line 64
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExt;->LOGD:Z

    if-eqz v0, :cond_9

    .line 65
    const-string v0, "AS.AudioServiceExt"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    :cond_9
    return-void
.end method


# virtual methods
.method public getBleIntentFilters(Landroid/content/IntentFilter;)V
    .registers 3
    .param p1, "intentFilter"    # Landroid/content/IntentFilter;

    .line 143
    const-string v0, "[Default] getBleIntentFilters"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method public getLeAudioDevice()Landroid/media/AudioDeviceAttributes;
    .registers 2

    .line 170
    const-string v0, "[Default] getLeAudioDevice()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 171
    const/4 v0, 0x0

    return-object v0
.end method

.method public getModeCb()Landroid/os/IBinder;
    .registers 2

    .line 267
    const-string v0, "[Default] getModeCb()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 268
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleMessageExt(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid message "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioServiceExt"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    return-void
.end method

.method public init(Landroid/content/Context;Lcom/android/server/audio/AudioService;Lcom/android/server/audio/AudioSystemAdapter;Lcom/android/server/audio/SystemServerAdapter;Ljava/lang/Object;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "audioService"    # Lcom/android/server/audio/AudioService;
    .param p3, "audioSystem"    # Lcom/android/server/audio/AudioSystemAdapter;
    .param p4, "systemServer"    # Lcom/android/server/audio/SystemServerAdapter;
    .param p5, "deviceBroker"    # Ljava/lang/Object;

    .line 73
    const-string v0, "[Default] setBluetoothLeAudioDeviceConnectionState()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 74
    return-void
.end method

.method public isBleAudioFeatureSupported()Z
    .registers 2

    .line 106
    const-string v0, "[Default] isBleAudioFeatureSupported() false"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 107
    const/4 v0, 0x0

    return v0
.end method

.method public isBluetoothLeCgActive()Z
    .registers 2

    .line 205
    const-string v0, "[Default] isBluetoothLeCgActive() false"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 206
    const/4 v0, 0x0

    return v0
.end method

.method public isBluetoothLeCgOn()Z
    .registers 2

    .line 147
    const-string v0, "[Default] isBluetoothLeCgOn"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 148
    const/4 v0, 0x0

    return v0
.end method

.method public isBluetoothLeCgStateOn()Z
    .registers 2

    .line 152
    const-string v0, "[Default] isBluetoothLeCgStateOn"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 153
    const/4 v0, 0x0

    return v0
.end method

.method public isBluetoothLeOn()Z
    .registers 2

    .line 97
    const-string v0, "[Default] isBluetoothLeOn() false"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 98
    const/4 v0, 0x0

    return v0
.end method

.method public isBluetoothLeTbsDeviceActive()Z
    .registers 2

    .line 157
    const-string v0, "[Default] isBluetoothLeTbsDeviceActive()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 158
    const/4 v0, 0x0

    return v0
.end method

.method public isSystemReady()Z
    .registers 2

    .line 214
    const-string v0, "[Default] isSystemReady() false"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 215
    const/4 v0, 0x0

    return v0
.end method

.method public leVcSupportsAbsoluteVolume(Ljava/lang/String;Z)V
    .registers 4
    .param p1, "address"    # Ljava/lang/String;
    .param p2, "support"    # Z

    .line 89
    const-string v0, "[Default] leVcSupportsAbsoluteVolume() false"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 90
    return-void
.end method

.method public notifyCgState(Z)V
    .registers 3
    .param p1, "state"    # Z

    .line 283
    const-string v0, "[Default] notifyCgState()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 284
    return-void
.end method

.method public onReceiveExt(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 122
    const-string v0, "[Default] onReceiveExt"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 123
    return-void
.end method

.method public onSystemReadyExt()V
    .registers 2

    .line 136
    const-string v0, "[Default] onSystemReadyExt"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 137
    return-void
.end method

.method public onUpdateAudioModeExt(IILandroid/os/IBinder;)V
    .registers 5
    .param p1, "mode"    # I
    .param p2, "pid"    # I
    .param p3, "cb"    # Landroid/os/IBinder;

    .line 244
    const-string v0, "[Default] setCommunicationDevice()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 245
    return-void
.end method

.method public preferredCommunicationDevice()Landroid/media/AudioDeviceAttributes;
    .registers 2

    .line 165
    const-string v0, "[Default] preferredCommunicationDevice()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 166
    const/4 v0, 0x0

    return-object v0
.end method

.method public restartBleRecord()V
    .registers 2

    .line 275
    const-string v0, "[Default] restartBleRecord()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 276
    return-void
.end method

.method public restartScoInVoipCall()V
    .registers 2

    .line 251
    const-string v0, "[Default] restartScoInVoipCall()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 252
    return-void
.end method

.method public setBluetoothLeAudioDeviceConnectionState(Landroid/bluetooth/BluetoothDevice;IZI)V
    .registers 6
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "state"    # I
    .param p3, "suppressNoisyIntent"    # Z
    .param p4, "musicDevice"    # I

    .line 82
    const-string v0, "[Default] setBluetoothLeAudioDeviceConnectionState()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 83
    return-void
.end method

.method public setBluetoothLeCgOn(Z)V
    .registers 3
    .param p1, "on"    # Z

    .line 210
    const-string v0, "[Default] setBluetoothLeCgOn() false"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 211
    return-void
.end method

.method public setCommunicationDeviceExt(Landroid/os/IBinder;ILandroid/media/AudioDeviceInfo;Ljava/lang/String;)Z
    .registers 6
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "device"    # Landroid/media/AudioDeviceInfo;
    .param p4, "eventSource"    # Ljava/lang/String;

    .line 232
    const-string v0, "[Default] setCommunicationDeviceExt()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 233
    const/4 v0, 0x0

    return v0
.end method

.method public setPreferredDeviceForHfpInbandRinging(IIILandroid/os/IBinder;Z)V
    .registers 7
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "mode"    # I
    .param p4, "cb"    # Landroid/os/IBinder;
    .param p5, "enable"    # Z

    .line 260
    const-string v0, "[Default] setPreferredDevicesForHfpInbandRinging()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 261
    return-void
.end method

.method public startBluetoothLeCg(IIILandroid/os/IBinder;)V
    .registers 6
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "setMode"    # I
    .param p4, "cb"    # Landroid/os/IBinder;

    .line 179
    const-string v0, "[Default] startBluetoothLeCg()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 180
    return-void
.end method

.method public startBluetoothLeCg(Landroid/os/IBinder;I)V
    .registers 4
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "targetSdkVersion"    # I

    .line 175
    const-string v0, "[Default] startBluetoothLeCg()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 176
    return-void
.end method

.method public startBluetoothLeCgForRecord(Landroid/os/IBinder;II)V
    .registers 5
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "uid"    # I
    .param p3, "sampleRate"    # I

    .line 183
    const-string v0, "[Default] startBluetoothLeCgForRecord()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 184
    return-void
.end method

.method public stopBluetoothLeCg(Landroid/os/IBinder;)Z
    .registers 3
    .param p1, "cb"    # Landroid/os/IBinder;

    .line 192
    const-string v0, "[Default] stopBluetoothLeCg()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 193
    const/4 v0, 0x0

    return v0
.end method

.method public stopBluetoothLeCgForRecord(Landroid/os/IBinder;I)Z
    .registers 4
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "uid"    # I

    .line 187
    const-string v0, "[Default] stopBluetoothLeCgForRecord()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 188
    const/4 v0, 0x0

    return v0
.end method

.method public stopBluetoothLeCgLater(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "cb"    # Landroid/os/IBinder;

    .line 197
    const-string v0, "[Default] stopBluetoothLeCgLater()"

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioServiceExt;->logd(Ljava/lang/String;)V

    .line 198
    return-void
.end method
