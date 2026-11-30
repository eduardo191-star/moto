.class public Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
.super Ljava/lang/Object;
.source "AudioDeviceBrokerExt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;,
        Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;,
        Lcom/mediatek/server/audio/AudioDeviceBrokerExt$BtDeviceConnectionInfo;
    }
.end annotation


# static fields
.field static final BT_LE_TBS_CNCT_TIMEOUT_MS:I = 0xbb8

.field private static final BT_RESTART_LE_CG_AUDIO_TIMEOUT_MS:I = 0x3e8

.field private static final BT_RESTART_SCO_AUDIO_TIMEOUT_MS:I = 0x64

.field private static final DEFAULT_ABS_VOL_IDX_DELAY_MS:I = 0xc8

.field private static final MSG_BT_LE_TBS_CNCT_FAILED:I = 0x6c

.field private static final MSG_DISCONNECT_BLE_TBS:I = 0x6a

.field private static final MSG_DISCONNECT_BT_LE:I = 0x67

.field private static final MSG_IIL_SET_FORCE_BT_A2DP_USE:I = 0x5

.field private static final MSG_IL_SET_LE_AUDIO_CONNECTION_STATE:I = 0x64

.field private static final MSG_IL_SET_PREF_DEVICES_FOR_STRATEGY:I = 0x71

.field private static final MSG_I_BROADCAST_BT_LE_CG_CONNECTION_STATE:I = 0x6d

.field private static final MSG_I_CG_AUDIO_STATE_CHANGED:I = 0x70

.field private static final MSG_I_SET_LE_CG_VC_ABSOLUTE_VOLUME:I = 0x6b

.field private static final MSG_I_SET_LE_VC_ABSOLUTE_VOLUME:I = 0x68

.field private static final MSG_I_SET_RESTART_LE_CG_AUDIO:I = 0x6f

.field private static final MSG_I_SET_RESTART_SCO_AUDIO:I = 0x72

.field private static final MSG_I_SET_STOP_LE_CG_AUDIO:I = 0x6e

.field private static final MSG_L_BT_SERVICE_CONNECTED_PROFILE_LE:I = 0x66

.field private static final MSG_L_BT_SERVICE_CONNECTED_PROFILE_LE_TBS:I = 0x69

.field private static final MSG_L_LE_AUDIO_DEVICE_CONNECTION_CHANGE_EXT:I = 0x65

.field private static final MSG_L_RESTART_LE_CG_AUDIO_LATER:I = 0x73

.field private static final MSG_L_UPDATE_COMMUNICATION_ROUTE:I = 0x27

.field private static final SENDMSG_NOOP:I = 0x1

.field private static final SENDMSG_QUEUE:I = 0x2

.field private static final SENDMSG_REPLACE:I = 0x0

.field private static final TAG:Ljava/lang/String; = "AS.AudioDeviceBrokerExt"

.field private static sLastBLeCgDeviceConnectTime:J

.field private static final sLastBLeCgDeviceConnectTimeLock:Ljava/lang/Object;


# instance fields
.field private addCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

.field private getCommunicationDeviceMethod:Ljava/lang/reflect/Method;

.field private getCommunicationRouteClientForUidMethod:Ljava/lang/reflect/Method;

.field private getContentResolverMethod:Ljava/lang/reflect/Method;

.field private getHeadsetAudioDeviceMethod:Ljava/lang/reflect/Method;

.field private handleDeviceConnectionMethod:Ljava/lang/reflect/Method;

.field private isBleHDRecordActiveMethod:Ljava/lang/reflect/Method;

.field private isBleRecordingIdleMethod:Ljava/lang/reflect/Method;

.field private isBluetoothScoOnMethod:Ljava/lang/reflect/Method;

.field private isDeviceActiveForCommunicationMethod:Ljava/lang/reflect/Method;

.field private isDeviceRequestedForCommunicationMethod:Ljava/lang/reflect/Method;

.field private isInCallHfpTOCgSwitch:Z

.field private mActiveCommunicationDevice:Landroid/media/AudioDeviceInfo;

.field private final mAudioService:Lcom/android/server/audio/AudioService;

.field private mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

.field private mBluetoothLeCgOn:Z

.field private mBluetoothLeDeviceStatus:Z

.field private mBrokerHandler:Landroid/os/Handler;

.field private mBtHelper:Lcom/android/server/audio/BtHelper;

.field private final mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

.field private mCommunicationStrategyIdField:Ljava/lang/reflect/Field;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceBroker:Ljava/lang/Object;

.field private final mDeviceInventory:Lcom/android/server/audio/AudioDeviceInventory;

.field private final mDeviceInventoryExt:Lcom/mediatek/server/audio/AudioDeviceInventoryExt;

.field private mDeviceInventoryField:Ljava/lang/reflect/Field;

.field private mDeviceStateLock:Ljava/lang/Object;

.field private mDeviceStateLockField:Ljava/lang/reflect/Field;

.field private mPreferredCommunicationDevice:Landroid/media/AudioDeviceAttributes;

.field private mSetModeLock:Ljava/lang/Object;

.field private mSetModeLockField:Ljava/lang/reflect/Field;

.field private final mSystemServer:Lcom/android/server/audio/SystemServerAdapter;

.field private onSetForceUseMethod:Ljava/lang/reflect/Method;

.field private removeCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

.field private removeMessagesMethod:Ljava/lang/reflect/Method;

.field private requestedCommunicationDeviceMethod:Ljava/lang/reflect/Method;

.field private sendIILMsgMethod:Ljava/lang/reflect/Method;

.field private startBluetoothBleForClientMethod:Ljava/lang/reflect/Method;

.field private startBluetoothScoForClientMethod:Ljava/lang/reflect/Method;

.field private stopBluetoothScoMethod:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 140
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sLastBLeCgDeviceConnectTimeLock:Ljava/lang/Object;

    .line 143
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sLastBLeCgDeviceConnectTime:J

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/audio/AudioService;Lcom/mediatek/server/audio/AudioServiceExtImpl;Lcom/android/server/audio/AudioSystemAdapter;Ljava/lang/Object;Lcom/android/server/audio/SystemServerAdapter;)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/android/server/audio/AudioService;
    .param p3, "serviceExtImpl"    # Lcom/mediatek/server/audio/AudioServiceExtImpl;
    .param p4, "audioSystem"    # Lcom/android/server/audio/AudioSystemAdapter;
    .param p5, "deviceBroker"    # Ljava/lang/Object;
    .param p6, "systemServer"    # Lcom/android/server/audio/SystemServerAdapter;

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    .line 161
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsgMethod:Ljava/lang/reflect/Method;

    .line 162
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->removeMessagesMethod:Ljava/lang/reflect/Method;

    .line 163
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->onSetForceUseMethod:Ljava/lang/reflect/Method;

    .line 164
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->handleDeviceConnectionMethod:Ljava/lang/reflect/Method;

    .line 165
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceRequestedForCommunicationMethod:Ljava/lang/reflect/Method;

    .line 166
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceActiveForCommunicationMethod:Ljava/lang/reflect/Method;

    .line 167
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->requestedCommunicationDeviceMethod:Ljava/lang/reflect/Method;

    .line 168
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationRouteClientForUidMethod:Ljava/lang/reflect/Method;

    .line 169
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationDeviceMethod:Ljava/lang/reflect/Method;

    .line 170
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->addCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

    .line 171
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->removeCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

    .line 172
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContentResolverMethod:Ljava/lang/reflect/Method;

    .line 173
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothScoOnMethod:Ljava/lang/reflect/Method;

    .line 174
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->stopBluetoothScoMethod:Ljava/lang/reflect/Method;

    .line 175
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getHeadsetAudioDeviceMethod:Ljava/lang/reflect/Method;

    .line 176
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothScoForClientMethod:Ljava/lang/reflect/Method;

    .line 177
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothBleForClientMethod:Ljava/lang/reflect/Method;

    .line 178
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleRecordingIdleMethod:Ljava/lang/reflect/Method;

    .line 179
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleHDRecordActiveMethod:Ljava/lang/reflect/Method;

    .line 180
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLockField:Ljava/lang/reflect/Field;

    .line 181
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLockField:Ljava/lang/reflect/Field;

    .line 182
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceInventoryField:Ljava/lang/reflect/Field;

    .line 184
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    .line 185
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    .line 186
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBrokerHandler:Landroid/os/Handler;

    .line 188
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    .line 194
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mCommunicationStrategyIdField:Ljava/lang/reflect/Field;

    .line 196
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isInCallHfpTOCgSwitch:Z

    .line 198
    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mActiveCommunicationDevice:Landroid/media/AudioDeviceInfo;

    .line 205
    iput-object p1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mContext:Landroid/content/Context;

    .line 206
    iput-object p2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioService:Lcom/android/server/audio/AudioService;

    .line 207
    iput-object p3, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    .line 208
    new-instance v0, Lcom/mediatek/server/audio/BtHelperExt;

    invoke-direct {v0, p5, p0}, Lcom/mediatek/server/audio/BtHelperExt;-><init>(Ljava/lang/Object;Lcom/mediatek/server/audio/AudioDeviceBrokerExt;)V

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    .line 210
    iput-object p5, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 211
    iput-object p6, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSystemServer:Lcom/android/server/audio/SystemServerAdapter;

    .line 213
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x2

    aput-object v2, v0, v4

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x3

    aput-object v2, v0, v5

    const-class v2, Ljava/lang/Object;

    const/4 v6, 0x4

    aput-object v2, v0, v6

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x5

    aput-object v2, v0, v7

    const-string v2, "sendIILMsg"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsgMethod:Ljava/lang/reflect/Method;

    .line 221
    const-string v0, "mBrokerHandler"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBrokerHandler:Landroid/os/Handler;

    .line 223
    const-string v0, "getContentResolver"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContentResolverMethod:Ljava/lang/reflect/Method;

    .line 225
    new-array v0, v6, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v4

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v5

    const-string v2, "onSetForceUse"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->onSetForceUseMethod:Ljava/lang/reflect/Method;

    .line 231
    new-array v0, v5, [Ljava/lang/Class;

    const-class v2, Landroid/media/AudioDeviceAttributes;

    aput-object v2, v0, v1

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    const-class v2, Landroid/bluetooth/BluetoothDevice;

    aput-object v2, v0, v4

    const-string v2, "handleDeviceConnection"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->handleDeviceConnectionMethod:Ljava/lang/reflect/Method;

    .line 235
    new-array v0, v3, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-string v2, "isDeviceRequestedForCommunication"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceRequestedForCommunicationMethod:Ljava/lang/reflect/Method;

    .line 238
    new-array v0, v3, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-string v2, "isDeviceActiveForCommunication"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceActiveForCommunicationMethod:Ljava/lang/reflect/Method;

    .line 241
    const-string v0, "requestedCommunicationDevice"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->requestedCommunicationDeviceMethod:Ljava/lang/reflect/Method;

    .line 243
    const-string v0, "getCommunicationDeviceInt"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationDeviceMethod:Ljava/lang/reflect/Method;

    .line 245
    new-array v0, v3, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-string v2, "getCommunicationRouteClientForUid"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationRouteClientForUidMethod:Ljava/lang/reflect/Method;

    .line 248
    new-array v0, v6, [Ljava/lang/Class;

    const-class v2, Landroid/os/IBinder;

    aput-object v2, v0, v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    const-class v2, Landroid/media/AudioDeviceAttributes;

    aput-object v2, v0, v4

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v5

    const-string v2, "addCommunicationRouteClient"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->addCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

    .line 254
    new-array v0, v4, [Ljava/lang/Class;

    const-class v2, Landroid/os/IBinder;

    aput-object v2, v0, v1

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    const-string v2, "removeCommunicationRouteClient"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->removeCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

    .line 258
    new-array v0, v7, [Ljava/lang/Class;

    const-class v2, Landroid/os/IBinder;

    aput-object v2, v0, v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v4

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v5

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v6

    const-string v2, "startBluetoothScoForClient"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothScoForClientMethod:Ljava/lang/reflect/Method;

    .line 265
    new-array v0, v7, [Ljava/lang/Class;

    const-class v2, Landroid/os/IBinder;

    aput-object v2, v0, v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v4

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v5

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v6

    const-string v2, "startBluetoothBleForClient"

    invoke-static {p5, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothBleForClientMethod:Ljava/lang/reflect/Method;

    .line 272
    const-string v0, "isBleRecordingIdle"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleRecordingIdleMethod:Ljava/lang/reflect/Method;

    .line 274
    const-string v0, "isBleHDRecordActive"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleHDRecordActiveMethod:Ljava/lang/reflect/Method;

    .line 276
    const-string v0, "mDeviceStateLock"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    .line 278
    const-string v0, "mSetModeLock"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    .line 280
    const-string v0, "mBtHelper"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/audio/BtHelper;

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    .line 282
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    const-string v2, "isBluetoothScoOn"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-static {v0, v2, v4}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothScoOnMethod:Ljava/lang/reflect/Method;

    .line 284
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    new-array v2, v3, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v1

    const-string v3, "stopBluetoothSco"

    invoke-static {v0, v3, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->stopBluetoothScoMethod:Ljava/lang/reflect/Method;

    .line 287
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    const-string v2, "getHeadsetAudioDevice"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-static {v0, v2, v3}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getHeadsetAudioDeviceMethod:Ljava/lang/reflect/Method;

    .line 289
    const-string v0, "mDeviceInventory"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/audio/AudioDeviceInventory;

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceInventory:Lcom/android/server/audio/AudioDeviceInventory;

    .line 293
    const-string v0, "mCommunicationStrategyId"

    new-array v2, v1, [Ljava/lang/Class;

    invoke-static {p5, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getField(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mCommunicationStrategyIdField:Ljava/lang/reflect/Field;

    .line 295
    new-instance v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;

    iget-object v7, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceInventory:Lcom/android/server/audio/AudioDeviceInventory;

    move-object v2, v0

    move-object v3, p2

    move-object v4, p4

    move-object v5, p5

    move-object v6, p0

    invoke-direct/range {v2 .. v7}, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;-><init>(Lcom/android/server/audio/AudioService;Lcom/android/server/audio/AudioSystemAdapter;Ljava/lang/Object;Lcom/mediatek/server/audio/AudioDeviceBrokerExt;Lcom/android/server/audio/AudioDeviceInventory;)V

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceInventoryExt:Lcom/mediatek/server/audio/AudioDeviceInventoryExt;

    .line 298
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    new-array v1, v1, [Ljava/lang/Class;

    .line 299
    const-string v2, "mActiveCommunicationDevice"

    invoke-static {v0, v2, v1}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceInfo;

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mActiveCommunicationDevice:Landroid/media/AudioDeviceInfo;

    .line 301
    return-void
.end method

.method private addCommunicationRouteClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;Z)Ljava/lang/Object;
    .registers 9
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "uid"    # I
    .param p3, "device"    # Landroid/media/AudioDeviceAttributes;
    .param p4, "isPrivileged"    # Z

    .line 325
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->addCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 326
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p1, v2, p3, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 325
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private getCommunicationRouteClientForUid(I)Ljava/lang/Object;
    .registers 5
    .param p1, "uid"    # I

    .line 336
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationRouteClientForUidMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 337
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 336
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private isBleHDRecordActive()Z
    .registers 4

    .line 361
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleHDRecordActiveMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private isBleRecordingIdle()Z
    .registers 4

    .line 356
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleRecordingIdleMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private isBluetoothScoOn()Z
    .registers 4

    .line 538
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothScoOnMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private isDeviceActiveForCommunication(I)Z
    .registers 5
    .param p1, "deviceType"    # I

    .line 341
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceActiveForCommunicationMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 342
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 341
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private isDeviceRequestedForCommunication(I)Z
    .registers 5
    .param p1, "deviceType"    # I

    .line 351
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceRequestedForCommunicationMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 352
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 351
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private onRestartScoInVoipCall()V
    .registers 10

    .line 1381
    const/4 v0, 0x0

    .line 1382
    .local v0, "mScoAudioMode":I
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioService;->getMode()I

    move-result v1

    .line 1383
    .local v1, "mode":I
    const/4 v2, 0x0

    .line 1384
    .local v2, "pid":I
    const/4 v3, 0x0

    .line 1385
    .local v3, "mCb":Landroid/os/IBinder;
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isInCallHfpTOCgSwitch:Z

    .line 1386
    sget-boolean v5, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    const-string v6, "AS.AudioDeviceBrokerExt"

    if-eqz v5, :cond_28

    .line 1387
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onRestartScoInVoipCall - restarting SCO,"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1389
    :cond_28
    packed-switch v1, :pswitch_data_e6

    .line 1394
    return-void

    .line 1391
    :pswitch_2c
    const/4 v0, 0x0

    .line 1392
    nop

    .line 1396
    iget-object v5, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v5}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getModePid()I

    move-result v2

    .line 1398
    invoke-static {v2}, Landroid/os/Process;->getUidForPid(I)I

    move-result v5

    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationRouteClientForUid(I)Ljava/lang/Object;

    move-result-object v5

    .line 1404
    .local v5, "client":Ljava/lang/Object;
    if-nez v5, :cond_68

    .line 1405
    iget-object v7, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v7}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getModeCb()Landroid/os/IBinder;

    move-result-object v3

    .line 1406
    sget-boolean v7, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v7, :cond_68

    .line 1407
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " when no client mCb,"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " pid:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1410
    :cond_68
    if-eqz v5, :cond_94

    .line 1411
    const-string v7, "getBinder"

    new-array v8, v4, [Ljava/lang/Class;

    invoke-static {v5, v7, v8}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 1413
    .local v7, "getBinderMethod":Ljava/lang/reflect/Method;
    if-nez v7, :cond_8b

    .line 1414
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "restartCgInCall,getBinderMethod="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1416
    return-void

    .line 1418
    :cond_8b
    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v7, v5, v4}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v3, v4

    check-cast v3, Landroid/os/IBinder;

    .line 1421
    .end local v7    # "getBinderMethod":Ljava/lang/reflect/Method;
    :cond_94
    const-string v4, ", mCb="

    if-eqz v2, :cond_c3

    if-nez v3, :cond_9b

    goto :goto_c3

    .line 1428
    :cond_9b
    sget-boolean v7, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v7, :cond_bd

    .line 1429
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onRestartScoInCall, pid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1433
    :cond_bd
    const-string v4, "cf to hfp switch"

    invoke-direct {p0, v3, v2, v0, v4}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothScoForClient(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 1434
    return-void

    .line 1422
    :cond_c3
    :goto_c3
    sget-boolean v7, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v7, :cond_e5

    .line 1423
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onRestartScoInCall pid or mCb is invalid, Pid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1426
    :cond_e5
    return-void

    :pswitch_data_e6
    .packed-switch 0x3
        :pswitch_2c
    .end packed-switch
.end method

.method private postRestartScoInCall(I)V
    .registers 4
    .param p1, "delay"    # I

    .line 1377
    const/16 v0, 0x72

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIMsg(IIII)V

    .line 1378
    return-void
.end method

.method private removeCommunicationRouteClient(Landroid/os/IBinder;Z)Ljava/lang/Object;
    .registers 6
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "unregister"    # Z

    .line 331
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->removeCommunicationRouteClientMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 332
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 331
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private requestedCommunicationDevice()Landroid/media/AudioDeviceAttributes;
    .registers 4

    .line 346
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->requestedCommunicationDeviceMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceAttributes;

    return-object v0
.end method

.method private sendIILMsg(IIIILjava/lang/Object;I)V
    .registers 15
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg1"    # I
    .param p4, "arg2"    # I
    .param p5, "obj"    # Ljava/lang/Object;
    .param p6, "delay"    # I

    .line 991
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsgMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 992
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v6, p5

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v2

    .line 991
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 993
    return-void
.end method

.method private sendIILMsgNoDelay(IIIILjava/lang/Object;)V
    .registers 13
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg1"    # I
    .param p4, "arg2"    # I
    .param p5, "obj"    # Ljava/lang/Object;

    .line 978
    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 979
    return-void
.end method

.method private sendILMsg(IIILjava/lang/Object;I)V
    .registers 13
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg"    # I
    .param p4, "obj"    # Ljava/lang/Object;
    .param p5, "delay"    # I

    .line 982
    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 983
    return-void
.end method

.method private sendILMsgNoDelay(IIILjava/lang/Object;)V
    .registers 12
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg"    # I
    .param p4, "obj"    # Ljava/lang/Object;

    .line 986
    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 987
    return-void
.end method

.method private sendIMsg(IIII)V
    .registers 12
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg"    # I
    .param p4, "delay"    # I

    .line 966
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 967
    return-void
.end method

.method private sendIMsgNoDelay(III)V
    .registers 11
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg"    # I

    .line 974
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 975
    return-void
.end method

.method private sendLMsg(IILjava/lang/Object;I)V
    .registers 12
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "obj"    # Ljava/lang/Object;
    .param p4, "delay"    # I

    .line 958
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 959
    return-void
.end method

.method private sendLMsgNoDelay(IILjava/lang/Object;)V
    .registers 11
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 954
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 955
    return-void
.end method

.method private sendMsg(III)V
    .registers 11
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "delay"    # I

    .line 962
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 963
    return-void
.end method

.method private sendMsgNoDelay(II)V
    .registers 10
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I

    .line 970
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 971
    return-void
.end method

.method private startBluetoothBleForClient(Landroid/os/IBinder;IILjava/lang/String;)V
    .registers 12
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "bleAudioMode"    # I
    .param p4, "eventSource"    # Ljava/lang/String;

    .line 672
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_1c

    .line 673
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startBluetoothBleForClient_Sync, pid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioDeviceBrokerExt"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    :cond_1c
    invoke-static {p2}, Landroid/os/Process;->getUidForPid(I)I

    move-result v0

    .line 676
    .local v0, "uid":I
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.MODIFY_PHONE_STATE"

    invoke-virtual {v1, v2, p2, v0}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v1

    if-nez v1, :cond_2c

    const/4 v1, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    .line 679
    .local v1, "isPrivileged":Z
    :goto_2d
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothBleForClientMethod:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 680
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {p1, v4, v5, v6, p4}, [Ljava/lang/Object;

    move-result-object v4

    .line 679
    invoke-static {v2, v3, v4}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 682
    return-void
.end method

.method private startBluetoothScoForClient(Landroid/os/IBinder;IILjava/lang/String;)V
    .registers 12
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "scoAudioMode"    # I
    .param p4, "eventSource"    # Ljava/lang/String;

    .line 1439
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_1c

    .line 1440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startBluetoothScoForClient_Sync, pid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioDeviceBrokerExt"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1442
    :cond_1c
    invoke-static {p2}, Landroid/os/Process;->getUidForPid(I)I

    move-result v0

    .line 1443
    .local v0, "uid":I
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.MODIFY_PHONE_STATE"

    invoke-virtual {v1, v2, p2, v0}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v1

    if-nez v1, :cond_2c

    const/4 v1, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    .line 1445
    .local v1, "isPrivileged":Z
    :goto_2d
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothScoForClientMethod:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 1446
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {p1, v4, v5, v6, p4}, [Ljava/lang/Object;

    move-result-object v4

    .line 1445
    invoke-static {v2, v3, v4}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1448
    return-void
.end method

.method private stopBluetoothSco(Ljava/lang/String;)Z
    .registers 5
    .param p1, "eventSource"    # Ljava/lang/String;

    .line 529
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->stopBluetoothScoMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method


# virtual methods
.method PoststopBluetoothLeCgForClientLater(Landroid/os/IBinder;ILjava/lang/String;)V
    .registers 6
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "eventSource"    # Ljava/lang/String;

    .line 422
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_26

    .line 423
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PoststopBluetoothLeCgForClientLater, pid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "eventSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioDeviceBrokerExt"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    :cond_26
    return-void
.end method

.method disconnectAllBluetoothProfiles()V
    .registers 3

    .line 996
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 997
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/BtHelperExt;->disconnectAllBluetoothProfiles()V

    .line 998
    monitor-exit v0

    .line 999
    return-void

    .line 998
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method getCommunicationDevice()Landroid/media/AudioDeviceInfo;
    .registers 4

    .line 738
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationDeviceMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceInfo;

    return-object v0
.end method

.method getContentResolver()Landroid/content/ContentResolver;
    .registers 4

    .line 1322
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContentResolverMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    .line 1323
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentResolver;

    .line 1322
    return-object v0
.end method

.method getContext()Landroid/content/Context;
    .registers 2

    .line 304
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method getHeadsetAudioDevice()Landroid/media/AudioDeviceAttributes;
    .registers 4

    .line 562
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getHeadsetAudioDeviceMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelper:Lcom/android/server/audio/BtHelper;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceAttributes;

    return-object v0
.end method

.method getLeAudioDevice()Landroid/media/AudioDeviceAttributes;
    .registers 2

    .line 1318
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/BtHelperExt;->getLeTbsAudioDevice()Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    return-object v0
.end method

.method handleCancelFailureToConnectToBluetoothTbsService()V
    .registers 3

    .line 1123
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBrokerHandler:Landroid/os/Handler;

    const/16 v1, 0x6c

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1124
    return-void
.end method

.method handleDeviceConnection(Landroid/media/AudioDeviceAttributes;ZLandroid/bluetooth/BluetoothDevice;)Z
    .registers 7
    .param p1, "attributes"    # Landroid/media/AudioDeviceAttributes;
    .param p2, "connect"    # Z
    .param p3, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 949
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->handleDeviceConnectionMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 950
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p1, v2, p3}, [Ljava/lang/Object;

    move-result-object v2

    .line 949
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method handleFailureToConnectToBluetoothTbsService(I)V
    .registers 4
    .param p1, "delay"    # I

    .line 1119
    const/16 v0, 0x6c

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendMsg(III)V

    .line 1120
    return-void
.end method

.method isBluetoothLeCgActive()Z
    .registers 10

    .line 699
    const/4 v0, 0x0

    .line 700
    .local v0, "activeDeviceStatus":Z
    const/4 v1, 0x0

    .line 701
    .local v1, "preferredDeviceStatus":Z
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mActiveCommunicationDevice:Landroid/media/AudioDeviceInfo;

    if-nez v2, :cond_c

    .line 702
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mActiveCommunicationDevice:Landroid/media/AudioDeviceInfo;

    .line 704
    :cond_c
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mActiveCommunicationDevice:Landroid/media/AudioDeviceInfo;

    const/16 v3, 0x1a

    const-string v4, "AS.AudioDeviceBrokerExt"

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_3f

    .line 705
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mActiveCommunicationDevice:Landroid/media/AudioDeviceInfo;

    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v2

    .line 706
    .local v2, "deviceType":I
    const/4 v7, 0x7

    if-eq v2, v7, :cond_24

    if-ne v2, v3, :cond_22

    goto :goto_24

    :cond_22
    move v7, v6

    goto :goto_25

    :cond_24
    :goto_24
    move v7, v5

    :goto_25
    move v0, v7

    .line 709
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ActiveDevice="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    if-nez v0, :cond_3f

    .line 711
    return v6

    .line 714
    .end local v2    # "deviceType":I
    :cond_3f
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    new-array v7, v6, [Ljava/lang/Class;

    .line 715
    const-string v8, "mPreferredCommunicationDevice"

    invoke-static {v2, v8, v7}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioDeviceAttributes;

    .line 717
    .local v2, "mPrefComDev":Landroid/media/AudioDeviceAttributes;
    if-nez v2, :cond_4e

    .line 718
    return v6

    .line 720
    :cond_4e
    if-eqz v2, :cond_73

    .line 721
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v7

    .line 722
    .local v7, "prefdeviceType":I
    if-ne v7, v3, :cond_58

    move v3, v5

    goto :goto_59

    :cond_58
    move v3, v6

    :goto_59
    move v1, v3

    .line 724
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "mPreferredCommunicationDevice="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    if-nez v1, :cond_73

    .line 726
    return v6

    .line 729
    .end local v7    # "prefdeviceType":I
    :cond_73
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "activeDeviceStatus="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ",preferredDeviceStatus="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    iget-object v3, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v3}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeCgOn()Z

    move-result v3

    if-nez v3, :cond_9c

    .line 732
    return v6

    .line 734
    :cond_9c
    if-eqz v0, :cond_a1

    if-eqz v1, :cond_a1

    goto :goto_a2

    :cond_a1
    move v5, v6

    :goto_a2
    return v5
.end method

.method isBluetoothLeCgOn()Z
    .registers 3

    .line 391
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 392
    :try_start_3
    iget-boolean v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBluetoothLeCgOn:Z

    monitor-exit v0

    return v1

    .line 393
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method isBluetoothLeCgRequested()Z
    .registers 2

    .line 514
    const/16 v0, 0x1a

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceRequestedForCommunication(I)Z

    move-result v0

    return v0
.end method

.method isBluetoothLeCgStateOn()Z
    .registers 2

    .line 397
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeCgOn()Z

    move-result v0

    return v0
.end method

.method isBluetoothLeOn()Z
    .registers 2

    .line 1127
    iget-boolean v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBluetoothLeDeviceStatus:Z

    return v0
.end method

.method isBluetoothLeTbsDeviceActive()Z
    .registers 3

    .line 401
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 402
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeTbsDeviceActive()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 403
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method isBluetoothScoRequested()Z
    .registers 2

    .line 523
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isDeviceRequestedForCommunication(I)Z

    move-result v0

    return v0
.end method

.method isInbandRingingEnabled()Z
    .registers 4

    .line 316
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 317
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_12

    .line 318
    :try_start_6
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/BtHelperExt;->isInbandRingingEnabled()Z

    move-result v2

    monitor-exit v1
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_12

    return v2

    .line 319
    :catchall_f
    move-exception v2

    :try_start_10
    monitor-exit v1
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    :try_start_11
    throw v2

    .line 320
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public notifyCgState(Z)V
    .registers 3
    .param p1, "state"    # Z

    .line 1468
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/audio/BtHelperExt;->notifyCgState(Z)V

    .line 1469
    return-void
.end method

.method onRestartCgInCall()V
    .registers 11

    .line 609
    const/4 v0, 0x0

    .line 610
    .local v0, "leAudioMode":I
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getMode()I

    move-result v1

    .line 611
    .local v1, "mode":I
    const/4 v2, 0x0

    .line 612
    .local v2, "pid":I
    const/4 v3, 0x0

    .line 613
    .local v3, "uid":I
    const/4 v4, 0x0

    .line 614
    .local v4, "mCb":Landroid/os/IBinder;
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isInCallHfpTOCgSwitch:Z

    .line 615
    packed-switch v1, :pswitch_data_d4

    .line 623
    return-void

    .line 620
    :pswitch_11
    const/4 v0, 0x0

    .line 621
    goto :goto_15

    .line 617
    :pswitch_13
    const/4 v0, 0x3

    .line 618
    nop

    .line 625
    :goto_15
    iget-object v6, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v6}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getModePid()I

    move-result v2

    .line 626
    invoke-static {v2}, Landroid/os/Process;->getUidForPid(I)I

    move-result v3

    .line 628
    invoke-direct {p0, v3}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationRouteClientForUid(I)Ljava/lang/Object;

    move-result-object v6

    .line 634
    .local v6, "client":Ljava/lang/Object;
    const-string v7, "AS.AudioDeviceBrokerExt"

    if-nez v6, :cond_47

    .line 635
    iget-object v8, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v8}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getModeCb()Landroid/os/IBinder;

    move-result-object v4

    .line 636
    sget-boolean v8, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v8, :cond_47

    .line 637
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, " when no client mCb,"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    :cond_47
    if-eqz v6, :cond_73

    .line 642
    const-string v8, "getBinder"

    new-array v9, v5, [Ljava/lang/Class;

    invoke-static {v6, v8, v9}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 644
    .local v8, "getBinderMethod":Ljava/lang/reflect/Method;
    if-nez v8, :cond_6a

    .line 645
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "restartCgInCall,getBinderMethod="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    return-void

    .line 648
    :cond_6a
    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v8, v6, v5}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v4, v5

    check-cast v4, Landroid/os/IBinder;

    .line 651
    .end local v8    # "getBinderMethod":Ljava/lang/reflect/Method;
    :cond_73
    const-string v5, ", mCb="

    if-eqz v2, :cond_b1

    if-nez v4, :cond_7a

    goto :goto_b1

    .line 658
    :cond_7a
    sget-boolean v8, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v8, :cond_9c

    .line 659
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onRestartCgInCall, Pid="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    :cond_9c
    iget-object v5, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v5}, Lcom/mediatek/server/audio/BtHelperExt;->isVendorBeforeAndroidU()Z

    move-result v5

    const-string v7, "hfp to CG switch"

    if-eqz v5, :cond_aa

    .line 663
    invoke-virtual {p0, v4, v2, v0, v7}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothLeCgForClient(Landroid/os/IBinder;IILjava/lang/String;)V

    goto :goto_b0

    .line 664
    :cond_aa
    const/4 v5, 0x3

    if-ne v1, v5, :cond_b0

    .line 665
    invoke-direct {p0, v4, v2, v0, v7}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothBleForClient(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 667
    :cond_b0
    :goto_b0
    return-void

    .line 652
    :cond_b1
    :goto_b1
    sget-boolean v8, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v8, :cond_d3

    .line 653
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onRestartCgInCall pid or mCb is invalid, Pid="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    :cond_d3
    return-void

    :pswitch_data_d4
    .packed-switch 0x2
        :pswitch_13
        :pswitch_11
    .end packed-switch
.end method

.method onSystemReady()V
    .registers 4

    .line 308
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 309
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_11

    .line 310
    :try_start_6
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/BtHelperExt;->onSystemReady()V

    .line 311
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_e

    .line 312
    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_11

    .line 313
    return-void

    .line 311
    :catchall_e
    move-exception v2

    :try_start_f
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    :try_start_10
    throw v2

    .line 312
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_11

    throw v1
.end method

.method postBluetoothLeAudioDeviceConnectionState(Landroid/bluetooth/BluetoothDevice;IZILjava/lang/String;)V
    .registers 13
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "state"    # I
    .param p3, "suppressNoisyIntent"    # Z
    .param p4, "musicDevice"    # I
    .param p5, "eventSource"    # Ljava/lang/String;

    .line 1060
    new-instance v6, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;

    move-object v0, v6

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;-><init>(Landroid/bluetooth/BluetoothDevice;IZILjava/lang/String;)V

    .line 1062
    .local v0, "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;
    const/16 v1, 0x65

    const/4 v2, 0x2

    invoke-direct {p0, v1, v2, v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 1063
    return-void
.end method

.method postBroadcastLeCgConnectionState(I)V
    .registers 4
    .param p1, "state"    # I

    .line 1114
    const/16 v0, 0x6d

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIMsgNoDelay(III)V

    .line 1115
    return-void
.end method

.method postBtLEProfileConnected(Landroid/bluetooth/BluetoothProfile;)V
    .registers 4
    .param p1, "LEProfile"    # Landroid/bluetooth/BluetoothProfile;

    .line 1101
    const/16 v0, 0x66

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 1103
    return-void
.end method

.method postBtTbsProfileConnected(Landroid/bluetooth/BluetoothProfile;)V
    .registers 4
    .param p1, "leTbsProfile"    # Landroid/bluetooth/BluetoothProfile;

    .line 1106
    const/16 v0, 0x69

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 1107
    return-void
.end method

.method postBtTbsProfileDisconnected()V
    .registers 3

    .line 1110
    const/16 v0, 0x6a

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendMsgNoDelay(II)V

    .line 1111
    return-void
.end method

.method postCgAudioStateChanged(I)V
    .registers 4
    .param p1, "state"    # I

    .line 435
    const/16 v0, 0x70

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIMsgNoDelay(III)V

    .line 436
    return-void
.end method

.method postDisconnectLE()V
    .registers 3

    .line 1097
    const/16 v0, 0x67

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendMsgNoDelay(II)V

    .line 1098
    return-void
.end method

.method postHandleMessageExt(Landroid/os/Message;)V
    .registers 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 1162
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_1e

    .line 1163
    const-string v0, "AS.AudioDeviceBrokerExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "postHandleMessageExt msgId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1165
    :cond_1e
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_1ac

    .line 1286
    const-string v0, "AS.AudioDeviceBrokerExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid message "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1aa

    .line 1203
    :pswitch_3f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;

    .line 1204
    .local v0, "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1205
    :try_start_46
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_5e

    .line 1206
    :try_start_49
    iget-object v4, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mCb:Landroid/os/IBinder;

    iget v5, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mPid:I

    iget-object v6, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mDevice:Landroid/media/AudioDeviceAttributes;

    iget v7, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mLeCgAudioMode:I

    iget-object v8, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;->mEventSource:Ljava/lang/String;

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setCommunicationRouteForStartCsClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;ILjava/lang/String;)V

    .line 1212
    monitor-exit v2
    :try_end_58
    .catchall {:try_start_49 .. :try_end_58} :catchall_5b

    .line 1213
    :try_start_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_5e

    .line 1214
    goto/16 :goto_1aa

    .line 1212
    :catchall_5b
    move-exception v3

    :try_start_5c
    monitor-exit v2
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    .end local v0    # "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;
    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_5d
    throw v3

    .line 1213
    .restart local v0    # "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_5e
    move-exception v2

    monitor-exit v1
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_5e

    throw v2

    .line 1216
    .end local v0    # "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;
    :pswitch_61
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1217
    :try_start_64
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_71

    .line 1218
    :try_start_67
    invoke-direct {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->onRestartScoInVoipCall()V

    .line 1219
    monitor-exit v1
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_6e

    .line 1220
    :try_start_6b
    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_71

    .line 1221
    goto/16 :goto_1aa

    .line 1219
    :catchall_6e
    move-exception v2

    :try_start_6f
    monitor-exit v1
    :try_end_70
    .catchall {:try_start_6f .. :try_end_70} :catchall_6e

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_70
    throw v2

    .line 1220
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_71
    move-exception v1

    monitor-exit v0
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_71

    throw v1

    .line 1280
    :pswitch_74
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 1281
    .local v0, "strategy":I
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 1283
    .local v1, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    invoke-virtual {p0, v0, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setPreferredDevicesForStrategySync(ILjava/util/List;)I

    .line 1284
    .end local v0    # "strategy":I
    .end local v1    # "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    goto/16 :goto_1aa

    .line 1273
    :pswitch_7f
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1274
    :try_start_82
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_85
    .catchall {:try_start_82 .. :try_end_85} :catchall_93

    .line 1275
    :try_start_85
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3}, Lcom/mediatek/server/audio/BtHelperExt;->onCgAudioStateChanged(I)V

    .line 1276
    monitor-exit v1
    :try_end_8d
    .catchall {:try_start_85 .. :try_end_8d} :catchall_90

    .line 1277
    :try_start_8d
    monitor-exit v0
    :try_end_8e
    .catchall {:try_start_8d .. :try_end_8e} :catchall_93

    .line 1278
    goto/16 :goto_1aa

    .line 1276
    :catchall_90
    move-exception v2

    :try_start_91
    monitor-exit v1
    :try_end_92
    .catchall {:try_start_91 .. :try_end_92} :catchall_90

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_92
    throw v2

    .line 1277
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_93
    move-exception v1

    monitor-exit v0
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_93

    throw v1

    .line 1196
    :pswitch_96
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1197
    :try_start_99
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_a6

    .line 1198
    :try_start_9c
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->onRestartCgInCall()V

    .line 1199
    monitor-exit v1
    :try_end_a0
    .catchall {:try_start_9c .. :try_end_a0} :catchall_a3

    .line 1200
    :try_start_a0
    monitor-exit v0
    :try_end_a1
    .catchall {:try_start_a0 .. :try_end_a1} :catchall_a6

    .line 1201
    goto/16 :goto_1aa

    .line 1199
    :catchall_a3
    move-exception v2

    :try_start_a4
    monitor-exit v1
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a3

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_a5
    throw v2

    .line 1200
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_a6
    move-exception v1

    monitor-exit v0
    :try_end_a8
    .catchall {:try_start_a5 .. :try_end_a8} :catchall_a6

    throw v1

    .line 1188
    :pswitch_a9
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1189
    :try_start_ac
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_af
    .catchall {:try_start_ac .. :try_end_af} :catchall_c1

    .line 1190
    :try_start_af
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/os/IBinder;

    iget v3, p1, Landroid/os/Message;->arg2:I

    const-string v4, ""

    invoke-virtual {p0, v2, v3, v4}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->stopBluetoothLeCgForClient(Landroid/os/IBinder;ILjava/lang/String;)Z

    .line 1192
    monitor-exit v1
    :try_end_bb
    .catchall {:try_start_af .. :try_end_bb} :catchall_be

    .line 1193
    :try_start_bb
    monitor-exit v0
    :try_end_bc
    .catchall {:try_start_bb .. :try_end_bc} :catchall_c1

    .line 1194
    goto/16 :goto_1aa

    .line 1192
    :catchall_be
    move-exception v2

    :try_start_bf
    monitor-exit v1
    :try_end_c0
    .catchall {:try_start_bf .. :try_end_c0} :catchall_be

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_c0
    throw v2

    .line 1193
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_c1
    move-exception v1

    monitor-exit v0
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_c1

    throw v1

    .line 1268
    :pswitch_c4
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1269
    :try_start_c7
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v2}, Lcom/mediatek/server/audio/BtHelperExt;->onBroadcastLeCgConnectionState(I)V

    .line 1270
    monitor-exit v0

    .line 1271
    goto/16 :goto_1aa

    .line 1270
    :catchall_d1
    move-exception v1

    monitor-exit v0
    :try_end_d3
    .catchall {:try_start_c7 .. :try_end_d3} :catchall_d1

    throw v1

    .line 1261
    :pswitch_d4
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1262
    :try_start_d7
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_e6

    .line 1263
    :try_start_da
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/BtHelperExt;->resetBluetoothLeCg()V

    .line 1264
    monitor-exit v1
    :try_end_e0
    .catchall {:try_start_da .. :try_end_e0} :catchall_e3

    .line 1265
    :try_start_e0
    monitor-exit v0
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_e6

    .line 1266
    goto/16 :goto_1aa

    .line 1264
    :catchall_e3
    move-exception v2

    :try_start_e4
    monitor-exit v1
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_e3

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_e5
    throw v2

    .line 1265
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_e6
    move-exception v1

    monitor-exit v0
    :try_end_e8
    .catchall {:try_start_e5 .. :try_end_e8} :catchall_e6

    throw v1

    .line 1231
    :pswitch_e9
    goto/16 :goto_1aa

    .line 1254
    :pswitch_eb
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1255
    :try_start_ee
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_f1
    .catchall {:try_start_ee .. :try_end_f1} :catchall_fd

    .line 1256
    :try_start_f1
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/BtHelperExt;->disconnectBleTbs()V

    .line 1257
    monitor-exit v1
    :try_end_f7
    .catchall {:try_start_f1 .. :try_end_f7} :catchall_fa

    .line 1258
    :try_start_f7
    monitor-exit v0
    :try_end_f8
    .catchall {:try_start_f7 .. :try_end_f8} :catchall_fd

    .line 1259
    goto/16 :goto_1aa

    .line 1257
    :catchall_fa
    move-exception v2

    :try_start_fb
    monitor-exit v1
    :try_end_fc
    .catchall {:try_start_fb .. :try_end_fc} :catchall_fa

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_fc
    throw v2

    .line 1258
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_fd
    move-exception v1

    monitor-exit v0
    :try_end_ff
    .catchall {:try_start_fc .. :try_end_ff} :catchall_fd

    throw v1

    .line 1247
    :pswitch_100
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1248
    :try_start_103
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_106
    .catchall {:try_start_103 .. :try_end_106} :catchall_116

    .line 1249
    :try_start_106
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/mediatek/bt/BluetoothLeCallControl;

    invoke-virtual {v2, v3}, Lcom/mediatek/server/audio/BtHelperExt;->onLeTbsProfileConnected(Lcom/mediatek/bt/BluetoothLeCallControl;)V

    .line 1250
    monitor-exit v1
    :try_end_110
    .catchall {:try_start_106 .. :try_end_110} :catchall_113

    .line 1251
    :try_start_110
    monitor-exit v0
    :try_end_111
    .catchall {:try_start_110 .. :try_end_111} :catchall_116

    .line 1252
    goto/16 :goto_1aa

    .line 1250
    :catchall_113
    move-exception v2

    :try_start_114
    monitor-exit v1
    :try_end_115
    .catchall {:try_start_114 .. :try_end_115} :catchall_113

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_115
    throw v2

    .line 1251
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_116
    move-exception v1

    monitor-exit v0
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_116

    throw v1

    .line 1226
    :pswitch_119
    goto/16 :goto_1aa

    .line 1233
    :pswitch_11b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1234
    :try_start_11e
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_121
    .catchall {:try_start_11e .. :try_end_121} :catchall_128

    .line 1236
    :try_start_121
    monitor-exit v1
    :try_end_122
    .catchall {:try_start_121 .. :try_end_122} :catchall_125

    .line 1237
    :try_start_122
    monitor-exit v0
    :try_end_123
    .catchall {:try_start_122 .. :try_end_123} :catchall_128

    .line 1238
    goto/16 :goto_1aa

    .line 1236
    :catchall_125
    move-exception v2

    :try_start_126
    monitor-exit v1
    :try_end_127
    .catchall {:try_start_126 .. :try_end_127} :catchall_125

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_127
    throw v2

    .line 1237
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_128
    move-exception v1

    monitor-exit v0
    :try_end_12a
    .catchall {:try_start_127 .. :try_end_12a} :catchall_128

    throw v1

    .line 1181
    :pswitch_12b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1182
    :try_start_12e
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_131
    .catchall {:try_start_12e .. :try_end_131} :catchall_140

    .line 1183
    :try_start_131
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/bluetooth/BluetoothProfile;

    invoke-virtual {v2, v3}, Lcom/mediatek/server/audio/BtHelperExt;->onLeProfileConnected(Landroid/bluetooth/BluetoothProfile;)V

    .line 1184
    monitor-exit v1
    :try_end_13b
    .catchall {:try_start_131 .. :try_end_13b} :catchall_13d

    .line 1185
    :try_start_13b
    monitor-exit v0
    :try_end_13c
    .catchall {:try_start_13b .. :try_end_13c} :catchall_140

    .line 1186
    goto :goto_1aa

    .line 1184
    :catchall_13d
    move-exception v2

    :try_start_13e
    monitor-exit v1
    :try_end_13f
    .catchall {:try_start_13e .. :try_end_13f} :catchall_13d

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_13f
    throw v2

    .line 1185
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "msg":Landroid/os/Message;
    :catchall_140
    move-exception v1

    monitor-exit v0
    :try_end_142
    .catchall {:try_start_13f .. :try_end_142} :catchall_140

    throw v1

    .line 1167
    :pswitch_143
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;

    .line 1169
    .local v0, "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_18d

    .line 1170
    const-string v1, "AS.AudioDeviceBrokerExt"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setLeAudioDeviceConnectionState state="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mState:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " addr="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mDevice:Landroid/bluetooth/BluetoothDevice;

    .line 1171
    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " supprNoisy="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mSupprNoisy:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " src="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mEventSource:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1170
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1175
    :cond_18d
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1176
    :try_start_190
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceInventoryExt:Lcom/mediatek/server/audio/AudioDeviceInventoryExt;

    iget-object v3, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mDevice:Landroid/bluetooth/BluetoothDevice;

    iget v4, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mState:I

    iget-boolean v5, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mSupprNoisy:Z

    iget v6, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;->mMusicDevice:I

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->setBluetoothLeAudioDeviceConnectionState(Landroid/bluetooth/BluetoothDevice;IZI)I

    .line 1178
    monitor-exit v1

    .line 1179
    .end local v0    # "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;
    goto :goto_1aa

    .line 1178
    .restart local v0    # "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;
    :catchall_19f
    move-exception v2

    monitor-exit v1
    :try_end_1a1
    .catchall {:try_start_190 .. :try_end_1a1} :catchall_19f

    throw v2

    .line 1240
    .end local v0    # "info":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeAudioDeviceConnectionInfo;
    :pswitch_1a2
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1244
    :try_start_1a5
    monitor-exit v0

    .line 1245
    goto :goto_1aa

    .line 1244
    :catchall_1a7
    move-exception v1

    monitor-exit v0
    :try_end_1a9
    .catchall {:try_start_1a5 .. :try_end_1a9} :catchall_1a7

    throw v1

    .line 1288
    :goto_1aa
    return-void

    nop

    :pswitch_data_1ac
    .packed-switch 0x64
        :pswitch_1a2
        :pswitch_143
        :pswitch_12b
        :pswitch_11b
        :pswitch_119
        :pswitch_100
        :pswitch_eb
        :pswitch_e9
        :pswitch_d4
        :pswitch_c4
        :pswitch_a9
        :pswitch_96
        :pswitch_7f
        :pswitch_74
        :pswitch_61
        :pswitch_3f
    .end packed-switch
.end method

.method postRestartCgInCall(I)V
    .registers 4
    .param p1, "delay"    # I

    .line 685
    const/16 v0, 0x6f

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIMsg(IIII)V

    .line 686
    return-void
.end method

.method postRestartCgLater(ILcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;)V
    .registers 5
    .param p1, "delay"    # I
    .param p2, "info"    # Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;

    .line 689
    const/16 v0, 0x73

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsg(IILjava/lang/Object;I)V

    .line 690
    return-void
.end method

.method postSetLeAudioConnectionState(ILandroid/bluetooth/BluetoothDevice;I)V
    .registers 10
    .param p1, "state"    # I
    .param p2, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p3, "delay"    # I

    .line 1090
    const/16 v1, 0x64

    const/4 v2, 0x2

    move-object v0, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendILMsg(IIILjava/lang/Object;I)V

    .line 1094
    return-void
.end method

.method postSetScoPreferredDeviceForStrategy()V
    .registers 13

    .line 543
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getHeadsetAudioDevice()Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    .line 544
    .local v0, "device":Landroid/media/AudioDeviceAttributes;
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "mCommunicationStrategyId"

    invoke-static {v1, v4, v3}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldIntValue(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)I

    move-result v1

    .line 546
    .local v1, "commID":I
    sget-boolean v3, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v3, :cond_35

    .line 547
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "postSetScoPreferredDeviceForStrategy commID ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", device="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AS.AudioDeviceBrokerExt"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    :cond_35
    if-nez v0, :cond_38

    .line 551
    return-void

    .line 553
    :cond_38
    const/4 v3, 0x1

    new-array v3, v3, [Landroid/media/AudioDeviceAttributes;

    aput-object v0, v3, v2

    .line 554
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 553
    const/16 v6, 0x71

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/16 v11, 0x32

    move-object v5, p0

    move v8, v1

    invoke-direct/range {v5 .. v11}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendIILMsg(IIIILjava/lang/Object;I)V

    .line 555
    return-void
.end method

.method postUpdateCommunicationRoute(Ljava/lang/String;)V
    .registers 4
    .param p1, "eventSource"    # Ljava/lang/String;

    .line 438
    const/16 v0, 0x27

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 439
    return-void
.end method

.method preferredCommunicationDevice()Landroid/media/AudioDeviceAttributes;
    .registers 3

    .line 1308
    iget-boolean v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBluetoothLeCgOn:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeCgOn()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 1309
    .local v0, "btCgOn":Z
    :goto_f
    if-eqz v0, :cond_1a

    .line 1310
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/BtHelperExt;->getLeTbsAudioDevice()Landroid/media/AudioDeviceAttributes;

    move-result-object v1

    .line 1311
    .local v1, "device":Landroid/media/AudioDeviceAttributes;
    if-eqz v1, :cond_1a

    .line 1312
    return-object v1

    .line 1315
    .end local v1    # "device":Landroid/media/AudioDeviceAttributes;
    :cond_1a
    const/4 v1, 0x0

    return-object v1
.end method

.method receiveBtEvent(Landroid/content/Intent;)V
    .registers 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1291
    sget-object v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sLastBLeCgDeviceConnectTimeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1292
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sLastBLeCgDeviceConnectTime:J

    .line 1293
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_17

    .line 1294
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1295
    :try_start_d
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/audio/BtHelperExt;->receiveBtEvent(Landroid/content/Intent;)V

    .line 1296
    monitor-exit v1

    .line 1297
    return-void

    .line 1296
    :catchall_14
    move-exception v0

    monitor-exit v1
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_14

    throw v0

    .line 1293
    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public restartBleRecord()V
    .registers 4

    .line 1454
    invoke-direct {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleHDRecordActive()Z

    move-result v0

    const-string v1, "restartBleRecord"

    if-eqz v0, :cond_f

    .line 1455
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/server/audio/BtHelperExt;->startBluetoothLeCg(ILjava/lang/String;)Z

    goto :goto_1b

    .line 1457
    :cond_f
    invoke-direct {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBleRecordingIdle()Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1458
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    const/4 v2, 0x5

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/server/audio/BtHelperExt;->startBluetoothLeCg(ILjava/lang/String;)Z

    .line 1461
    :cond_1b
    :goto_1b
    return-void
.end method

.method restartCgInCall()V
    .registers 5

    .line 571
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isInCall()Z

    move-result v0

    const-string v1, "AS.AudioDeviceBrokerExt"

    if-nez v0, :cond_14

    .line 572
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_13

    .line 573
    const-string v0, "restartCgIfInCall - call is not active,ignore restarting"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    :cond_13
    return-void

    .line 578
    :cond_14
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v0

    .line 579
    .local v0, "mActiveCommunicationDevice":Landroid/media/AudioDeviceInfo;
    if-eqz v0, :cond_2b

    .line 580
    invoke-virtual {v0}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v2

    .line 581
    .local v2, "deviceType":I
    const/4 v3, 0x2

    if-ne v2, v3, :cond_2b

    .line 582
    sget-boolean v3, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v3, :cond_2a

    .line 583
    const-string v3, "restartCgIfNeeded - Speaker is ON,Skip CG restart"

    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    :cond_2a
    return-void

    .line 599
    .end local v2    # "deviceType":I
    :cond_2b
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeCgOn()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 600
    return-void

    .line 602
    :cond_34
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v2, :cond_3d

    .line 603
    const-string v2, "restartCgIfInCall - restarting CG,"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    :cond_3d
    const/16 v1, 0x3e8

    invoke-virtual {p0, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postRestartCgInCall(I)V

    .line 606
    return-void
.end method

.method restartScoInVoipCall()V
    .registers 13

    .line 1331
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v0}, Lcom/android/server/audio/AudioService;->getMode()I

    move-result v0

    .line 1332
    .local v0, "mode":I
    const/4 v1, 0x3

    const-string v2, "AS.AudioDeviceBrokerExt"

    if-eq v0, v1, :cond_15

    .line 1333
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v1, :cond_14

    .line 1334
    const-string v1, "restartScoInVoipCall -  voip call is not active,ignore restarting"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1337
    :cond_14
    return-void

    .line 1339
    :cond_15
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v1

    .line 1340
    .local v1, "mActiveCommunicationDevice":Landroid/media/AudioDeviceInfo;
    if-eqz v1, :cond_80

    .line 1342
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1343
    .local v3, "ports":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioPort;>;"
    const/4 v4, 0x1

    new-array v5, v4, [I

    .line 1344
    .local v5, "portGeneration":[I
    const/4 v6, 0x0

    .line 1345
    .local v6, "isEarpieceSupport":Z
    invoke-static {v3, v5}, Landroid/media/AudioSystem;->listAudioPorts(Ljava/util/ArrayList;[I)I

    move-result v7

    .line 1346
    .local v7, "status":I
    if-eqz v7, :cond_47

    .line 1347
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "listAudioPorts error "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " in configureHdmiPlugIntent"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1348
    return-void

    .line 1350
    :cond_47
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/media/AudioPort;

    .line 1351
    .local v9, "port":Landroid/media/AudioPort;
    instance-of v10, v9, Landroid/media/AudioDevicePort;

    if-nez v10, :cond_5c

    .line 1352
    goto :goto_4b

    .line 1354
    :cond_5c
    move-object v10, v9

    check-cast v10, Landroid/media/AudioDevicePort;

    .line 1355
    .local v10, "devicePort":Landroid/media/AudioDevicePort;
    invoke-virtual {v10}, Landroid/media/AudioDevicePort;->type()I

    move-result v11

    if-ne v11, v4, :cond_6c

    .line 1356
    const/4 v6, 0x1

    .line 1357
    const-string v4, "earpiece project found"

    invoke-static {v2, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1358
    goto :goto_6d

    .line 1360
    .end local v9    # "port":Landroid/media/AudioPort;
    .end local v10    # "devicePort":Landroid/media/AudioDevicePort;
    :cond_6c
    goto :goto_4b

    .line 1361
    :cond_6d
    :goto_6d
    invoke-virtual {v1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    .line 1362
    .local v4, "deviceType":I
    const/4 v8, 0x2

    if-ne v4, v8, :cond_80

    if-eqz v6, :cond_80

    .line 1363
    sget-boolean v8, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v8, :cond_7f

    .line 1364
    const-string v8, "restartScoInVoipCall - Speaker is ON,Skip SCO restart"

    invoke-static {v2, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1367
    :cond_7f
    return-void

    .line 1370
    .end local v3    # "ports":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioPort;>;"
    .end local v4    # "deviceType":I
    .end local v5    # "portGeneration":[I
    .end local v6    # "isEarpieceSupport":Z
    .end local v7    # "status":I
    :cond_80
    sget-boolean v3, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v3, :cond_89

    .line 1371
    const-string v3, "restartScoInVoipCall - restarting SCO,"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1373
    :cond_89
    const/16 v2, 0x64

    invoke-direct {p0, v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postRestartScoInCall(I)V

    .line 1374
    return-void
.end method

.method setBleCallVcSupportsAbsoluteVolume(Z)V
    .registers 3
    .param p1, "support"    # Z

    .line 743
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->setBleCallVcSupportsAbsoluteVolume(Z)V

    .line 744
    return-void
.end method

.method setBluetoothLeCgOn(ZLjava/lang/String;)V
    .registers 7
    .param p1, "on"    # Z
    .param p2, "eventSource"    # Ljava/lang/String;

    .line 367
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_26

    .line 368
    const-string v0, "AS.AudioDeviceBrokerExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setBluetoothLeCgOn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    :cond_26
    if-nez p1, :cond_2e

    .line 371
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->resetBluetoothLeCgOfApp()V

    goto :goto_6e

    .line 373
    :cond_2e
    invoke-direct {p0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->requestedCommunicationDevice()Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    .line 374
    .local v0, "attributes":Landroid/media/AudioDeviceAttributes;
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/BtHelperExt;->isVendorBeforeAndroidU()Z

    move-result v1

    if-eqz v1, :cond_6e

    if-eqz v0, :cond_6e

    .line 375
    invoke-virtual {v0}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v1

    const/16 v2, 0x1a

    if-eq v1, v2, :cond_6e

    .line 376
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v1, :cond_66

    .line 377
    const-string v1, "AS.AudioDeviceBrokerExt"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setBluetoothLeCgOn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ,current communication device is not ble, stop cg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :cond_66
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    const-string v2, "setBluetoothLeCgOn"

    invoke-virtual {v1, v2}, Lcom/mediatek/server/audio/BtHelperExt;->stopBluetoothLeCg(Ljava/lang/String;)Z

    .line 381
    return-void

    .line 384
    .end local v0    # "attributes":Landroid/media/AudioDeviceAttributes;
    :cond_6e
    :goto_6e
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 385
    :try_start_71
    iput-boolean p1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBluetoothLeCgOn:Z

    .line 386
    const/16 v1, 0x27

    const/4 v2, 0x2

    invoke-direct {p0, v1, v2, p2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 387
    monitor-exit v0

    .line 388
    return-void

    .line 387
    :catchall_7b
    move-exception v1

    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_71 .. :try_end_7d} :catchall_7b

    throw v1
.end method

.method setBluetoothLeOnInt(ZZLjava/lang/String;)V
    .registers 11
    .param p1, "on"    # Z
    .param p2, "fromLe"    # Z
    .param p3, "source"    # Ljava/lang/String;

    .line 1135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setBluetoothLeOnInt("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") from u/pid:"

    .line 1136
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1137
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " src:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1138
    .local v0, "eventSource":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1139
    :try_start_38
    iput-boolean p1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBluetoothLeDeviceStatus:Z

    .line 1143
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBrokerHandler:Landroid/os/Handler;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 1144
    if-eqz p1, :cond_5b

    .line 1150
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->onSetForceUseMethod:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceBroker:Ljava/lang/Object;

    .line 1151
    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v4, v5, v6, v0}, [Ljava/lang/Object;

    move-result-object v4

    .line 1150
    invoke-static {v2, v3, v4}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1154
    :cond_5b
    monitor-exit v1

    .line 1155
    return-void

    .line 1154
    :catchall_5d
    move-exception v2

    monitor-exit v1
    :try_end_5f
    .catchall {:try_start_38 .. :try_end_5f} :catchall_5d

    throw v2
.end method

.method setCommunicationRouteForStartCsClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;ILjava/lang/String;)V
    .registers 25
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "device"    # Landroid/media/AudioDeviceAttributes;
    .param p4, "LeCgAudioMode"    # I
    .param p5, "eventSource"    # Ljava/lang/String;

    .line 767
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v10, p4

    move-object/from16 v11, p5

    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    const-string v2, "AS.AudioDeviceBrokerExt"

    if-eqz v1, :cond_32

    .line 768
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setCommunicationRouteForStartCsClient: device: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " pid:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    :cond_32
    const/4 v1, 0x0

    .line 776
    .local v1, "prevClientDevice":Landroid/media/AudioDeviceAttributes;
    const/4 v3, 0x0

    .line 777
    .local v3, "uid":I
    invoke-static/range {p2 .. p2}, Landroid/os/Process;->getUidForPid(I)I

    move-result v12

    .line 778
    .end local v3    # "uid":I
    .local v12, "uid":I
    invoke-direct {v0, v12}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationRouteClientForUid(I)Ljava/lang/Object;

    move-result-object v3

    .line 779
    .local v3, "client":Ljava/lang/Object;
    const/4 v4, 0x0

    if-eqz v3, :cond_52

    .line 780
    const-string v5, "getDevice"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-static {v3, v5, v6}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 782
    .local v5, "getDeviceMethod":Ljava/lang/reflect/Method;
    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {v5, v3, v6}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v1, v6

    check-cast v1, Landroid/media/AudioDeviceAttributes;

    move-object v13, v1

    goto :goto_53

    .line 779
    .end local v5    # "getDeviceMethod":Ljava/lang/reflect/Method;
    :cond_52
    move-object v13, v1

    .line 786
    .end local v1    # "prevClientDevice":Landroid/media/AudioDeviceAttributes;
    .local v13, "prevClientDevice":Landroid/media/AudioDeviceAttributes;
    :goto_53
    iget-object v1, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mContext:Landroid/content/Context;

    const-string v5, "android.permission.MODIFY_PHONE_STATE"

    invoke-virtual {v1, v5, v8, v12}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v1

    const/4 v5, 0x1

    if-nez v1, :cond_60

    move v1, v5

    goto :goto_61

    :cond_60
    move v1, v4

    :goto_61
    move v14, v1

    .line 789
    .local v14, "isPrivileged":Z
    if-eqz v9, :cond_8c

    .line 790
    invoke-direct {v0, v7, v12, v9, v14}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->addCommunicationRouteClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;Z)Ljava/lang/Object;

    move-result-object v3

    .line 791
    if-nez v3, :cond_8a

    .line 792
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setCommunicationRouteForStartCsClient: could not add client for uid: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " and device: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 796
    :cond_8a
    move-object v15, v3

    goto :goto_8d

    .line 789
    :cond_8c
    move-object v15, v3

    .line 796
    .end local v3    # "client":Ljava/lang/Object;
    .local v15, "client":Ljava/lang/Object;
    :goto_8d
    if-nez v15, :cond_90

    .line 797
    return-void

    .line 799
    :cond_90
    iget-object v1, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/BtHelperExt;->getCgAudioMode()I

    move-result v6

    .line 800
    .local v6, "currentCgAudioMode":I
    iget-object v1, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeCgOn()Z

    move-result v16

    .line 806
    .local v16, "isCgOn":Z
    if-eqz v16, :cond_d6

    iget-object v1, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/BtHelperExt;->getCgAudioMode()I

    move-result v1

    if-eq v1, v10, :cond_d6

    .line 809
    const/4 v1, 0x4

    if-ne v6, v1, :cond_ae

    if-eqz v10, :cond_b3

    const/4 v3, 0x3

    if-eq v10, v3, :cond_b3

    :cond_ae
    const/4 v3, 0x5

    if-ne v6, v3, :cond_d3

    if-ne v10, v1, :cond_d3

    .line 815
    :cond_b3
    iget-object v1, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    const-string v2, "switchingCGModeChanging"

    invoke-virtual {v1, v2}, Lcom/mediatek/server/audio/BtHelperExt;->stopBluetoothLeCg(Ljava/lang/String;)Z

    .line 816
    new-instance v17, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v18, v6

    .end local v6    # "currentCgAudioMode":I
    .local v18, "currentCgAudioMode":I
    move-object/from16 v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;-><init>(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;ILjava/lang/String;)V

    .line 821
    .local v1, "leCgClientInfo":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;
    const/16 v2, 0xfa

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postRestartCgLater(ILcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;)V

    .line 822
    return-void

    .line 809
    .end local v1    # "leCgClientInfo":Lcom/mediatek/server/audio/AudioDeviceBrokerExt$LeCgClientInfo;
    .end local v18    # "currentCgAudioMode":I
    .restart local v6    # "currentCgAudioMode":I
    :cond_d3
    move/from16 v18, v6

    .end local v6    # "currentCgAudioMode":I
    .restart local v18    # "currentCgAudioMode":I
    goto :goto_d8

    .line 806
    .end local v18    # "currentCgAudioMode":I
    .restart local v6    # "currentCgAudioMode":I
    :cond_d6
    move/from16 v18, v6

    .line 825
    .end local v6    # "currentCgAudioMode":I
    .restart local v18    # "currentCgAudioMode":I
    :goto_d8
    if-nez v16, :cond_104

    .line 826
    iget-object v1, v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1, v10, v11}, Lcom/mediatek/server/audio/BtHelperExt;->startBluetoothLeCg(ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_104

    .line 827
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setCommunicationRouteForStartCsClient: failure to start BLE-CG for pid: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    if-eqz v13, :cond_fe

    .line 831
    invoke-direct {v0, v7, v12, v13, v14}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->addCommunicationRouteClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;Z)Ljava/lang/Object;

    goto :goto_101

    .line 833
    :cond_fe
    invoke-direct {v0, v7, v5}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->removeCommunicationRouteClient(Landroid/os/IBinder;Z)Ljava/lang/Object;

    .line 835
    :goto_101
    invoke-virtual {v0, v4}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postBroadcastLeCgConnectionState(I)V

    .line 838
    :cond_104
    const/16 v1, 0x27

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v11}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 839
    return-void
.end method

.method setCommunicationRouteForStopCsClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;ILjava/lang/String;)V
    .registers 12
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "device"    # Landroid/media/AudioDeviceAttributes;
    .param p4, "LeCgAudioMode"    # I
    .param p5, "eventSource"    # Ljava/lang/String;

    .line 846
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    const-string v1, "AS.AudioDeviceBrokerExt"

    if-eqz v0, :cond_1c

    .line 847
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCommunicationRouteForStopCsClient: device: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    :cond_1c
    if-nez p3, :cond_2b

    .line 851
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->removeCommunicationRouteClient(Landroid/os/IBinder;Z)Ljava/lang/Object;

    move-result-object v0

    .line 852
    .local v0, "client":Ljava/lang/Object;
    if-nez v0, :cond_2b

    .line 853
    const-string v2, "setCommunicationRouteForStopCsClient: client is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 854
    return-void

    .line 858
    .end local v0    # "client":Ljava/lang/Object;
    :cond_2b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeCgOn()Z

    move-result v0

    if-eqz v0, :cond_86

    .line 859
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getMode()I

    move-result v0

    .line 860
    .local v0, "mode":I
    const/4 v2, 0x0

    .line 861
    .local v2, "leAudioMode":I
    const/4 v3, 0x0

    .line 862
    .local v3, "mCurrModePid":I
    packed-switch v0, :pswitch_data_92

    goto :goto_43

    .line 867
    :pswitch_3f
    const/4 v2, 0x0

    goto :goto_43

    .line 864
    :pswitch_41
    const/4 v2, 0x3

    .line 865
    nop

    .line 870
    :goto_43
    iget-object v4, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v4}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getModePid()I

    move-result v3

    .line 871
    if-eqz v3, :cond_78

    if-eq p2, v3, :cond_78

    .line 872
    sget-boolean v4, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v4, :cond_77

    .line 873
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setCommunicationRouteForStopCsClient: mCurrModePid: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", pid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", skip stopping CG audio"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    :cond_77
    return-void

    .line 879
    :cond_78
    if-eqz v2, :cond_80

    .line 880
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1, p5, v2}, Lcom/mediatek/server/audio/BtHelperExt;->stopBluetoothLeCg(Ljava/lang/String;I)Z

    goto :goto_85

    .line 882
    :cond_80
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v1, p5}, Lcom/mediatek/server/audio/BtHelperExt;->stopBluetoothLeCg(Ljava/lang/String;)Z

    .line 884
    .end local v0    # "mode":I
    .end local v2    # "leAudioMode":I
    .end local v3    # "mCurrModePid":I
    :goto_85
    goto :goto_8b

    .line 885
    :cond_86
    const-string v0, "setCommunicationRouteForStopCsClient: Cg is already off"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 887
    :goto_8b
    const/16 v0, 0x27

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1, p5}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 888
    return-void

    :pswitch_data_92
    .packed-switch 0x2
        :pswitch_41
        :pswitch_3f
    .end packed-switch
.end method

.method setLeVcAbsoluteVolumeSupported(Z)V
    .registers 3
    .param p1, "supported"    # Z

    .line 1158
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/audio/BtHelperExt;->setLeVcAbsoluteVolumeSupported(Z)V

    .line 1159
    return-void
.end method

.method setPreferredDevicesForStrategySync(ILjava/util/List;)I
    .registers 4
    .param p1, "strategy"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/media/AudioDeviceAttributes;",
            ">;)I"
        }
    .end annotation

    .line 1301
    .local p2, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceInventoryExt:Lcom/mediatek/server/audio/AudioDeviceInventoryExt;

    invoke-virtual {v0, p1, p2}, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->setPreferredDevicesForStrategySync(ILjava/util/List;)I

    move-result v0

    return v0
.end method

.method startBluetoothLeCgForClient(Landroid/os/IBinder;IILjava/lang/String;)V
    .registers 13
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "LeAudioMode"    # I
    .param p4, "eventSource"    # Ljava/lang/String;

    .line 407
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_1c

    .line 408
    const-string v0, "AS.AudioDeviceBrokerExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startBluetoothLeCsForClient_Sync, pid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    :cond_1c
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 412
    :try_start_1f
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_39

    .line 413
    :try_start_22
    new-instance v5, Landroid/media/AudioDeviceAttributes;

    const-string v2, ""

    const/high16 v3, 0x20000000

    invoke-direct {v5, v3, v2}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    .line 415
    .local v5, "device":Landroid/media/AudioDeviceAttributes;
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v6, p3

    move-object v7, p4

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setCommunicationRouteForStartCsClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;ILjava/lang/String;)V

    .line 416
    .end local v5    # "device":Landroid/media/AudioDeviceAttributes;
    monitor-exit v1
    :try_end_34
    .catchall {:try_start_22 .. :try_end_34} :catchall_36

    .line 417
    :try_start_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_39

    .line 418
    return-void

    .line 416
    :catchall_36
    move-exception v2

    :try_start_37
    monitor-exit v1
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "cb":Landroid/os/IBinder;
    .end local p2    # "pid":I
    .end local p3    # "LeAudioMode":I
    .end local p4    # "eventSource":Ljava/lang/String;
    :try_start_38
    throw v2

    .line 417
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "cb":Landroid/os/IBinder;
    .restart local p2    # "pid":I
    .restart local p3    # "LeAudioMode":I
    .restart local p4    # "eventSource":Ljava/lang/String;
    :catchall_39
    move-exception v1

    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_39

    throw v1
.end method

.method stopBluetoothLeCgForClient(Landroid/os/IBinder;ILjava/lang/String;)Z
    .registers 21
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "eventSource"    # Ljava/lang/String;

    .line 446
    move-object/from16 v7, p0

    move/from16 v8, p2

    move-object/from16 v9, p3

    const/4 v10, 0x1

    .line 447
    .local v10, "status":Z
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_23

    .line 448
    const-string v0, "AS.AudioDeviceBrokerExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopBluetoothLeCgForClient, pid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    :cond_23
    iget-object v11, v7, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mSetModeLock:Ljava/lang/Object;

    monitor-enter v11

    .line 452
    :try_start_26
    iget-object v12, v7, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mDeviceStateLock:Ljava/lang/Object;

    monitor-enter v12
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_101

    .line 453
    :try_start_29
    invoke-static/range {p2 .. p2}, Landroid/os/Process;->getUidForPid(I)I

    move-result v0

    .line 454
    .local v0, "uid":I
    invoke-direct {v7, v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getCommunicationRouteClientForUid(I)Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    .line 455
    .local v13, "client":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 456
    .local v1, "leCGStatus":Z
    const/4 v14, 0x0

    .line 457
    .local v14, "mIsSpeakerOn":Z
    const/4 v2, 0x0

    .line 458
    .local v2, "mDevice":Landroid/media/AudioDeviceAttributes;
    const/4 v3, 0x0

    if-eqz v13, :cond_ca

    .line 459
    const-string v4, "getDevice"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-static {v13, v4, v5}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 461
    .local v4, "getDeviceMethod":Ljava/lang/reflect/Method;
    new-array v5, v3, [Ljava/lang/Object;

    .line 462
    invoke-static {v4, v13, v5}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/media/AudioDeviceAttributes;

    move-object v2, v5

    .line 473
    if-eqz v2, :cond_54

    .line 474
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v5

    const/16 v6, 0x1a

    if-ne v5, v6, :cond_54

    .line 475
    const/4 v1, 0x1

    .line 477
    :cond_54
    if-eqz v2, :cond_c6

    .line 478
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_c6

    iget-object v5, v7, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    .line 479
    invoke-virtual {v5}, Lcom/mediatek/server/audio/BtHelperExt;->isBluetoothLeCgOn()Z

    move-result v5

    if-eqz v5, :cond_c6

    .line 480
    iget-object v5, v7, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    invoke-virtual {v5}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getModePid()I

    move-result v5

    .line 481
    .local v5, "currModePid":I
    if-eqz v5, :cond_9f

    if-eq v8, v5, :cond_9f

    .line 482
    sget-boolean v6, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v6, :cond_9b

    .line 483
    const-string v6, "AS.AudioDeviceBrokerExt"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stopBluetoothLeCgForClient: mCurrModePid: "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, ", pid="

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, ", skip stopping CG audio"

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    :cond_9b
    monitor-exit v12
    :try_end_9c
    .catchall {:try_start_29 .. :try_end_9c} :catchall_fe

    :try_start_9c
    monitor-exit v11
    :try_end_9d
    .catchall {:try_start_9c .. :try_end_9d} :catchall_101

    const/4 v3, 0x0

    return v3

    .line 489
    :cond_9f
    :try_start_9f
    const-string v3, "AS.AudioDeviceBrokerExt"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "stopBluetoothLeCgForClient, preferred device is speaker,turn off CG, pid: "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    iget-object v3, v7, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->mBtHelperExt:Lcom/mediatek/server/audio/BtHelperExt;

    invoke-virtual {v3, v9}, Lcom/mediatek/server/audio/BtHelperExt;->stopBluetoothLeCg(Ljava/lang/String;)Z

    .line 492
    const/16 v3, 0x27

    const/4 v6, 0x2

    invoke-direct {v7, v3, v6, v9}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->sendLMsgNoDelay(IILjava/lang/Object;)V

    .line 494
    monitor-exit v12
    :try_end_c3
    .catchall {:try_start_9f .. :try_end_c3} :catchall_fe

    :try_start_c3
    monitor-exit v11
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_101

    const/4 v3, 0x1

    return v3

    .line 497
    .end local v4    # "getDeviceMethod":Ljava/lang/reflect/Method;
    .end local v5    # "currModePid":I
    :cond_c6
    move v15, v1

    move-object/from16 v16, v2

    goto :goto_cd

    .line 458
    :cond_ca
    move v15, v1

    move-object/from16 v16, v2

    .line 497
    .end local v1    # "leCGStatus":Z
    .end local v2    # "mDevice":Landroid/media/AudioDeviceAttributes;
    .local v15, "leCGStatus":Z
    .local v16, "mDevice":Landroid/media/AudioDeviceAttributes;
    :goto_cd
    if-eqz v13, :cond_e2

    if-nez v15, :cond_d2

    goto :goto_e2

    .line 505
    :cond_d2
    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v6, p3

    :try_start_dc
    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setCommunicationRouteForStopCsClient(Landroid/os/IBinder;ILandroid/media/AudioDeviceAttributes;ILjava/lang/String;)V

    .line 507
    .end local v0    # "uid":I
    .end local v13    # "client":Ljava/lang/Object;
    .end local v14    # "mIsSpeakerOn":Z
    .end local v15    # "leCGStatus":Z
    .end local v16    # "mDevice":Landroid/media/AudioDeviceAttributes;
    monitor-exit v12
    :try_end_e0
    .catchall {:try_start_dc .. :try_end_e0} :catchall_fe

    .line 508
    :try_start_e0
    monitor-exit v11
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_101

    .line 509
    return v10

    .line 498
    .restart local v0    # "uid":I
    .restart local v13    # "client":Ljava/lang/Object;
    .restart local v14    # "mIsSpeakerOn":Z
    .restart local v15    # "leCGStatus":Z
    .restart local v16    # "mDevice":Landroid/media/AudioDeviceAttributes;
    :cond_e2
    :goto_e2
    :try_start_e2
    const-string v1, "AS.AudioDeviceBrokerExt"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stopBluetoothLeCgForClient CG is OFF,failed, pid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    monitor-exit v12
    :try_end_fb
    .catchall {:try_start_e2 .. :try_end_fb} :catchall_fe

    :try_start_fb
    monitor-exit v11
    :try_end_fc
    .catchall {:try_start_fb .. :try_end_fc} :catchall_101

    const/4 v1, 0x0

    return v1

    .line 507
    .end local v0    # "uid":I
    .end local v13    # "client":Ljava/lang/Object;
    .end local v14    # "mIsSpeakerOn":Z
    .end local v15    # "leCGStatus":Z
    .end local v16    # "mDevice":Landroid/media/AudioDeviceAttributes;
    :catchall_fe
    move-exception v0

    :try_start_ff
    monitor-exit v12
    :try_end_100
    .catchall {:try_start_ff .. :try_end_100} :catchall_fe

    .end local v10    # "status":Z
    .end local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .end local p1    # "cb":Landroid/os/IBinder;
    .end local p2    # "pid":I
    .end local p3    # "eventSource":Ljava/lang/String;
    :try_start_100
    throw v0

    .line 508
    .restart local v10    # "status":Z
    .restart local p0    # "this":Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .restart local p1    # "cb":Landroid/os/IBinder;
    .restart local p2    # "pid":I
    .restart local p3    # "eventSource":Ljava/lang/String;
    :catchall_101
    move-exception v0

    monitor-exit v11
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_101

    throw v0
.end method

.method stopBluetoothLeCgForClientLater(Landroid/os/IBinder;ILjava/lang/String;)V
    .registers 4
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "eventSource"    # Ljava/lang/String;

    .line 442
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->PoststopBluetoothLeCgForClientLater(Landroid/os/IBinder;ILjava/lang/String;)V

    .line 443
    return-void
.end method
