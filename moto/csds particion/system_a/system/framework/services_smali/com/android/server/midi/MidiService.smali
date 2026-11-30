.class public Lcom/android/server/midi/MidiService;
.super Landroid/media/midi/IMidiManager$Stub;
.source "MidiService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/midi/MidiService$Client;,
        Lcom/android/server/midi/MidiService$Device;,
        Lcom/android/server/midi/MidiService$DeviceConnection;,
        Lcom/android/server/midi/MidiService$Lifecycle;
    }
.end annotation


# static fields
.field private static final EMPTY_DEVICE_INFO_ARRAY:[Landroid/media/midi/MidiDeviceInfo;

.field private static final EMPTY_STRING_ARRAY:[Ljava/lang/String;

.field private static final MAX_CONNECTIONS_PER_CLIENT:I = 0x40

.field private static final MAX_DEVICE_SERVERS_PER_UID:I = 0x10

.field private static final MAX_LISTENERS_PER_CLIENT:I = 0x10

.field private static final MIDI_LEGACY_STRING:Ljava/lang/String; = "MIDI 1.0"

.field private static final MIDI_SERVICE:Ljava/util/UUID;

.field private static final MIDI_UNIVERSAL_STRING:Ljava/lang/String; = "MIDI 2.0"

.field private static final TAG:Ljava/lang/String; = "MidiService"


# instance fields
.field private final mBleMidiDeviceMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothDevice;",
            "Landroid/media/midi/MidiDevice;",
            ">;"
        }
    .end annotation
.end field

.field private final mBleMidiReceiver:Landroid/content/BroadcastReceiver;

.field private final mBluetoothDevices:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/bluetooth/BluetoothDevice;",
            "Lcom/android/server/midi/MidiService$Device;",
            ">;"
        }
    .end annotation
.end field

.field private mBluetoothServiceUid:I

.field private final mClients:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/midi/MidiService$Client;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private final mDevicesByInfo:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/media/midi/MidiDeviceInfo;",
            "Lcom/android/server/midi/MidiService$Device;",
            ">;"
        }
    .end annotation
.end field

.field private final mDevicesByServer:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/midi/MidiService$Device;",
            ">;"
        }
    .end annotation
.end field

.field private mNextDeviceId:I

.field private final mNonMidiUUIDs:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/os/ParcelUuid;",
            ">;"
        }
    .end annotation
.end field

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mPackageMonitor:Lcom/android/internal/content/PackageMonitor;

.field private final mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsbMidiLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mUsbMidiLock:Ljava/lang/Object;

.field private final mUsbMidiUniversalDeviceInUse:Ljava/util/HashSet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsbMidiLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBleMidiDeviceMap(Lcom/android/server/midi/MidiService;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/midi/MidiService;->mBleMidiDeviceMap:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBluetoothDevices(Lcom/android/server/midi/MidiService;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/midi/MidiService;->mBluetoothDevices:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBluetoothServiceUid(Lcom/android/server/midi/MidiService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/midi/MidiService;->mBluetoothServiceUid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmClients(Lcom/android/server/midi/MidiService;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/midi/MidiService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/midi/MidiService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDevicesByInfo(Lcom/android/server/midi/MidiService;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDevicesByServer(Lcom/android/server/midi/MidiService;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/midi/MidiService;->mDevicesByServer:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsbMidiLock(Lcom/android/server/midi/MidiService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$maddPackageDeviceServers(Lcom/android/server/midi/MidiService;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/midi/MidiService;->addPackageDeviceServers(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseBluetoothDevice(Lcom/android/server/midi/MidiService;Landroid/bluetooth/BluetoothDevice;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->closeBluetoothDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdumpUuids(Lcom/android/server/midi/MidiService;Landroid/bluetooth/BluetoothDevice;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->dumpUuids(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhasNonMidiUuids(Lcom/android/server/midi/MidiService;Landroid/bluetooth/BluetoothDevice;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->hasNonMidiUuids(Landroid/bluetooth/BluetoothDevice;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misBLEMIDIDevice(Lcom/android/server/midi/MidiService;Landroid/bluetooth/BluetoothDevice;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->isBLEMIDIDevice(Landroid/bluetooth/BluetoothDevice;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misUmpDevice(Lcom/android/server/midi/MidiService;Landroid/media/midi/MidiDeviceInfo;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->isUmpDevice(Landroid/media/midi/MidiDeviceInfo;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monStartOrUnlockUser(Lcom/android/server/midi/MidiService;Lcom/android/server/SystemService$TargetUser;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/midi/MidiService;->onStartOrUnlockUser(Lcom/android/server/SystemService$TargetUser;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenBluetoothDevice(Lcom/android/server/midi/MidiService;Landroid/bluetooth/BluetoothDevice;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->openBluetoothDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveDeviceLocked(Lcom/android/server/midi/MidiService;Lcom/android/server/midi/MidiService$Device;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->removeDeviceLocked(Lcom/android/server/midi/MidiService$Device;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremovePackageDeviceServers(Lcom/android/server/midi/MidiService;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/midi/MidiService;->removePackageDeviceServers(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdumpIntentExtras(Landroid/content/Intent;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/midi/MidiService;->dumpIntentExtras(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisBleTransport(Landroid/content/Intent;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/midi/MidiService;->isBleTransport(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 181
    const-string v0, "03B80E5A-EDE8-4B33-A751-6CE34EC4C700"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/android/server/midi/MidiService;->MIDI_SERVICE:Ljava/util/UUID;

    .line 1074
    const/4 v0, 0x0

    new-array v1, v0, [Landroid/media/midi/MidiDeviceInfo;

    sput-object v1, Lcom/android/server/midi/MidiService;->EMPTY_DEVICE_INFO_ARRAY:[Landroid/media/midi/MidiDeviceInfo;

    .line 1403
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/server/midi/MidiService;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    .line 946
    invoke-direct {p0}, Landroid/media/midi/IMidiManager$Stub;-><init>()V

    .line 141
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    .line 144
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    .line 148
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/midi/MidiService;->mBluetoothDevices:Ljava/util/HashMap;

    .line 151
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/midi/MidiService;->mBleMidiDeviceMap:Ljava/util/HashMap;

    .line 155
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/midi/MidiService;->mDevicesByServer:Ljava/util/HashMap;

    .line 158
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/midi/MidiService;->mNextDeviceId:I

    .line 167
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLock:Ljava/lang/Object;

    .line 170
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    .line 175
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mUsbMidiUniversalDeviceInUse:Ljava/util/HashSet;

    .line 184
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    .line 188
    new-instance v1, Lcom/android/server/midi/MidiService$1;

    invoke-direct {v1, p0}, Lcom/android/server/midi/MidiService$1;-><init>(Lcom/android/server/midi/MidiService;)V

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mPackageMonitor:Lcom/android/internal/content/PackageMonitor;

    .line 863
    new-instance v1, Lcom/android/server/midi/MidiService$2;

    invoke-direct {v1, p0}, Lcom/android/server/midi/MidiService$2;-><init>(Lcom/android/server/midi/MidiService;)V

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mBleMidiReceiver:Landroid/content/BroadcastReceiver;

    .line 947
    iput-object p1, p0, Lcom/android/server/midi/MidiService;->mContext:Landroid/content/Context;

    .line 948
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 949
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    iput-object v1, p0, Lcom/android/server/midi/MidiService;->mUserManager:Landroid/os/UserManager;

    .line 950
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mPackageMonitor:Lcom/android/internal/content/PackageMonitor;

    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    sget-object v4, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/android/internal/content/PackageMonitor;->register(Landroid/content/Context;Landroid/os/Looper;Landroid/os/UserHandle;Z)V

    .line 962
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/midi/MidiService;->mBluetoothServiceUid:I

    .line 964
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->A2DP_SINK:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 965
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->A2DP_SOURCE:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 966
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->ADV_AUDIO_DIST:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 967
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->AVRCP_CONTROLLER:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 968
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->HFP:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 969
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->HSP:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 970
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->HID:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 971
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->LE_AUDIO:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 972
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->HOGP:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 973
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    sget-object v1, Landroid/bluetooth/BluetoothUuid;->HEARING_AID:Landroid/os/ParcelUuid;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 976
    return-void
.end method

.method private addDeviceLocked(III[Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;Landroid/media/midi/IMidiDeviceServer;Landroid/content/pm/ServiceInfo;ZIII)Landroid/media/midi/MidiDeviceInfo;
    .registers 32
    .param p1, "type"    # I
    .param p2, "numInputPorts"    # I
    .param p3, "numOutputPorts"    # I
    .param p4, "inputPortNames"    # [Ljava/lang/String;
    .param p5, "outputPortNames"    # [Ljava/lang/String;
    .param p6, "properties"    # Landroid/os/Bundle;
    .param p7, "server"    # Landroid/media/midi/IMidiDeviceServer;
    .param p8, "serviceInfo"    # Landroid/content/pm/ServiceInfo;
    .param p9, "isPrivate"    # Z
    .param p10, "uid"    # I
    .param p11, "defaultProtocol"    # I
    .param p12, "userId"    # I

    .line 1311
    move-object/from16 v8, p0

    move/from16 v7, p1

    move-object/from16 v6, p7

    move/from16 v5, p10

    const-string v0, "MidiService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addDeviceLocked() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " userId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v4, p12

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1314
    const/4 v0, 0x0

    .line 1315
    .local v0, "deviceCountForApp":I
    iget-object v1, v8, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v0

    .end local v0    # "deviceCountForApp":I
    .local v3, "deviceCountForApp":I
    :goto_3c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/midi/MidiService$Device;

    .line 1316
    .local v0, "device":Lcom/android/server/midi/MidiService$Device;
    invoke-virtual {v0}, Lcom/android/server/midi/MidiService$Device;->getUid()I

    move-result v2

    if-ne v2, v5, :cond_50

    .line 1317
    add-int/lit8 v3, v3, 0x1

    .line 1319
    .end local v0    # "device":Lcom/android/server/midi/MidiService$Device;
    :cond_50
    goto :goto_3c

    .line 1320
    :cond_51
    const/16 v0, 0x10

    if-ge v3, v0, :cond_f2

    .line 1326
    iget v11, v8, Lcom/android/server/midi/MidiService;->mNextDeviceId:I

    add-int/lit8 v0, v11, 0x1

    iput v0, v8, Lcom/android/server/midi/MidiService;->mNextDeviceId:I

    .line 1327
    .local v11, "id":I
    new-instance v0, Landroid/media/midi/MidiDeviceInfo;

    move-object v9, v0

    move/from16 v10, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    move-object/from16 v16, p6

    move/from16 v17, p9

    move/from16 v18, p11

    invoke-direct/range {v9 .. v18}, Landroid/media/midi/MidiDeviceInfo;-><init>(IIII[Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;ZI)V

    .line 1331
    .local v9, "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    if-eqz v6, :cond_83

    .line 1333
    :try_start_73
    invoke-interface {v6, v9}, Landroid/media/midi/IMidiDeviceServer;->setDeviceInfo(Landroid/media/midi/MidiDeviceInfo;)V
    :try_end_76
    .catch Landroid/os/RemoteException; {:try_start_73 .. :try_end_76} :catch_77

    .line 1337
    goto :goto_83

    .line 1334
    :catch_77
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .line 1335
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "MidiService"

    const-string v2, "RemoteException in setDeviceInfo()"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1336
    const/4 v1, 0x0

    return-object v1

    .line 1340
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_83
    :goto_83
    const/4 v0, 0x0

    .line 1341
    .local v0, "device":Lcom/android/server/midi/MidiService$Device;
    const/4 v1, 0x0

    .line 1342
    .local v1, "bluetoothDevice":Landroid/bluetooth/BluetoothDevice;
    const/4 v2, 0x3

    if-ne v7, v2, :cond_a5

    .line 1343
    const-string v2, "bluetooth_device"

    const-class v10, Landroid/bluetooth/BluetoothDevice;

    move-object/from16 v12, p6

    invoke-virtual {v12, v2, v10}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 1345
    iget-object v2, v8, Lcom/android/server/midi/MidiService;->mBluetoothDevices:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lcom/android/server/midi/MidiService$Device;

    .line 1346
    if-eqz v0, :cond_a3

    .line 1347
    invoke-virtual {v0, v9}, Lcom/android/server/midi/MidiService$Device;->setDeviceInfo(Landroid/media/midi/MidiDeviceInfo;)V

    .line 1350
    :cond_a3
    move-object v10, v1

    goto :goto_a8

    .line 1342
    :cond_a5
    move-object/from16 v12, p6

    move-object v10, v1

    .line 1350
    .end local v1    # "bluetoothDevice":Landroid/bluetooth/BluetoothDevice;
    .local v10, "bluetoothDevice":Landroid/bluetooth/BluetoothDevice;
    :goto_a8
    if-nez v0, :cond_c0

    .line 1351
    new-instance v13, Lcom/android/server/midi/MidiService$Device;

    move-object v1, v13

    move-object/from16 v2, p0

    move v14, v3

    .end local v3    # "deviceCountForApp":I
    .local v14, "deviceCountForApp":I
    move-object/from16 v3, p7

    move-object v4, v9

    move v15, v5

    move-object/from16 v5, p8

    move/from16 v6, p10

    move/from16 v7, p12

    invoke-direct/range {v1 .. v7}, Lcom/android/server/midi/MidiService$Device;-><init>(Lcom/android/server/midi/MidiService;Landroid/media/midi/IMidiDeviceServer;Landroid/media/midi/MidiDeviceInfo;Landroid/content/pm/ServiceInfo;II)V

    move-object v0, v13

    move-object v1, v0

    goto :goto_c3

    .line 1350
    .end local v14    # "deviceCountForApp":I
    .restart local v3    # "deviceCountForApp":I
    :cond_c0
    move v14, v3

    move v15, v5

    .end local v3    # "deviceCountForApp":I
    .restart local v14    # "deviceCountForApp":I
    move-object v1, v0

    .line 1353
    .end local v0    # "device":Lcom/android/server/midi/MidiService$Device;
    .local v1, "device":Lcom/android/server/midi/MidiService$Device;
    :goto_c3
    iget-object v0, v8, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v0, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1354
    if-eqz v10, :cond_cf

    .line 1355
    iget-object v0, v8, Lcom/android/server/midi/MidiService;->mBluetoothDevices:Ljava/util/HashMap;

    invoke-virtual {v0, v10, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1358
    :cond_cf
    iget-object v2, v8, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    monitor-enter v2

    .line 1359
    :try_start_d2
    iget-object v0, v8, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_dc
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ee

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/midi/MidiService$Client;

    .line 1360
    .local v3, "c":Lcom/android/server/midi/MidiService$Client;
    invoke-virtual {v3, v1}, Lcom/android/server/midi/MidiService$Client;->deviceAdded(Lcom/android/server/midi/MidiService$Device;)V

    .line 1361
    .end local v3    # "c":Lcom/android/server/midi/MidiService$Client;
    goto :goto_dc

    .line 1362
    :catchall_ec
    move-exception v0

    goto :goto_f0

    :cond_ee
    monitor-exit v2

    .line 1364
    return-object v9

    .line 1362
    :goto_f0
    monitor-exit v2
    :try_end_f1
    .catchall {:try_start_d2 .. :try_end_f1} :catchall_ec

    throw v0

    .line 1321
    .end local v1    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local v9    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .end local v10    # "bluetoothDevice":Landroid/bluetooth/BluetoothDevice;
    .end local v11    # "id":I
    .end local v14    # "deviceCountForApp":I
    .local v3, "deviceCountForApp":I
    :cond_f2
    move v15, v5

    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "too many MIDI devices already created for UID = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private addLegacyPackageDeviceServer(Landroid/content/pm/ServiceInfo;I)V
    .registers 29
    .param p1, "serviceInfo"    # Landroid/content/pm/ServiceInfo;
    .param p2, "userId"    # I

    .line 1406
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    const/4 v1, 0x0

    .line 1409
    .local v1, "parser":Landroid/content/res/XmlResourceParser;
    if-nez v15, :cond_1a

    .line 1410
    :try_start_7
    const-string v0, "MidiService"

    const-string v2, "Skipping null service info"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_e} :catch_17
    .catchall {:try_start_7 .. :try_end_e} :catchall_14

    .line 1541
    if-eqz v1, :cond_13

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1411
    :cond_13
    return-void

    .line 1541
    :catchall_14
    move-exception v0

    goto/16 :goto_2b3

    .line 1538
    :catch_17
    move-exception v0

    goto/16 :goto_290

    .line 1415
    :cond_1a
    :try_start_1a
    const-string v0, "android.permission.BIND_MIDI_DEVICE_SERVICE"

    iget-object v2, v15, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_22} :catch_17
    .catchall {:try_start_1a .. :try_end_22} :catchall_14

    if-nez v0, :cond_2a

    .line 1541
    if-eqz v1, :cond_29

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1417
    :cond_29
    return-void

    .line 1419
    :cond_2a
    :try_start_2a
    iget-object v0, v14, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v2, "android.media.midi.MidiDeviceService"

    invoke-virtual {v15, v0, v2}, Landroid/content/pm/ServiceInfo;->loadXmlMetaData(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object v0
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_32} :catch_17
    .catchall {:try_start_2a .. :try_end_32} :catchall_14

    move-object v13, v0

    .line 1421
    .end local v1    # "parser":Landroid/content/res/XmlResourceParser;
    .local v13, "parser":Landroid/content/res/XmlResourceParser;
    if-nez v13, :cond_4b

    .line 1422
    :try_start_35
    const-string v0, "MidiService"

    const-string/jumbo v1, "loading xml metadata failed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_3d} :catch_47
    .catchall {:try_start_35 .. :try_end_3d} :catchall_43

    .line 1541
    if-eqz v13, :cond_42

    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1423
    :cond_42
    return-void

    .line 1541
    :catchall_43
    move-exception v0

    move-object v1, v13

    goto/16 :goto_2b3

    .line 1538
    :catch_47
    move-exception v0

    move-object v1, v13

    goto/16 :goto_290

    .line 1426
    :cond_4b
    const/4 v0, 0x0

    .line 1427
    .local v0, "properties":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 1428
    .local v1, "numInputPorts":I
    const/4 v2, 0x0

    .line 1429
    .local v2, "numOutputPorts":I
    const/4 v3, 0x0

    .line 1430
    .local v3, "isPrivate":Z
    :try_start_4f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v4

    .line 1431
    .local v12, "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v4

    move-object/from16 v16, v0

    move/from16 v17, v1

    move/from16 v18, v2

    move/from16 v19, v3

    .line 1434
    .end local v0    # "properties":Landroid/os/Bundle;
    .end local v1    # "numInputPorts":I
    .end local v2    # "numOutputPorts":I
    .end local v3    # "isPrivate":Z
    .local v10, "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v16, "properties":Landroid/os/Bundle;
    .local v17, "numInputPorts":I
    .local v18, "numOutputPorts":I
    .local v19, "isPrivate":Z
    :goto_63
    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_67} :catch_237
    .catchall {:try_start_4f .. :try_end_67} :catchall_230

    move v9, v0

    .line 1435
    .local v9, "eventType":I
    const/4 v0, 0x1

    if-ne v9, v0, :cond_71

    .line 1436
    nop

    .line 1541
    .end local v9    # "eventType":I
    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v16    # "properties":Landroid/os/Bundle;
    .end local v17    # "numInputPorts":I
    .end local v18    # "numOutputPorts":I
    .end local v19    # "isPrivate":Z
    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->close()V

    goto/16 :goto_2b2

    .line 1437
    .restart local v9    # "eventType":I
    .restart local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v16    # "properties":Landroid/os/Bundle;
    .restart local v17    # "numInputPorts":I
    .restart local v18    # "numOutputPorts":I
    .restart local v19    # "isPrivate":Z
    :cond_71
    const/4 v0, 0x2

    if-ne v9, v0, :cond_18a

    .line 1438
    :try_start_74
    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1439
    .local v0, "tagName":Ljava/lang/String;
    const-string v1, "device"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e2

    .line 1440
    if-eqz v16, :cond_a3

    .line 1441
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "nested <device> elements in metadata for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1443
    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    goto/16 :goto_262

    .line 1445
    :cond_a3
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1446
    .end local v16    # "properties":Landroid/os/Bundle;
    .local v1, "properties":Landroid/os/Bundle;
    const-string/jumbo v2, "service_info"

    invoke-virtual {v1, v2, v15}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1447
    const/16 v17, 0x0

    .line 1448
    const/16 v18, 0x0

    .line 1449
    const/4 v2, 0x0

    .line 1451
    .end local v19    # "isPrivate":Z
    .local v2, "isPrivate":Z
    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result v3

    .line 1452
    .local v3, "count":I
    const/4 v4, 0x0

    move/from16 v19, v2

    .end local v2    # "isPrivate":Z
    .local v4, "i":I
    .restart local v19    # "isPrivate":Z
    :goto_ba
    if-ge v4, v3, :cond_dd

    .line 1453
    invoke-interface {v13, v4}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    .line 1454
    .local v2, "name":Ljava/lang/String;
    invoke-interface {v13, v4}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 1455
    .local v5, "value":Ljava/lang/String;
    const-string/jumbo v6, "private"

    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d7

    .line 1456
    const-string/jumbo v6, "true"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    move/from16 v19, v6

    goto :goto_da

    .line 1458
    :cond_d7
    invoke-virtual {v1, v2, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1452
    .end local v2    # "name":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/String;
    :goto_da
    add-int/lit8 v4, v4, 0x1

    goto :goto_ba

    :cond_dd
    nop

    .line 1461
    .end local v3    # "count":I
    .end local v4    # "i":I
    move-object/from16 v16, v1

    goto/16 :goto_182

    .end local v1    # "properties":Landroid/os/Bundle;
    .restart local v16    # "properties":Landroid/os/Bundle;
    :cond_e2
    const-string/jumbo v1, "input-port"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_133

    .line 1462
    if-nez v16, :cond_10d

    .line 1463
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<input-port> outside of <device> in metadata for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1465
    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    goto/16 :goto_262

    .line 1467
    :cond_10d
    add-int/lit8 v17, v17, 0x1

    .line 1469
    const/4 v1, 0x0

    .line 1470
    .local v1, "portName":Ljava/lang/String;
    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result v2

    .line 1471
    .local v2, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_115
    if-ge v3, v2, :cond_12e

    .line 1472
    invoke-interface {v13, v3}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 1473
    .local v4, "name":Ljava/lang/String;
    invoke-interface {v13, v3}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 1474
    .restart local v5    # "value":Ljava/lang/String;
    const-string/jumbo v6, "name"

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_12a

    .line 1475
    move-object v1, v5

    .line 1476
    goto :goto_12e

    .line 1474
    :cond_12a
    nop

    .line 1471
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_115

    .line 1479
    .end local v3    # "i":I
    :cond_12e
    :goto_12e
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1480
    nop

    .end local v1    # "portName":Ljava/lang/String;
    .end local v2    # "count":I
    goto :goto_182

    :cond_133
    const-string/jumbo v1, "output-port"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_182

    .line 1481
    if-nez v16, :cond_15e

    .line 1482
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<output-port> outside of <device> in metadata for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1484
    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    goto/16 :goto_262

    .line 1486
    :cond_15e
    add-int/lit8 v18, v18, 0x1

    .line 1488
    const/4 v1, 0x0

    .line 1489
    .restart local v1    # "portName":Ljava/lang/String;
    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result v2

    .line 1490
    .restart local v2    # "count":I
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_166
    if-ge v3, v2, :cond_17f

    .line 1491
    invoke-interface {v13, v3}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 1492
    .restart local v4    # "name":Ljava/lang/String;
    invoke-interface {v13, v3}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 1493
    .restart local v5    # "value":Ljava/lang/String;
    const-string/jumbo v6, "name"

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17b

    .line 1494
    move-object v1, v5

    .line 1495
    goto :goto_17f

    .line 1493
    :cond_17b
    nop

    .line 1490
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_166

    .line 1498
    .end local v3    # "i":I
    :cond_17f
    :goto_17f
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_182
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_182} :catch_47
    .catchall {:try_start_74 .. :try_end_182} :catchall_43

    .line 1500
    .end local v0    # "tagName":Ljava/lang/String;
    .end local v1    # "portName":Ljava/lang/String;
    .end local v2    # "count":I
    :cond_182
    :goto_182
    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    goto/16 :goto_288

    :cond_18a
    const/4 v0, 0x3

    if-ne v9, v0, :cond_280

    .line 1501
    :try_start_18d
    invoke-interface {v13}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    .line 1502
    .local v8, "tagName":Ljava/lang/String;
    const-string v0, "device"

    invoke-virtual {v0, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_198
    .catch Ljava/lang/Exception; {:try_start_18d .. :try_end_198} :catch_237
    .catchall {:try_start_18d .. :try_end_198} :catchall_230

    if-eqz v0, :cond_275

    .line 1503
    if-eqz v16, :cond_26a

    .line 1504
    if-nez v17, :cond_1c0

    if-nez v18, :cond_1c0

    .line 1505
    :try_start_1a0
    const-string v0, "MidiService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<device> with no ports in metadata for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b8
    .catch Ljava/lang/Exception; {:try_start_1a0 .. :try_end_1b8} :catch_47
    .catchall {:try_start_1a0 .. :try_end_1b8} :catchall_43

    .line 1507
    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    goto/16 :goto_262

    .line 1512
    :cond_1c0
    :try_start_1c0
    iget-object v0, v14, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    iget-object v1, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    move/from16 v7, p2

    invoke-virtual {v0, v1, v2, v7}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 1514
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget v11, v0, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_1cd
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c0 .. :try_end_1cd} :catch_23d
    .catch Ljava/lang/Exception; {:try_start_1c0 .. :try_end_1cd} :catch_237
    .catchall {:try_start_1c0 .. :try_end_1cd} :catchall_230

    .line 1519
    .end local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .local v11, "uid":I
    nop

    .line 1521
    :try_start_1ce
    iget-object v6, v14, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v6
    :try_end_1d1
    .catch Ljava/lang/Exception; {:try_start_1ce .. :try_end_1d1} :catch_237
    .catchall {:try_start_1ce .. :try_end_1d1} :catchall_230

    .line 1522
    :try_start_1d1
    sget-object v0, Lcom/android/server/midi/MidiService;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 1524
    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, [Ljava/lang/String;

    sget-object v0, Lcom/android/server/midi/MidiService;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 1525
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_1e2
    .catchall {:try_start_1d1 .. :try_end_1e2} :catchall_221

    .line 1522
    const/4 v2, 0x2

    const/16 v20, 0x0

    const/16 v21, -0x1

    move-object/from16 v1, p0

    move/from16 v3, v17

    move/from16 v4, v18

    move-object/from16 v22, v6

    move-object v6, v0

    move-object/from16 v7, v16

    move-object/from16 v23, v8

    .end local v8    # "tagName":Ljava/lang/String;
    .local v23, "tagName":Ljava/lang/String;
    move-object/from16 v8, v20

    move/from16 v20, v9

    .end local v9    # "eventType":I
    .local v20, "eventType":I
    move-object/from16 v9, p1

    move-object/from16 v24, v10

    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v24, "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move/from16 v10, v19

    move-object/from16 v25, v12

    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v25, "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move/from16 v12, v21

    move-object/from16 v21, v13

    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .local v21, "parser":Landroid/content/res/XmlResourceParser;
    move/from16 v13, p2

    :try_start_206
    invoke-direct/range {v1 .. v13}, Lcom/android/server/midi/MidiService;->addDeviceLocked(III[Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;Landroid/media/midi/IMidiDeviceServer;Landroid/content/pm/ServiceInfo;ZIII)Landroid/media/midi/MidiDeviceInfo;

    .line 1528
    monitor-exit v22
    :try_end_20a
    .catchall {:try_start_206 .. :try_end_20a} :catchall_21f

    .line 1531
    const/4 v0, 0x0

    .line 1532
    .end local v16    # "properties":Landroid/os/Bundle;
    .local v0, "properties":Landroid/os/Bundle;
    :try_start_20b
    invoke-virtual/range {v25 .. v25}, Ljava/util/ArrayList;->clear()V

    .line 1533
    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->clear()V
    :try_end_211
    .catch Ljava/lang/Exception; {:try_start_20b .. :try_end_211} :catch_21a
    .catchall {:try_start_20b .. :try_end_211} :catchall_215

    move-object/from16 v16, v0

    goto/16 :goto_288

    .line 1541
    .end local v0    # "properties":Landroid/os/Bundle;
    .end local v11    # "uid":I
    .end local v17    # "numInputPorts":I
    .end local v18    # "numOutputPorts":I
    .end local v19    # "isPrivate":Z
    .end local v20    # "eventType":I
    .end local v23    # "tagName":Ljava/lang/String;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :catchall_215
    move-exception v0

    move-object/from16 v1, v21

    goto/16 :goto_2b3

    .line 1538
    :catch_21a
    move-exception v0

    move-object/from16 v1, v21

    goto/16 :goto_290

    .line 1528
    .restart local v11    # "uid":I
    .restart local v16    # "properties":Landroid/os/Bundle;
    .restart local v17    # "numInputPorts":I
    .restart local v18    # "numOutputPorts":I
    .restart local v19    # "isPrivate":Z
    .restart local v20    # "eventType":I
    .restart local v23    # "tagName":Ljava/lang/String;
    .restart local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :catchall_21f
    move-exception v0

    goto :goto_22e

    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v23    # "tagName":Ljava/lang/String;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v8    # "tagName":Ljava/lang/String;
    .restart local v9    # "eventType":I
    .restart local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    :catchall_221
    move-exception v0

    move-object/from16 v22, v6

    move-object/from16 v23, v8

    move/from16 v20, v9

    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    .end local v8    # "tagName":Ljava/lang/String;
    .end local v9    # "eventType":I
    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v23    # "tagName":Ljava/lang/String;
    .restart local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_22e
    :try_start_22e
    monitor-exit v22
    :try_end_22f
    .catchall {:try_start_22e .. :try_end_22f} :catchall_21f

    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local p0    # "this":Lcom/android/server/midi/MidiService;
    .end local p1    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    .end local p2    # "userId":I
    :try_start_22f
    throw v0

    .line 1541
    .end local v11    # "uid":I
    .end local v16    # "properties":Landroid/os/Bundle;
    .end local v17    # "numInputPorts":I
    .end local v18    # "numOutputPorts":I
    .end local v19    # "isPrivate":Z
    .end local v20    # "eventType":I
    .end local v23    # "tagName":Ljava/lang/String;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local p0    # "this":Lcom/android/server/midi/MidiService;
    .restart local p1    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    .restart local p2    # "userId":I
    :catchall_230
    move-exception v0

    move-object/from16 v21, v13

    move-object/from16 v1, v21

    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    goto/16 :goto_2b3

    .line 1538
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    :catch_237
    move-exception v0

    move-object/from16 v21, v13

    move-object/from16 v1, v21

    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    goto :goto_290

    .line 1515
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v8    # "tagName":Ljava/lang/String;
    .restart local v9    # "eventType":I
    .restart local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v16    # "properties":Landroid/os/Bundle;
    .restart local v17    # "numInputPorts":I
    .restart local v18    # "numOutputPorts":I
    .restart local v19    # "isPrivate":Z
    :catch_23d
    move-exception v0

    move-object/from16 v23, v8

    move/from16 v20, v9

    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    .end local v8    # "tagName":Ljava/lang/String;
    .end local v9    # "eventType":I
    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v23    # "tagName":Ljava/lang/String;
    .restart local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    nop

    .line 1516
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "could not fetch ApplicationInfo for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_261
    .catch Ljava/lang/Exception; {:try_start_22f .. :try_end_261} :catch_21a
    .catchall {:try_start_22f .. :try_end_261} :catchall_215

    .line 1518
    nop

    .line 1434
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v23    # "tagName":Ljava/lang/String;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    :goto_262
    move-object/from16 v13, v21

    move-object/from16 v10, v24

    move-object/from16 v12, v25

    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    goto/16 :goto_63

    .line 1503
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v8    # "tagName":Ljava/lang/String;
    .restart local v9    # "eventType":I
    .restart local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    :cond_26a
    move-object/from16 v23, v8

    move/from16 v20, v9

    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    .end local v8    # "tagName":Ljava/lang/String;
    .end local v9    # "eventType":I
    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v23    # "tagName":Ljava/lang/String;
    .restart local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    goto :goto_288

    .line 1502
    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v23    # "tagName":Ljava/lang/String;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v8    # "tagName":Ljava/lang/String;
    .restart local v9    # "eventType":I
    .restart local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    :cond_275
    move-object/from16 v23, v8

    move/from16 v20, v9

    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    .end local v8    # "tagName":Ljava/lang/String;
    .end local v9    # "eventType":I
    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v23    # "tagName":Ljava/lang/String;
    .restart local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    goto :goto_288

    .line 1500
    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v23    # "tagName":Ljava/lang/String;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v9    # "eventType":I
    .restart local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    :cond_280
    move/from16 v20, v9

    move-object/from16 v24, v10

    move-object/from16 v25, v12

    move-object/from16 v21, v13

    .line 1537
    .end local v9    # "eventType":I
    .end local v10    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v12    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_288
    move-object/from16 v13, v21

    move-object/from16 v10, v24

    move-object/from16 v12, v25

    goto/16 :goto_63

    .line 1538
    .end local v16    # "properties":Landroid/os/Bundle;
    .end local v17    # "numInputPorts":I
    .end local v18    # "numOutputPorts":I
    .end local v19    # "isPrivate":Z
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v24    # "outputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v25    # "inputPortNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v1, "parser":Landroid/content/res/XmlResourceParser;
    :goto_290
    nop

    .line 1539
    .local v0, "e":Ljava/lang/Exception;
    :try_start_291
    const-string v2, "MidiService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to load component info "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/ServiceInfo;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2ab
    .catchall {:try_start_291 .. :try_end_2ab} :catchall_14

    .line 1541
    nop

    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v1, :cond_2b1

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1543
    :cond_2b1
    move-object v13, v1

    .end local v1    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v13    # "parser":Landroid/content/res/XmlResourceParser;
    :goto_2b2
    return-void

    .line 1541
    .end local v13    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v1    # "parser":Landroid/content/res/XmlResourceParser;
    :goto_2b3
    if-eqz v1, :cond_2b8

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1542
    :cond_2b8
    throw v0
.end method

.method private addPackageDeviceServers(Ljava/lang/String;I)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.INTERACT_ACROSS_USERS"
    .end annotation

    .line 1387
    :try_start_0
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    const v1, 0x40084

    invoke-virtual {v0, p1, v1, p2}, Landroid/content/pm/PackageManager;->getPackageInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v0
    :try_end_9
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_9} :catch_22

    .line 1393
    .local v0, "info":Landroid/content/pm/PackageInfo;
    nop

    .line 1395
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    .line 1396
    .local v1, "services":[Landroid/content/pm/ServiceInfo;
    if-nez v1, :cond_f

    return-void

    .line 1397
    :cond_f
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_10
    array-length v3, v1

    if-ge v2, v3, :cond_20

    .line 1398
    aget-object v3, v1, v2

    invoke-direct {p0, v3, p2}, Lcom/android/server/midi/MidiService;->addLegacyPackageDeviceServer(Landroid/content/pm/ServiceInfo;I)V

    .line 1399
    aget-object v3, v1, v2

    invoke-direct {p0, v3, p2}, Lcom/android/server/midi/MidiService;->addUmpPackageDeviceServer(Landroid/content/pm/ServiceInfo;I)V

    .line 1397
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_20
    nop

    .line 1401
    .end local v2    # "i":I
    return-void

    .line 1390
    .end local v0    # "info":Landroid/content/pm/PackageInfo;
    .end local v1    # "services":[Landroid/content/pm/ServiceInfo;
    :catch_22
    move-exception v0

    .line 1391
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "handlePackageUpdate could not find package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MidiService"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1392
    return-void
.end method

.method private addUmpPackageDeviceServer(Landroid/content/pm/ServiceInfo;I)V
    .registers 31
    .param p1, "serviceInfo"    # Landroid/content/pm/ServiceInfo;
    .param p2, "userId"    # I
    .annotation build Landroid/annotation/RequiresPermission;
        value = "android.permission.INTERACT_ACROSS_USERS"
    .end annotation

    .line 1547
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    const/4 v1, 0x0

    .line 1550
    .local v1, "parser":Landroid/content/res/XmlResourceParser;
    if-nez v15, :cond_1d

    .line 1551
    :try_start_7
    const-string v0, "MidiService"

    const-string v2, "Skipping null service info"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_e} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_e} :catch_17
    .catchall {:try_start_7 .. :try_end_e} :catchall_14

    .line 1686
    if-eqz v1, :cond_13

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1552
    :cond_13
    return-void

    .line 1686
    :catchall_14
    move-exception v0

    goto/16 :goto_32b

    .line 1683
    :catch_17
    move-exception v0

    goto/16 :goto_308

    .line 1681
    :catch_1a
    move-exception v0

    goto/16 :goto_331

    .line 1556
    :cond_1d
    :try_start_1d
    const-string v0, "android.permission.BIND_MIDI_DEVICE_SERVICE"

    iget-object v2, v15, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_25
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1d .. :try_end_25} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_25} :catch_17
    .catchall {:try_start_1d .. :try_end_25} :catchall_14

    if-nez v0, :cond_2d

    .line 1686
    if-eqz v1, :cond_2c

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1558
    :cond_2c
    return-void

    .line 1561
    :cond_2d
    :try_start_2d
    invoke-static {}, Landroid/media/midi/Flags;->virtualUmp()Z

    move-result v0

    if-nez v0, :cond_56

    .line 1562
    const-string v0, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skipping MIDI device service "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": virtual UMP flag not enabled"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2d .. :try_end_50} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_50} :catch_17
    .catchall {:try_start_2d .. :try_end_50} :catchall_14

    .line 1686
    if-eqz v1, :cond_55

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1564
    :cond_55
    return-void

    .line 1567
    :cond_56
    :try_start_56
    new-instance v0, Landroid/content/ComponentName;

    iget-object v2, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v13, v0

    .line 1569
    .local v13, "componentName":Landroid/content/ComponentName;
    iget-object v0, v14, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v2, "android.media.midi.MidiUmpDeviceService"

    invoke-virtual {v0, v2, v13}, Landroid/content/pm/PackageManager;->getProperty(Ljava/lang/String;Landroid/content/ComponentName;)Landroid/content/pm/PackageManager$Property;

    move-result-object v0

    move-object/from16 v16, v0

    .line 1571
    .local v16, "property":Landroid/content/pm/PackageManager$Property;
    if-nez v16, :cond_79

    .line 1572
    const-string v0, "MidiService"

    const-string v2, "Getting MidiUmpDeviceService property failed"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_73
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_56 .. :try_end_73} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_73} :catch_17
    .catchall {:try_start_56 .. :try_end_73} :catchall_14

    .line 1686
    if-eqz v1, :cond_78

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1573
    :cond_78
    return-void

    .line 1575
    :cond_79
    :try_start_79
    invoke-virtual/range {v16 .. v16}, Landroid/content/pm/PackageManager$Property;->getResourceId()I

    move-result v0

    move v12, v0

    .line 1576
    .local v12, "resId":I
    if-nez v12, :cond_8d

    .line 1577
    const-string v0, "MidiService"

    const-string v2, "Getting MidiUmpDeviceService resourceId failed"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_87
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_79 .. :try_end_87} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_87} :catch_17
    .catchall {:try_start_79 .. :try_end_87} :catchall_14

    .line 1686
    if-eqz v1, :cond_8c

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1578
    :cond_8c
    return-void

    .line 1580
    :cond_8d
    :try_start_8d
    iget-object v0, v14, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    iget-object v2, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    move-object v10, v0

    .line 1582
    .local v10, "resources":Landroid/content/res/Resources;
    if-nez v10, :cond_b6

    .line 1583
    const-string v0, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Getting resource failed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8d .. :try_end_b0} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_8d .. :try_end_b0} :catch_17
    .catchall {:try_start_8d .. :try_end_b0} :catchall_14

    .line 1686
    if-eqz v1, :cond_b5

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1584
    :cond_b5
    return-void

    .line 1586
    :cond_b6
    :try_start_b6
    invoke-virtual {v10, v12}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v0
    :try_end_ba
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b6 .. :try_end_ba} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_ba} :catch_17
    .catchall {:try_start_b6 .. :try_end_ba} :catchall_14

    move-object v9, v0

    .line 1587
    .end local v1    # "parser":Landroid/content/res/XmlResourceParser;
    .local v9, "parser":Landroid/content/res/XmlResourceParser;
    if-nez v9, :cond_e5

    .line 1588
    :try_start_bd
    const-string v0, "MidiService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Getting XML failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_bd .. :try_end_d3} :catch_e1
    .catch Ljava/lang/Exception; {:try_start_bd .. :try_end_d3} :catch_dd
    .catchall {:try_start_bd .. :try_end_d3} :catchall_d9

    .line 1686
    if-eqz v9, :cond_d8

    invoke-interface {v9}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1589
    :cond_d8
    return-void

    .line 1686
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .end local v16    # "property":Landroid/content/pm/PackageManager$Property;
    :catchall_d9
    move-exception v0

    move-object v1, v9

    goto/16 :goto_32b

    .line 1683
    :catch_dd
    move-exception v0

    move-object v1, v9

    goto/16 :goto_308

    .line 1681
    :catch_e1
    move-exception v0

    move-object v1, v9

    goto/16 :goto_331

    .line 1592
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v16    # "property":Landroid/content/pm/PackageManager$Property;
    :cond_e5
    const/4 v0, 0x0

    .line 1593
    .local v0, "properties":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 1594
    .local v1, "numPorts":I
    const/4 v2, 0x0

    .line 1595
    .local v2, "isPrivate":Z
    :try_start_e8
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v3

    move-object/from16 v17, v0

    move/from16 v18, v1

    move/from16 v19, v2

    .line 1598
    .end local v0    # "properties":Landroid/os/Bundle;
    .end local v1    # "numPorts":I
    .end local v2    # "isPrivate":Z
    .local v8, "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v17, "properties":Landroid/os/Bundle;
    .local v18, "numPorts":I
    .local v19, "isPrivate":Z
    :goto_f4
    invoke-interface {v9}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0
    :try_end_f8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e8 .. :try_end_f8} :catch_296
    .catch Ljava/lang/Exception; {:try_start_e8 .. :try_end_f8} :catch_28f
    .catchall {:try_start_e8 .. :try_end_f8} :catchall_288

    move v7, v0

    .line 1599
    .local v7, "eventType":I
    const/4 v0, 0x1

    if-ne v7, v0, :cond_102

    .line 1600
    nop

    .line 1686
    .end local v7    # "eventType":I
    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .end local v16    # "property":Landroid/content/pm/PackageManager$Property;
    .end local v17    # "properties":Landroid/os/Bundle;
    .end local v18    # "numPorts":I
    .end local v19    # "isPrivate":Z
    invoke-interface {v9}, Landroid/content/res/XmlResourceParser;->close()V

    goto/16 :goto_335

    .line 1601
    .restart local v7    # "eventType":I
    .restart local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v16    # "property":Landroid/content/pm/PackageManager$Property;
    .restart local v17    # "properties":Landroid/os/Bundle;
    .restart local v18    # "numPorts":I
    .restart local v19    # "isPrivate":Z
    :cond_102
    const/4 v0, 0x2

    if-ne v7, v0, :cond_1d3

    .line 1602
    :try_start_105
    invoke-interface {v9}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1603
    .local v0, "tagName":Ljava/lang/String;
    const-string v1, "device"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_174

    .line 1604
    if-eqz v17, :cond_138

    .line 1605
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "nested <device> elements in metadata for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    goto/16 :goto_2c6

    .line 1609
    :cond_138
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1610
    .end local v17    # "properties":Landroid/os/Bundle;
    .local v1, "properties":Landroid/os/Bundle;
    const-string/jumbo v2, "service_info"

    invoke-virtual {v1, v2, v15}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1611
    const/16 v18, 0x0

    .line 1612
    const/4 v2, 0x0

    .line 1614
    .end local v19    # "isPrivate":Z
    .restart local v2    # "isPrivate":Z
    invoke-interface {v9}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result v3

    .line 1615
    .local v3, "count":I
    const/4 v4, 0x0

    move/from16 v19, v2

    .end local v2    # "isPrivate":Z
    .local v4, "i":I
    .restart local v19    # "isPrivate":Z
    :goto_14d
    if-ge v4, v3, :cond_170

    .line 1616
    invoke-interface {v9, v4}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    .line 1617
    .local v2, "name":Ljava/lang/String;
    invoke-interface {v9, v4}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 1618
    .local v5, "value":Ljava/lang/String;
    const-string/jumbo v6, "private"

    invoke-virtual {v6, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16a

    .line 1619
    const-string/jumbo v6, "true"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    move/from16 v19, v6

    goto :goto_16d

    .line 1621
    :cond_16a
    invoke-virtual {v1, v2, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1615
    .end local v2    # "name":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/String;
    :goto_16d
    add-int/lit8 v4, v4, 0x1

    goto :goto_14d

    :cond_170
    nop

    .line 1624
    .end local v3    # "count":I
    .end local v4    # "i":I
    move-object/from16 v17, v1

    goto :goto_1c7

    .end local v1    # "properties":Landroid/os/Bundle;
    .restart local v17    # "properties":Landroid/os/Bundle;
    :cond_174
    const-string/jumbo v1, "port"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c7

    .line 1625
    if-nez v17, :cond_1a3

    .line 1626
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<port> outside of <device> in metadata for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1628
    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    goto/16 :goto_2c6

    .line 1630
    :cond_1a3
    add-int/lit8 v18, v18, 0x1

    .line 1632
    const/4 v1, 0x0

    .line 1633
    .local v1, "portName":Ljava/lang/String;
    invoke-interface {v9}, Landroid/content/res/XmlResourceParser;->getAttributeCount()I

    move-result v2

    .line 1634
    .local v2, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1ab
    if-ge v3, v2, :cond_1c4

    .line 1635
    invoke-interface {v9, v3}, Landroid/content/res/XmlResourceParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 1636
    .local v4, "name":Ljava/lang/String;
    invoke-interface {v9, v3}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 1637
    .restart local v5    # "value":Ljava/lang/String;
    const-string/jumbo v6, "name"

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1c0

    .line 1638
    move-object v1, v5

    .line 1639
    goto :goto_1c4

    .line 1637
    :cond_1c0
    nop

    .line 1634
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "value":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1ab

    .line 1642
    .end local v3    # "i":I
    :cond_1c4
    :goto_1c4
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1c7
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_105 .. :try_end_1c7} :catch_e1
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_1c7} :catch_dd
    .catchall {:try_start_105 .. :try_end_1c7} :catchall_d9

    .line 1644
    .end local v0    # "tagName":Ljava/lang/String;
    .end local v1    # "portName":Ljava/lang/String;
    .end local v2    # "count":I
    :cond_1c7
    :goto_1c7
    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    goto/16 :goto_2fc

    :cond_1d3
    const/4 v0, 0x3

    if-ne v7, v0, :cond_2f0

    .line 1645
    :try_start_1d6
    invoke-interface {v9}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .line 1646
    .local v6, "tagName":Ljava/lang/String;
    const-string v0, "device"

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1e1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1d6 .. :try_end_1e1} :catch_296
    .catch Ljava/lang/Exception; {:try_start_1d6 .. :try_end_1e1} :catch_28f
    .catchall {:try_start_1d6 .. :try_end_1e1} :catchall_288

    if-eqz v0, :cond_2e1

    .line 1647
    if-eqz v17, :cond_2d2

    .line 1648
    if-nez v18, :cond_20b

    .line 1649
    :try_start_1e7
    const-string v0, "MidiService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<device> with no ports in metadata for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1ff
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1e7 .. :try_end_1ff} :catch_e1
    .catch Ljava/lang/Exception; {:try_start_1e7 .. :try_end_1ff} :catch_dd
    .catchall {:try_start_1e7 .. :try_end_1ff} :catchall_d9

    .line 1651
    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    goto/16 :goto_2c6

    .line 1656
    :cond_20b
    :try_start_20b
    iget-object v0, v14, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    iget-object v1, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    move/from16 v5, p2

    invoke-virtual {v0, v1, v2, v5}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 1658
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget v11, v0, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_218
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_20b .. :try_end_218} :catch_29d
    .catch Ljava/lang/Exception; {:try_start_20b .. :try_end_218} :catch_28f
    .catchall {:try_start_20b .. :try_end_218} :catchall_288

    .line 1663
    .end local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .local v11, "uid":I
    nop

    .line 1665
    :try_start_219
    iget-object v4, v14, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v4
    :try_end_21c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_219 .. :try_end_21c} :catch_296
    .catch Ljava/lang/Exception; {:try_start_219 .. :try_end_21c} :catch_28f
    .catchall {:try_start_219 .. :try_end_21c} :catchall_288

    .line 1666
    :try_start_21c
    sget-object v0, Lcom/android/server/midi/MidiService;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 1668
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sget-object v1, Lcom/android/server/midi/MidiService;->EMPTY_STRING_ARRAY:[Ljava/lang/String;

    .line 1669
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, [Ljava/lang/String;
    :try_end_22e
    .catchall {:try_start_21c .. :try_end_22e} :catchall_275

    .line 1666
    const/4 v2, 0x2

    const/16 v21, 0x0

    const/16 v22, 0x11

    move-object/from16 v1, p0

    move/from16 v3, v18

    move-object/from16 v23, v4

    move/from16 v4, v18

    move-object v5, v0

    move-object/from16 v24, v6

    .end local v6    # "tagName":Ljava/lang/String;
    .local v24, "tagName":Ljava/lang/String;
    move-object/from16 v6, v20

    move/from16 v20, v7

    .end local v7    # "eventType":I
    .local v20, "eventType":I
    move-object/from16 v7, v17

    move-object/from16 v25, v8

    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .local v25, "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    move-object/from16 v8, v21

    move-object/from16 v21, v9

    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .local v21, "parser":Landroid/content/res/XmlResourceParser;
    move-object/from16 v9, p1

    move-object/from16 v26, v10

    .end local v10    # "resources":Landroid/content/res/Resources;
    .local v26, "resources":Landroid/content/res/Resources;
    move/from16 v10, v19

    move/from16 v27, v12

    .end local v12    # "resId":I
    .local v27, "resId":I
    move/from16 v12, v22

    move-object/from16 v22, v13

    .end local v13    # "componentName":Landroid/content/ComponentName;
    .local v22, "componentName":Landroid/content/ComponentName;
    move/from16 v13, p2

    :try_start_258
    invoke-direct/range {v1 .. v13}, Lcom/android/server/midi/MidiService;->addDeviceLocked(III[Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;Landroid/media/midi/IMidiDeviceServer;Landroid/content/pm/ServiceInfo;ZIII)Landroid/media/midi/MidiDeviceInfo;

    .line 1672
    monitor-exit v23
    :try_end_25c
    .catchall {:try_start_258 .. :try_end_25c} :catchall_273

    .line 1675
    const/4 v0, 0x0

    .line 1676
    .end local v17    # "properties":Landroid/os/Bundle;
    .local v0, "properties":Landroid/os/Bundle;
    :try_start_25d
    invoke-virtual/range {v25 .. v25}, Ljava/util/ArrayList;->clear()V
    :try_end_260
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_25d .. :try_end_260} :catch_26e
    .catch Ljava/lang/Exception; {:try_start_25d .. :try_end_260} :catch_269
    .catchall {:try_start_25d .. :try_end_260} :catchall_264

    move-object/from16 v17, v0

    goto/16 :goto_2fc

    .line 1686
    .end local v0    # "properties":Landroid/os/Bundle;
    .end local v11    # "uid":I
    .end local v16    # "property":Landroid/content/pm/PackageManager$Property;
    .end local v18    # "numPorts":I
    .end local v19    # "isPrivate":Z
    .end local v20    # "eventType":I
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    :catchall_264
    move-exception v0

    move-object/from16 v1, v21

    goto/16 :goto_32b

    .line 1683
    :catch_269
    move-exception v0

    move-object/from16 v1, v21

    goto/16 :goto_308

    .line 1681
    :catch_26e
    move-exception v0

    move-object/from16 v1, v21

    goto/16 :goto_331

    .line 1672
    .restart local v11    # "uid":I
    .restart local v16    # "property":Landroid/content/pm/PackageManager$Property;
    .restart local v17    # "properties":Landroid/os/Bundle;
    .restart local v18    # "numPorts":I
    .restart local v19    # "isPrivate":Z
    .restart local v20    # "eventType":I
    .restart local v22    # "componentName":Landroid/content/ComponentName;
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v26    # "resources":Landroid/content/res/Resources;
    .restart local v27    # "resId":I
    :catchall_273
    move-exception v0

    goto :goto_286

    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    .restart local v6    # "tagName":Ljava/lang/String;
    .restart local v7    # "eventType":I
    .restart local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    :catchall_275
    move-exception v0

    move-object/from16 v23, v4

    move-object/from16 v24, v6

    move/from16 v20, v7

    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    .end local v6    # "tagName":Ljava/lang/String;
    .end local v7    # "eventType":I
    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v22    # "componentName":Landroid/content/ComponentName;
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v26    # "resources":Landroid/content/res/Resources;
    .restart local v27    # "resId":I
    :goto_286
    :try_start_286
    monitor-exit v23
    :try_end_287
    .catchall {:try_start_286 .. :try_end_287} :catchall_273

    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local p0    # "this":Lcom/android/server/midi/MidiService;
    .end local p1    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    .end local p2    # "userId":I
    :try_start_287
    throw v0

    .line 1686
    .end local v11    # "uid":I
    .end local v16    # "property":Landroid/content/pm/PackageManager$Property;
    .end local v17    # "properties":Landroid/os/Bundle;
    .end local v18    # "numPorts":I
    .end local v19    # "isPrivate":Z
    .end local v20    # "eventType":I
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local p0    # "this":Lcom/android/server/midi/MidiService;
    .restart local p1    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    .restart local p2    # "userId":I
    :catchall_288
    move-exception v0

    move-object/from16 v21, v9

    move-object/from16 v1, v21

    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    goto/16 :goto_32b

    .line 1683
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    :catch_28f
    move-exception v0

    move-object/from16 v21, v9

    move-object/from16 v1, v21

    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    goto/16 :goto_308

    .line 1681
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    :catch_296
    move-exception v0

    move-object/from16 v21, v9

    move-object/from16 v1, v21

    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    goto/16 :goto_331

    .line 1659
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v6    # "tagName":Ljava/lang/String;
    .restart local v7    # "eventType":I
    .restart local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v16    # "property":Landroid/content/pm/PackageManager$Property;
    .restart local v17    # "properties":Landroid/os/Bundle;
    .restart local v18    # "numPorts":I
    .restart local v19    # "isPrivate":Z
    :catch_29d
    move-exception v0

    move-object/from16 v24, v6

    move/from16 v20, v7

    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    .end local v6    # "tagName":Ljava/lang/String;
    .end local v7    # "eventType":I
    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v22    # "componentName":Landroid/content/ComponentName;
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v26    # "resources":Landroid/content/res/Resources;
    .restart local v27    # "resId":I
    nop

    .line 1660
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "could not fetch ApplicationInfo for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_287 .. :try_end_2c5} :catch_26e
    .catch Ljava/lang/Exception; {:try_start_287 .. :try_end_2c5} :catch_269
    .catchall {:try_start_287 .. :try_end_2c5} :catchall_264

    .line 1662
    nop

    .line 1598
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    .restart local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    :goto_2c6
    move-object/from16 v9, v21

    move-object/from16 v13, v22

    move-object/from16 v8, v25

    move-object/from16 v10, v26

    move/from16 v12, v27

    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v22    # "componentName":Landroid/content/ComponentName;
    .restart local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v26    # "resources":Landroid/content/res/Resources;
    .restart local v27    # "resId":I
    goto/16 :goto_f4

    .line 1647
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    .restart local v6    # "tagName":Ljava/lang/String;
    .restart local v7    # "eventType":I
    .restart local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    :cond_2d2
    move-object/from16 v24, v6

    move/from16 v20, v7

    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    .end local v6    # "tagName":Ljava/lang/String;
    .end local v7    # "eventType":I
    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v22    # "componentName":Landroid/content/ComponentName;
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v26    # "resources":Landroid/content/res/Resources;
    .restart local v27    # "resId":I
    goto :goto_2fc

    .line 1646
    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    .restart local v6    # "tagName":Ljava/lang/String;
    .restart local v7    # "eventType":I
    .restart local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    :cond_2e1
    move-object/from16 v24, v6

    move/from16 v20, v7

    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    .end local v6    # "tagName":Ljava/lang/String;
    .end local v7    # "eventType":I
    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v20    # "eventType":I
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v22    # "componentName":Landroid/content/ComponentName;
    .restart local v24    # "tagName":Ljava/lang/String;
    .restart local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v26    # "resources":Landroid/content/res/Resources;
    .restart local v27    # "resId":I
    goto :goto_2fc

    .line 1644
    .end local v20    # "eventType":I
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v24    # "tagName":Ljava/lang/String;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    .restart local v7    # "eventType":I
    .restart local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v10    # "resources":Landroid/content/res/Resources;
    .restart local v12    # "resId":I
    .restart local v13    # "componentName":Landroid/content/ComponentName;
    :cond_2f0
    move/from16 v20, v7

    move-object/from16 v25, v8

    move-object/from16 v21, v9

    move-object/from16 v26, v10

    move/from16 v27, v12

    move-object/from16 v22, v13

    .line 1680
    .end local v7    # "eventType":I
    .end local v8    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v9    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v10    # "resources":Landroid/content/res/Resources;
    .end local v12    # "resId":I
    .end local v13    # "componentName":Landroid/content/ComponentName;
    .restart local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v22    # "componentName":Landroid/content/ComponentName;
    .restart local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v26    # "resources":Landroid/content/res/Resources;
    .restart local v27    # "resId":I
    :goto_2fc
    move-object/from16 v9, v21

    move-object/from16 v13, v22

    move-object/from16 v8, v25

    move-object/from16 v10, v26

    move/from16 v12, v27

    goto/16 :goto_f4

    .line 1683
    .end local v16    # "property":Landroid/content/pm/PackageManager$Property;
    .end local v17    # "properties":Landroid/os/Bundle;
    .end local v18    # "numPorts":I
    .end local v19    # "isPrivate":Z
    .end local v21    # "parser":Landroid/content/res/XmlResourceParser;
    .end local v22    # "componentName":Landroid/content/ComponentName;
    .end local v25    # "portNames":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v26    # "resources":Landroid/content/res/Resources;
    .end local v27    # "resId":I
    .local v1, "parser":Landroid/content/res/XmlResourceParser;
    :goto_308
    nop

    .line 1684
    .local v0, "e":Ljava/lang/Exception;
    :try_start_309
    const-string v2, "MidiService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to load component info "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/content/pm/ServiceInfo;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_323
    .catchall {:try_start_309 .. :try_end_323} :catchall_14

    .line 1686
    nop

    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v1, :cond_329

    :goto_326
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1688
    :cond_329
    move-object v9, v1

    goto :goto_335

    .line 1686
    :goto_32b
    if-eqz v1, :cond_330

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 1687
    :cond_330
    throw v0

    .line 1681
    :goto_331
    nop

    .line 1686
    if-eqz v1, :cond_329

    goto :goto_326

    .line 1688
    .end local v1    # "parser":Landroid/content/res/XmlResourceParser;
    .restart local v9    # "parser":Landroid/content/res/XmlResourceParser;
    :goto_335
    return-void
.end method

.method private closeBluetoothDevice(Landroid/bluetooth/BluetoothDevice;)V
    .registers 7
    .param p1, "bluetoothDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 1166
    const-string v0, "MidiService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "closeBluetoothDevice() device: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1169
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mBleMidiDeviceMap:Ljava/util/HashMap;

    monitor-enter v0

    .line 1170
    :try_start_19
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mBleMidiDeviceMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/midi/MidiDevice;

    .line 1171
    .local v1, "midiDevice":Landroid/media/midi/MidiDevice;
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_40

    .line 1173
    if-eqz v1, :cond_3f

    .line 1175
    :try_start_24
    invoke-virtual {v1}, Landroid/media/midi/MidiDevice;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_28

    .line 1178
    goto :goto_3f

    .line 1176
    :catch_28
    move-exception v0

    .line 1177
    .local v0, "ex":Ljava/io/IOException;
    const-string v2, "MidiService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Exception closing BLE-MIDI device"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1180
    .end local v0    # "ex":Ljava/io/IOException;
    :cond_3f
    :goto_3f
    return-void

    .line 1171
    .end local v1    # "midiDevice":Landroid/media/midi/MidiDevice;
    :catchall_40
    move-exception v1

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw v1
.end method

.method private static dumpIntentExtras(Landroid/content/Intent;)V
    .registers 8
    .param p0, "intent"    # Landroid/content/Intent;

    .line 812
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 813
    .local v0, "action":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Intent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MidiService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 814
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 815
    .local v1, "bundle":Landroid/os/Bundle;
    if-eqz v1, :cond_5f

    .line 816
    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_5f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 817
    .local v4, "key":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 818
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_52

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    goto :goto_54

    :cond_52
    const-string v6, "NULL"

    :goto_54
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 817
    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 819
    .end local v4    # "key":Ljava/lang/String;
    goto :goto_28

    .line 821
    :cond_5f
    return-void
.end method

.method private dumpUuids(Landroid/bluetooth/BluetoothDevice;)V
    .registers 10
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 834
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getUuids()[Landroid/os/ParcelUuid;

    move-result-object v0

    .line 835
    .local v0, "uuidParcels":[Landroid/os/ParcelUuid;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dumpUuids("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ") numParcels:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 836
    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    array-length v3, v0

    goto :goto_1c

    :cond_1b
    move v3, v2

    :goto_1c
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 835
    const-string v3, "MidiService"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 838
    if-nez v0, :cond_30

    .line 839
    const-string v1, "No UUID Parcels"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    return-void

    .line 843
    :cond_30
    array-length v1, v0

    :goto_31
    if-ge v2, v1, :cond_50

    aget-object v4, v0, v2

    .line 844
    .local v4, "parcel":Landroid/os/ParcelUuid;
    invoke-virtual {v4}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v5

    .line 845
    .local v5, "uuid":Ljava/util/UUID;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " uuid:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 843
    .end local v4    # "parcel":Landroid/os/ParcelUuid;
    .end local v5    # "uuid":Ljava/util/UUID;
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    .line 847
    :cond_50
    return-void
.end method

.method private getCallingUserId()I
    .registers 2

    .line 1830
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    return v0
.end method

.method private getClient(Landroid/os/IBinder;)Lcom/android/server/midi/MidiService$Client;
    .registers 5
    .param p1, "token"    # Landroid/os/IBinder;

    .line 369
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    monitor-enter v0

    .line 370
    :try_start_3
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/midi/MidiService$Client;

    .line 371
    .local v1, "client":Lcom/android/server/midi/MidiService$Client;
    if-nez v1, :cond_24

    .line 372
    new-instance v2, Lcom/android/server/midi/MidiService$Client;

    invoke-direct {v2, p0, p1}, Lcom/android/server/midi/MidiService$Client;-><init>(Lcom/android/server/midi/MidiService;Landroid/os/IBinder;)V
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_1e

    move-object v1, v2

    .line 375
    const/4 v2, 0x0

    :try_start_14
    invoke-interface {p1, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_17} :catch_20
    .catchall {:try_start_14 .. :try_end_17} :catchall_1e

    .line 378
    nop

    .line 379
    :try_start_18
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_24

    .line 382
    .end local v1    # "client":Lcom/android/server/midi/MidiService$Client;
    :catchall_1e
    move-exception v1

    goto :goto_26

    .line 376
    .restart local v1    # "client":Lcom/android/server/midi/MidiService$Client;
    :catch_20
    move-exception v2

    .line 377
    .local v2, "e":Landroid/os/RemoteException;
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 381
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_24
    :goto_24
    monitor-exit v0

    return-object v1

    .line 382
    .end local v1    # "client":Lcom/android/server/midi/MidiService$Client;
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_18 .. :try_end_27} :catchall_1e

    throw v1
.end method

.method private hasNonMidiUuids(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 8
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 850
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getUuids()[Landroid/os/ParcelUuid;

    move-result-object v0

    .line 851
    .local v0, "uuidParcels":[Landroid/os/ParcelUuid;
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    .line 854
    array-length v2, v0

    move v3, v1

    :goto_9
    nop

    if-ge v3, v2, :cond_1c

    aget-object v4, v0, v3

    .line 855
    .local v4, "parcel":Landroid/os/ParcelUuid;
    iget-object v5, p0, Lcom/android/server/midi/MidiService;->mNonMidiUUIDs:Ljava/util/HashSet;

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18

    .line 856
    const/4 v1, 0x1

    return v1

    .line 855
    :cond_18
    nop

    .line 854
    .end local v4    # "parcel":Landroid/os/ParcelUuid;
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 860
    :cond_1c
    return v1
.end method

.method private isBLEMIDIDevice(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 9
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 800
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getUuids()[Landroid/os/ParcelUuid;

    move-result-object v0

    .line 801
    .local v0, "uuids":[Landroid/os/ParcelUuid;
    const/4 v1, 0x0

    if-eqz v0, :cond_20

    .line 802
    array-length v2, v0

    move v3, v1

    :goto_9
    nop

    if-ge v3, v2, :cond_20

    aget-object v4, v0, v3

    .line 803
    .local v4, "uuid":Landroid/os/ParcelUuid;
    invoke-virtual {v4}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v5

    sget-object v6, Lcom/android/server/midi/MidiService;->MIDI_SERVICE:Ljava/util/UUID;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 804
    const/4 v1, 0x1

    return v1

    .line 803
    :cond_1c
    nop

    .line 802
    .end local v4    # "uuid":Landroid/os/ParcelUuid;
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 808
    :cond_20
    return v1
.end method

.method private static isBleTransport(Landroid/content/Intent;)Z
    .registers 6
    .param p0, "intent"    # Landroid/content/Intent;

    .line 824
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 825
    .local v0, "bundle":Landroid/os/Bundle;
    const/4 v1, 0x0

    .line 826
    .local v1, "isBle":Z
    if-eqz v0, :cond_13

    .line 827
    const-string v2, "android.bluetooth.device.extra.TRANSPORT"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_12

    const/4 v3, 0x1

    :cond_12
    move v1, v3

    .line 830
    :cond_13
    return v1
.end method

.method private isUmpDevice(Landroid/media/midi/MidiDeviceInfo;)Z
    .registers 4
    .param p1, "deviceInfo"    # Landroid/media/midi/MidiDeviceInfo;

    .line 1834
    invoke-virtual {p1}, Landroid/media/midi/MidiDeviceInfo;->getDefaultProtocol()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method private isUsbMidiDeviceInUseLocked(Landroid/media/midi/MidiDeviceInfo;)Z
    .registers 8
    .param p1, "info"    # Landroid/media/midi/MidiDeviceInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsbMidiLock"
        }
    .end annotation

    .line 1744
    invoke-virtual {p1}, Landroid/media/midi/MidiDeviceInfo;->getProperties()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1745
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "MIDI 1.0"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_19

    .line 1746
    return v3

    .line 1748
    :cond_19
    invoke-virtual {p0, v0}, Lcom/android/server/midi/MidiService;->extractUsbDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1749
    .local v1, "deviceName":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/android/server/midi/MidiService;->extractUsbDeviceTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1751
    .local v2, "tagName":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Checking "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MidiService"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1755
    iget-object v4, p0, Lcom/android/server/midi/MidiService;->mUsbMidiUniversalDeviceInUse:Ljava/util/HashSet;

    invoke-virtual {v4, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    nop

    if-nez v4, :cond_5b

    .line 1756
    const-string v4, "MIDI 2.0"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    nop

    if-eqz v4, :cond_5a

    iget-object v4, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    .line 1757
    invoke-virtual {v4, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5a

    goto :goto_5b

    .line 1760
    :cond_5a
    return v3

    .line 1758
    :cond_5b
    :goto_5b
    const/4 v3, 0x1

    return v3
.end method

.method private notifyDeviceStatusChanged(Lcom/android/server/midi/MidiService$Device;Landroid/media/midi/MidiDeviceStatus;)V
    .registers 6
    .param p1, "device"    # Lcom/android/server/midi/MidiService$Device;
    .param p2, "status"    # Landroid/media/midi/MidiDeviceStatus;

    .line 1299
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    monitor-enter v0

    .line 1300
    :try_start_3
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/midi/MidiService$Client;

    .line 1301
    .local v2, "c":Lcom/android/server/midi/MidiService$Client;
    invoke-virtual {v2, p1, p2}, Lcom/android/server/midi/MidiService$Client;->deviceStatusChanged(Lcom/android/server/midi/MidiService$Device;Landroid/media/midi/MidiDeviceStatus;)V

    .line 1302
    .end local v2    # "c":Lcom/android/server/midi/MidiService$Client;
    goto :goto_d

    .line 1303
    :catchall_1d
    move-exception v1

    goto :goto_21

    :cond_1f
    monitor-exit v0

    .line 1304
    return-void

    .line 1303
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_1d

    throw v1
.end method

.method private onStartOrUnlockUser(Lcom/android/server/SystemService$TargetUser;Z)V
    .registers 10
    .param p1, "user"    # Lcom/android/server/SystemService$TargetUser;
    .param p2, "matchDirectBootUnaware"    # Z
    .annotation build Landroid/annotation/RequiresPermission;
        allOf = {
            "android.permission.INTERACT_ACROSS_USERS"
        }
        anyOf = {
            "android.permission.QUERY_USERS",
            "android.permission.CREATE_USERS",
            "android.permission.MANAGE_USERS"
        }
    .end annotation

    .line 983
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onStartOrUnlockUser "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " matchDirectBootUnaware: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MidiService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    const/16 v0, 0x80

    .line 986
    .local v0, "resolveFlags":I
    if-eqz p2, :cond_2a

    .line 987
    const/high16 v1, 0x40000

    or-int/2addr v0, v1

    .line 991
    :cond_2a
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.midi.MidiDeviceService"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 992
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 993
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v3

    .line 992
    invoke-virtual {v2, v1, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentServicesAsUser(Landroid/content/Intent;II)Ljava/util/List;

    move-result-object v2

    .line 994
    .local v2, "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v2, :cond_58

    .line 995
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 996
    .local v3, "count":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_42
    if-ge v4, v3, :cond_58

    .line 997
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 998
    .local v5, "serviceInfo":Landroid/content/pm/ServiceInfo;
    if-eqz v5, :cond_55

    .line 999
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v6

    invoke-direct {p0, v5, v6}, Lcom/android/server/midi/MidiService;->addLegacyPackageDeviceServer(Landroid/content/pm/ServiceInfo;I)V

    .line 996
    .end local v5    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    :cond_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    .line 1006
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v3    # "count":I
    .end local v4    # "i":I
    :cond_58
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.midi.MidiUmpDeviceService"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1007
    .restart local v1    # "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 1008
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v3

    .line 1007
    invoke-virtual {v2, v1, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentServicesAsUser(Landroid/content/Intent;II)Ljava/util/List;

    move-result-object v2

    .line 1009
    .restart local v2    # "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v2, :cond_86

    .line 1010
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 1011
    .restart local v3    # "count":I
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_70
    if-ge v4, v3, :cond_86

    .line 1012
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 1013
    .restart local v5    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    if-eqz v5, :cond_83

    .line 1014
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v6

    invoke-direct {p0, v5, v6}, Lcom/android/server/midi/MidiService;->addUmpPackageDeviceServer(Landroid/content/pm/ServiceInfo;I)V

    .line 1011
    .end local v5    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    :cond_83
    add-int/lit8 v4, v4, 0x1

    goto :goto_70

    .line 1022
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v3    # "count":I
    .end local v4    # "i":I
    :cond_86
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v1}, Landroid/os/UserManager;->getMainUser()Landroid/os/UserHandle;

    move-result-object v1

    .line 1023
    .local v1, "mainUser":Landroid/os/UserHandle;
    if-eqz v1, :cond_98

    .line 1024
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v2

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    if-ne v2, v3, :cond_b5

    .line 1027
    :cond_98
    :try_start_98
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v3, "com.android.bluetoothmidiservice"

    .line 1028
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserIdentifier()I

    move-result v4

    .line 1027
    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Landroid/content/pm/PackageManager;->getPackageInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object v2
    :try_end_a5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_98 .. :try_end_a5} :catch_a6

    .line 1031
    .local v2, "info":Landroid/content/pm/PackageInfo;
    goto :goto_a9

    .line 1029
    .end local v2    # "info":Landroid/content/pm/PackageInfo;
    :catch_a6
    move-exception v2

    .line 1030
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const/4 v3, 0x0

    move-object v2, v3

    .line 1032
    .local v2, "info":Landroid/content/pm/PackageInfo;
    :goto_a9
    if-eqz v2, :cond_b5

    iget-object v3, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v3, :cond_b5

    .line 1033
    iget-object v3, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v3, p0, Lcom/android/server/midi/MidiService;->mBluetoothServiceUid:I

    .line 1036
    .end local v2    # "info":Landroid/content/pm/PackageInfo;
    :cond_b5
    return-void
.end method

.method private openBluetoothDevice(Landroid/bluetooth/BluetoothDevice;)V
    .registers 5
    .param p1, "bluetoothDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 1150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "openBluetoothDevice() device: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MidiService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/media/midi/MidiManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/midi/MidiManager;

    .line 1153
    .local v0, "midiManager":Landroid/media/midi/MidiManager;
    new-instance v1, Lcom/android/server/midi/MidiService$3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/midi/MidiService$3;-><init>(Lcom/android/server/midi/MidiService;Landroid/bluetooth/BluetoothDevice;)V

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/media/midi/MidiManager;->openBluetoothDevice(Landroid/bluetooth/BluetoothDevice;Landroid/media/midi/MidiManager$OnDeviceOpenedListener;Landroid/os/Handler;)V

    .line 1163
    return-void
.end method

.method private removeDeviceLocked(Lcom/android/server/midi/MidiService$Device;)V
    .registers 6
    .param p1, "device"    # Lcom/android/server/midi/MidiService$Device;

    .line 1369
    invoke-virtual {p1}, Lcom/android/server/midi/MidiService$Device;->getDeviceServer()Landroid/media/midi/IMidiDeviceServer;

    move-result-object v0

    .line 1370
    .local v0, "server":Landroid/media/midi/IMidiDeviceServer;
    if-eqz v0, :cond_f

    .line 1371
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByServer:Ljava/util/HashMap;

    invoke-interface {v0}, Landroid/media/midi/IMidiDeviceServer;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1373
    :cond_f
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/android/server/midi/MidiService$Device;->getDeviceInfo()Landroid/media/midi/MidiDeviceInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1375
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    monitor-enter v1

    .line 1376
    :try_start_1b
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_25
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/midi/MidiService$Client;

    .line 1377
    .local v3, "c":Lcom/android/server/midi/MidiService$Client;
    invoke-virtual {v3, p1}, Lcom/android/server/midi/MidiService$Client;->deviceRemoved(Lcom/android/server/midi/MidiService$Device;)V

    .line 1378
    .end local v3    # "c":Lcom/android/server/midi/MidiService$Client;
    goto :goto_25

    .line 1379
    :catchall_35
    move-exception v2

    goto :goto_39

    :cond_37
    monitor-exit v1

    .line 1380
    return-void

    .line 1379
    :goto_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_1b .. :try_end_3a} :catchall_35

    throw v2
.end method

.method private removePackageDeviceServers(Ljava/lang/String;I)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 1691
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v0

    .line 1692
    :try_start_3
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1693
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/midi/MidiService$Device;>;"
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    .line 1694
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/midi/MidiService$Device;

    .line 1695
    .local v2, "device":Lcom/android/server/midi/MidiService$Device;
    invoke-virtual {v2}, Lcom/android/server/midi/MidiService$Device;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 1696
    invoke-virtual {v2}, Lcom/android/server/midi/MidiService$Device;->getUserId()I

    move-result v3

    if-ne v3, p2, :cond_32

    .line 1697
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 1698
    invoke-direct {p0, v2}, Lcom/android/server/midi/MidiService;->removeDeviceLocked(Lcom/android/server/midi/MidiService$Device;)V

    goto :goto_32

    .line 1701
    .end local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/midi/MidiService$Device;>;"
    .end local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    :catchall_30
    move-exception v1

    goto :goto_36

    .line 1700
    .restart local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/midi/MidiService$Device;>;"
    :cond_32
    :goto_32
    goto :goto_d

    .line 1693
    :cond_33
    nop

    .line 1701
    .end local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/android/server/midi/MidiService$Device;>;"
    monitor-exit v0

    .line 1702
    return-void

    .line 1701
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_30

    throw v1
.end method

.method private updateStickyDeviceStatus(ILandroid/media/midi/IMidiDeviceListener;)V
    .registers 10
    .param p1, "uid"    # I
    .param p2, "listener"    # Landroid/media/midi/IMidiDeviceListener;

    .line 1056
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 1057
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v1

    .line 1058
    :try_start_7
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/midi/MidiService$Device;

    .line 1060
    .local v3, "device":Lcom/android/server/midi/MidiService$Device;
    invoke-virtual {v3, p1}, Lcom/android/server/midi/MidiService$Device;->isUidAllowed(I)Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-virtual {v3, v0}, Lcom/android/server/midi/MidiService$Device;->isUserIdAllowed(I)Z

    move-result v4
    :try_end_27
    .catchall {:try_start_7 .. :try_end_27} :catchall_33

    if-eqz v4, :cond_41

    .line 1062
    :try_start_29
    invoke-virtual {v3}, Lcom/android/server/midi/MidiService$Device;->getDeviceStatus()Landroid/media/midi/MidiDeviceStatus;

    move-result-object v4

    .line 1063
    .local v4, "status":Landroid/media/midi/MidiDeviceStatus;
    if-eqz v4, :cond_37

    .line 1064
    invoke-interface {p2, v4}, Landroid/media/midi/IMidiDeviceListener;->onDeviceStatusChanged(Landroid/media/midi/MidiDeviceStatus;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_32} :catch_35
    .catchall {:try_start_29 .. :try_end_32} :catchall_33

    goto :goto_37

    .line 1071
    .end local v3    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local v4    # "status":Landroid/media/midi/MidiDeviceStatus;
    :catchall_33
    move-exception v2

    goto :goto_44

    .line 1066
    .restart local v3    # "device":Lcom/android/server/midi/MidiService$Device;
    :catch_35
    move-exception v4

    goto :goto_38

    .line 1068
    :cond_37
    :goto_37
    goto :goto_41

    .line 1066
    :goto_38
    nop

    .line 1067
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_39
    const-string v5, "MidiService"

    const-string/jumbo v6, "remote exception"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1070
    .end local v3    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local v4    # "e":Landroid/os/RemoteException;
    :cond_41
    :goto_41
    goto :goto_11

    .line 1071
    :cond_42
    monitor-exit v1

    .line 1072
    return-void

    .line 1071
    :goto_44
    monitor-exit v1
    :try_end_45
    .catchall {:try_start_39 .. :try_end_45} :catchall_33

    throw v2
.end method


# virtual methods
.method addUsbMidiDeviceLocked(Landroid/media/midi/MidiDeviceInfo;)V
    .registers 8
    .param p1, "info"    # Landroid/media/midi/MidiDeviceInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsbMidiLock"
        }
    .end annotation

    .line 1765
    invoke-virtual {p1}, Landroid/media/midi/MidiDeviceInfo;->getProperties()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1766
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "MIDI 1.0"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_18

    .line 1767
    return-void

    .line 1769
    :cond_18
    invoke-virtual {p0, v0}, Lcom/android/server/midi/MidiService;->extractUsbDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1770
    .local v1, "deviceName":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/android/server/midi/MidiService;->extractUsbDeviceTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1772
    .local v3, "tagName":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Adding "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MidiService"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1774
    const-string v4, "MIDI 2.0"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4c

    .line 1775
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mUsbMidiUniversalDeviceInUse:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_6e

    .line 1776
    :cond_4c
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 1777
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 1778
    .local v2, "count":I
    iget-object v4, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1780
    .end local v2    # "count":I
    :cond_6e
    :goto_6e
    return-void
.end method

.method public closeDevice(Landroid/os/IBinder;Landroid/os/IBinder;)V
    .registers 4
    .param p1, "clientToken"    # Landroid/os/IBinder;
    .param p2, "deviceToken"    # Landroid/os/IBinder;

    .line 1213
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->getClient(Landroid/os/IBinder;)Lcom/android/server/midi/MidiService$Client;

    move-result-object v0

    .line 1214
    .local v0, "client":Lcom/android/server/midi/MidiService$Client;
    if-nez v0, :cond_7

    return-void

    .line 1215
    :cond_7
    invoke-virtual {v0, p2}, Lcom/android/server/midi/MidiService$Client;->removeDeviceConnection(Landroid/os/IBinder;)V

    .line 1216
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 1717
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mContext:Landroid/content/Context;

    const-string v1, "MidiService"

    invoke-static {v0, v1, p2}, Lcom/android/internal/util/DumpUtils;->checkDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 1718
    :cond_b
    new-instance v0, Lcom/android/internal/util/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1720
    .local v0, "pw":Lcom/android/internal/util/IndentingPrintWriter;
    const-string v1, "MIDI Manager State:"

    invoke-virtual {v0, v1}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1721
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 1723
    const-string v1, "Devices:"

    invoke-virtual {v0, v1}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1724
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 1725
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v1

    .line 1726
    :try_start_25
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/midi/MidiService$Device;

    .line 1727
    .local v3, "device":Lcom/android/server/midi/MidiService$Device;
    invoke-virtual {v3}, Lcom/android/server/midi/MidiService$Device;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1728
    .end local v3    # "device":Lcom/android/server/midi/MidiService$Device;
    goto :goto_2f

    .line 1729
    :catchall_43
    move-exception v2

    goto :goto_7b

    :cond_45
    monitor-exit v1
    :try_end_46
    .catchall {:try_start_25 .. :try_end_46} :catchall_43

    .line 1730
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 1732
    const-string v1, "Clients:"

    invoke-virtual {v0, v1}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1733
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 1734
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    monitor-enter v2

    .line 1735
    :try_start_54
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mClients:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_74

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/midi/MidiService$Client;

    .line 1736
    .local v3, "client":Lcom/android/server/midi/MidiService$Client;
    invoke-virtual {v3}, Lcom/android/server/midi/MidiService$Client;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/internal/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 1737
    .end local v3    # "client":Lcom/android/server/midi/MidiService$Client;
    goto :goto_5e

    .line 1738
    :catchall_72
    move-exception v1

    goto :goto_79

    :cond_74
    monitor-exit v2
    :try_end_75
    .catchall {:try_start_54 .. :try_end_75} :catchall_72

    .line 1739
    invoke-virtual {v0}, Lcom/android/internal/util/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/util/IndentingPrintWriter;

    .line 1740
    return-void

    .line 1738
    :goto_79
    :try_start_79
    monitor-exit v2
    :try_end_7a
    .catchall {:try_start_79 .. :try_end_7a} :catchall_72

    throw v1

    .line 1729
    :goto_7b
    :try_start_7b
    monitor-exit v1
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_43

    throw v2
.end method

.method extractUsbDeviceName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "propertyName"    # Ljava/lang/String;

    .line 1815
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "MIDI 1.0"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method extractUsbDeviceTag(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "propertyName"    # Ljava/lang/String;

    .line 1823
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "MIDI 1.0"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceStatus(Landroid/media/midi/MidiDeviceInfo;)Landroid/media/midi/MidiDeviceStatus;
    .registers 7
    .param p1, "deviceInfo"    # Landroid/media/midi/MidiDeviceInfo;

    .line 1270
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/midi/MidiService$Device;

    .line 1271
    .local v0, "device":Lcom/android/server/midi/MidiService$Device;
    if-eqz v0, :cond_44

    .line 1274
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1275
    .local v1, "uid":I
    invoke-virtual {v0, v1}, Lcom/android/server/midi/MidiService$Device;->isUidAllowed(I)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1276
    invoke-virtual {v0}, Lcom/android/server/midi/MidiService$Device;->getDeviceStatus()Landroid/media/midi/MidiDeviceStatus;

    move-result-object v2

    return-object v2

    .line 1278
    :cond_19
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getDeviceStatus() invalid UID = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MidiService"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1279
    nop

    .line 1280
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "getDeviceStatus: invalid uid"

    const-string v4, "203549963"

    filled-new-array {v4, v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 1279
    const v3, 0x534e4554

    invoke-static {v3, v2}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 1281
    const/4 v2, 0x0

    return-object v2

    .line 1272
    .end local v1    # "uid":I
    :cond_44
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "no such device for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getDevices()[Landroid/media/midi/MidiDeviceInfo;
    .registers 2

    .line 1077
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/midi/MidiService;->getDevicesForTransport(I)[Landroid/media/midi/MidiDeviceInfo;

    move-result-object v0

    return-object v0
.end method

.method public getDevicesForTransport(I)[Landroid/media/midi/MidiDeviceInfo;
    .registers 9
    .param p1, "transport"    # I

    .line 1084
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1085
    .local v0, "deviceInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/midi/MidiDeviceInfo;>;"
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1086
    .local v1, "uid":I
    invoke-direct {p0}, Lcom/android/server/midi/MidiService;->getCallingUserId()I

    move-result v2

    .line 1088
    .local v2, "userId":I
    iget-object v3, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v3

    .line 1089
    :try_start_10
    iget-object v4, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/midi/MidiService$Device;

    .line 1090
    .local v5, "device":Lcom/android/server/midi/MidiService$Device;
    invoke-virtual {v5, v1}, Lcom/android/server/midi/MidiService$Device;->isUidAllowed(I)Z

    move-result v6

    if-eqz v6, :cond_5d

    invoke-virtual {v5, v2}, Lcom/android/server/midi/MidiService$Device;->isUserIdAllowed(I)Z

    move-result v6

    if-eqz v6, :cond_5d

    .line 1092
    const/4 v6, 0x2

    if-ne p1, v6, :cond_49

    .line 1093
    invoke-virtual {v5}, Lcom/android/server/midi/MidiService$Device;->getDeviceInfo()Landroid/media/midi/MidiDeviceInfo;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/server/midi/MidiService;->isUmpDevice(Landroid/media/midi/MidiDeviceInfo;)Z

    move-result v6

    if-eqz v6, :cond_5d

    .line 1094
    invoke-virtual {v5}, Lcom/android/server/midi/MidiService$Device;->getDeviceInfo()Landroid/media/midi/MidiDeviceInfo;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5d

    .line 1103
    .end local v5    # "device":Lcom/android/server/midi/MidiService$Device;
    :catchall_47
    move-exception v4

    goto :goto_68

    .line 1096
    .restart local v5    # "device":Lcom/android/server/midi/MidiService$Device;
    :cond_49
    const/4 v6, 0x1

    if-ne p1, v6, :cond_5d

    .line 1097
    invoke-virtual {v5}, Lcom/android/server/midi/MidiService$Device;->getDeviceInfo()Landroid/media/midi/MidiDeviceInfo;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/server/midi/MidiService;->isUmpDevice(Landroid/media/midi/MidiDeviceInfo;)Z

    move-result v6

    if-nez v6, :cond_5d

    .line 1098
    invoke-virtual {v5}, Lcom/android/server/midi/MidiService$Device;->getDeviceInfo()Landroid/media/midi/MidiDeviceInfo;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1102
    .end local v5    # "device":Lcom/android/server/midi/MidiService$Device;
    :cond_5d
    :goto_5d
    goto :goto_1a

    .line 1103
    :cond_5e
    monitor-exit v3
    :try_end_5f
    .catchall {:try_start_10 .. :try_end_5f} :catchall_47

    .line 1105
    sget-object v3, Lcom/android/server/midi/MidiService;->EMPTY_DEVICE_INFO_ARRAY:[Landroid/media/midi/MidiDeviceInfo;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/media/midi/MidiDeviceInfo;

    return-object v3

    .line 1103
    :goto_68
    :try_start_68
    monitor-exit v3
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_47

    throw v4
.end method

.method public getServiceDeviceInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/media/midi/MidiDeviceInfo;
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;

    .line 1249
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1250
    .local v0, "uid":I
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v1

    .line 1251
    :try_start_7
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_58

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/midi/MidiService$Device;

    .line 1252
    .local v3, "device":Lcom/android/server/midi/MidiService$Device;
    invoke-virtual {v3}, Lcom/android/server/midi/MidiService$Device;->getServiceInfo()Landroid/content/pm/ServiceInfo;

    move-result-object v5

    .line 1253
    .local v5, "serviceInfo":Landroid/content/pm/ServiceInfo;
    if-eqz v5, :cond_57

    iget-object v6, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 1254
    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_57

    iget-object v6, v5, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 1255
    invoke-virtual {p2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_57

    .line 1256
    invoke-virtual {v3, v0}, Lcom/android/server/midi/MidiService$Device;->isUidAllowed(I)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 1257
    invoke-virtual {v3}, Lcom/android/server/midi/MidiService$Device;->getDeviceInfo()Landroid/media/midi/MidiDeviceInfo;

    move-result-object v2

    monitor-exit v1

    return-object v2

    .line 1265
    .end local v3    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local v5    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    :catchall_40
    move-exception v2

    goto :goto_5a

    .line 1259
    .restart local v3    # "device":Lcom/android/server/midi/MidiService$Device;
    .restart local v5    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    :cond_42
    const-string v2, "185796676"

    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, ""

    filled-new-array {v2, v6, v7}, [Ljava/lang/Object;

    move-result-object v2

    const v6, 0x534e4554

    invoke-static {v6, v2}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 1260
    monitor-exit v1

    return-object v4

    .line 1263
    .end local v3    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local v5    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    :cond_57
    goto :goto_11

    .line 1264
    :cond_58
    monitor-exit v1

    return-object v4

    .line 1265
    :goto_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_7 .. :try_end_5b} :catchall_40

    throw v2
.end method

.method public openBluetoothDevice(Landroid/os/IBinder;Landroid/bluetooth/BluetoothDevice;Landroid/media/midi/IMidiDeviceOpenCallback;)V
    .registers 11
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "bluetoothDevice"    # Landroid/bluetooth/BluetoothDevice;
    .param p3, "callback"    # Landroid/media/midi/IMidiDeviceOpenCallback;

    .line 1185
    const-string v0, "MidiService"

    const-string/jumbo v1, "openBluetoothDevice()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->getClient(Landroid/os/IBinder;)Lcom/android/server/midi/MidiService$Client;

    move-result-object v0

    .line 1188
    .local v0, "client":Lcom/android/server/midi/MidiService$Client;
    if-nez v0, :cond_f

    return-void

    .line 1192
    :cond_f
    const-string v1, "MidiService"

    const-string v2, "alloc device..."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1193
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v1

    .line 1194
    :try_start_19
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mBluetoothDevices:Ljava/util/HashMap;

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/midi/MidiService$Device;

    .line 1195
    .local v2, "device":Lcom/android/server/midi/MidiService$Device;
    if-nez v2, :cond_31

    .line 1196
    new-instance v3, Lcom/android/server/midi/MidiService$Device;

    invoke-direct {v3, p0, p2}, Lcom/android/server/midi/MidiService$Device;-><init>(Lcom/android/server/midi/MidiService;Landroid/bluetooth/BluetoothDevice;)V

    move-object v2, v3

    .line 1197
    iget-object v3, p0, Lcom/android/server/midi/MidiService;->mBluetoothDevices:Ljava/util/HashMap;

    invoke-virtual {v3, p2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_31

    .line 1199
    .end local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    :catchall_2f
    move-exception v2

    goto :goto_73

    .restart local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    :cond_31
    :goto_31
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_19 .. :try_end_32} :catchall_2f

    .line 1200
    const-string v1, "MidiService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "device: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1202
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 1204
    .local v3, "identity":J
    :try_start_4c
    const-string v1, "MidiService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "addDeviceConnection() [C] device:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1205
    invoke-direct {p0}, Lcom/android/server/midi/MidiService;->getCallingUserId()I

    move-result v1

    invoke-virtual {v0, v2, p3, v1}, Lcom/android/server/midi/MidiService$Client;->addDeviceConnection(Lcom/android/server/midi/MidiService$Device;Landroid/media/midi/IMidiDeviceOpenCallback;I)V
    :try_end_69
    .catchall {:try_start_4c .. :try_end_69} :catchall_6e

    .line 1207
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1208
    nop

    .line 1209
    return-void

    .line 1207
    :catchall_6e
    move-exception v1

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1208
    throw v1

    .line 1199
    .end local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local v3    # "identity":J
    :goto_73
    :try_start_73
    monitor-exit v1
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_2f

    throw v2
.end method

.method public openDevice(Landroid/os/IBinder;Landroid/media/midi/MidiDeviceInfo;Landroid/media/midi/IMidiDeviceOpenCallback;)V
    .registers 11
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "deviceInfo"    # Landroid/media/midi/MidiDeviceInfo;
    .param p3, "callback"    # Landroid/media/midi/IMidiDeviceOpenCallback;

    .line 1111
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->getClient(Landroid/os/IBinder;)Lcom/android/server/midi/MidiService$Client;

    move-result-object v0

    .line 1112
    .local v0, "client":Lcom/android/server/midi/MidiService$Client;
    const-string v1, "MidiService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "openDevice() client:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    if-nez v0, :cond_1e

    return-void

    .line 1116
    :cond_1e
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v1

    .line 1117
    :try_start_21
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/midi/MidiService$Device;

    .line 1118
    .local v2, "device":Lcom/android/server/midi/MidiService$Device;
    const-string v3, "MidiService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  device:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1119
    if-eqz v2, :cond_c3

    .line 1122
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/midi/MidiService$Device;->isUidAllowed(I)Z

    move-result v3

    if-eqz v3, :cond_bb

    .line 1125
    invoke-direct {p0}, Lcom/android/server/midi/MidiService;->getCallingUserId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/midi/MidiService$Device;->isUserIdAllowed(I)Z

    move-result v3

    if-eqz v3, :cond_b3

    .line 1128
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_21 .. :try_end_56} :catchall_b1

    .line 1130
    invoke-virtual {p2}, Landroid/media/midi/MidiDeviceInfo;->getType()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_86

    .line 1131
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1132
    :try_start_60
    invoke-direct {p0, p2}, Lcom/android/server/midi/MidiService;->isUsbMidiDeviceInUseLocked(Landroid/media/midi/MidiDeviceInfo;)Z

    move-result v3

    if-nez v3, :cond_6d

    .line 1135
    invoke-virtual {p0, p2}, Lcom/android/server/midi/MidiService;->addUsbMidiDeviceLocked(Landroid/media/midi/MidiDeviceInfo;)V

    .line 1136
    monitor-exit v1

    goto :goto_86

    :catchall_6b
    move-exception v3

    goto :goto_84

    .line 1133
    :cond_6d
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "device already in use: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .end local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local p0    # "this":Lcom/android/server/midi/MidiService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .end local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    throw v3

    .line 1136
    .restart local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .restart local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    .restart local p0    # "this":Lcom/android/server/midi/MidiService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .restart local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    :goto_84
    monitor-exit v1
    :try_end_85
    .catchall {:try_start_60 .. :try_end_85} :catchall_6b

    throw v3

    .line 1140
    :cond_86
    :goto_86
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 1142
    .local v3, "identity":J
    :try_start_8a
    const-string v1, "MidiService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "addDeviceConnection() [B] device:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1143
    invoke-direct {p0}, Lcom/android/server/midi/MidiService;->getCallingUserId()I

    move-result v1

    invoke-virtual {v0, v2, p3, v1}, Lcom/android/server/midi/MidiService$Client;->addDeviceConnection(Lcom/android/server/midi/MidiService$Device;Landroid/media/midi/IMidiDeviceOpenCallback;I)V
    :try_end_a7
    .catchall {:try_start_8a .. :try_end_a7} :catchall_ac

    .line 1145
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1146
    nop

    .line 1147
    return-void

    .line 1145
    :catchall_ac
    move-exception v1

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1146
    throw v1

    .line 1128
    .end local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    .end local v3    # "identity":J
    :catchall_b1
    move-exception v2

    goto :goto_da

    .line 1126
    .restart local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    :cond_b3
    :try_start_b3
    new-instance v3, Ljava/lang/SecurityException;

    const-string v4, "Attempt to open virtual device with wrong user id"

    invoke-direct {v3, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .end local p0    # "this":Lcom/android/server/midi/MidiService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .end local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    throw v3

    .line 1123
    .restart local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .restart local p0    # "this":Lcom/android/server/midi/MidiService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .restart local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    :cond_bb
    new-instance v3, Ljava/lang/SecurityException;

    const-string v4, "Attempt to open private device with wrong UID"

    invoke-direct {v3, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .end local p0    # "this":Lcom/android/server/midi/MidiService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .end local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    throw v3

    .line 1120
    .restart local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .restart local p0    # "this":Lcom/android/server/midi/MidiService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .restart local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    :cond_c3
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "device does not exist: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .end local p0    # "this":Lcom/android/server/midi/MidiService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .end local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    throw v3

    .line 1128
    .end local v2    # "device":Lcom/android/server/midi/MidiService$Device;
    .restart local v0    # "client":Lcom/android/server/midi/MidiService$Client;
    .restart local p0    # "this":Lcom/android/server/midi/MidiService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "deviceInfo":Landroid/media/midi/MidiDeviceInfo;
    .restart local p3    # "callback":Landroid/media/midi/IMidiDeviceOpenCallback;
    :goto_da
    monitor-exit v1
    :try_end_db
    .catchall {:try_start_b3 .. :try_end_db} :catchall_b1

    throw v2
.end method

.method public registerDeviceServer(Landroid/media/midi/IMidiDeviceServer;II[Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;II)Landroid/media/midi/MidiDeviceInfo;
    .registers 28
    .param p1, "server"    # Landroid/media/midi/IMidiDeviceServer;
    .param p2, "numInputPorts"    # I
    .param p3, "numOutputPorts"    # I
    .param p4, "inputPortNames"    # [Ljava/lang/String;
    .param p5, "outputPortNames"    # [Ljava/lang/String;
    .param p6, "properties"    # Landroid/os/Bundle;
    .param p7, "type"    # I
    .param p8, "defaultProtocol"    # I

    .line 1222
    move-object/from16 v14, p0

    move/from16 v15, p7

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v13

    .line 1223
    .local v13, "uid":I
    invoke-direct/range {p0 .. p0}, Lcom/android/server/midi/MidiService;->getCallingUserId()I

    move-result v16

    .line 1224
    .local v16, "userId":I
    const/4 v0, 0x1

    if-ne v15, v0, :cond_13

    const/16 v0, 0x3e8

    if-ne v13, v0, :cond_14

    :cond_13
    goto :goto_1d

    .line 1225
    :cond_14
    new-instance v0, Ljava/lang/SecurityException;

    const-string/jumbo v1, "only system can create USB devices"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1226
    :goto_1d
    const/4 v0, 0x3

    if-ne v15, v0, :cond_24

    iget v0, v14, Lcom/android/server/midi/MidiService;->mBluetoothServiceUid:I

    if-ne v13, v0, :cond_25

    :cond_24
    goto :goto_2e

    .line 1227
    :cond_25
    new-instance v0, Ljava/lang/SecurityException;

    const-string/jumbo v1, "only MidiBluetoothService can create Bluetooth devices"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1230
    :goto_2e
    iget-object v12, v14, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v12

    .line 1231
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p0

    move/from16 v2, p7

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p1

    move v11, v13

    move-object/from16 v17, v12

    move/from16 v12, p8

    move/from16 v18, v13

    .end local v13    # "uid":I
    .local v18, "uid":I
    move/from16 v13, v16

    :try_start_4c
    invoke-direct/range {v1 .. v13}, Lcom/android/server/midi/MidiService;->addDeviceLocked(III[Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;Landroid/media/midi/IMidiDeviceServer;Landroid/content/pm/ServiceInfo;ZIII)Landroid/media/midi/MidiDeviceInfo;

    move-result-object v0

    monitor-exit v17

    return-object v0

    .line 1234
    :catchall_52
    move-exception v0

    monitor-exit v17
    :try_end_54
    .catchall {:try_start_4c .. :try_end_54} :catchall_52

    throw v0
.end method

.method public registerListener(Landroid/os/IBinder;Landroid/media/midi/IMidiDeviceListener;)V
    .registers 5
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "listener"    # Landroid/media/midi/IMidiDeviceListener;

    .line 1040
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->getClient(Landroid/os/IBinder;)Lcom/android/server/midi/MidiService$Client;

    move-result-object v0

    .line 1041
    .local v0, "client":Lcom/android/server/midi/MidiService$Client;
    if-nez v0, :cond_7

    return-void

    .line 1042
    :cond_7
    invoke-virtual {v0, p2}, Lcom/android/server/midi/MidiService$Client;->addListener(Landroid/media/midi/IMidiDeviceListener;)V

    .line 1044
    invoke-static {v0}, Lcom/android/server/midi/MidiService$Client;->-$$Nest$fgetmUid(Lcom/android/server/midi/MidiService$Client;)I

    move-result v1

    invoke-direct {p0, v1, p2}, Lcom/android/server/midi/MidiService;->updateStickyDeviceStatus(ILandroid/media/midi/IMidiDeviceListener;)V

    .line 1045
    return-void
.end method

.method removeUsbMidiDeviceLocked(Landroid/media/midi/MidiDeviceInfo;)V
    .registers 8
    .param p1, "info"    # Landroid/media/midi/MidiDeviceInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mUsbMidiLock"
        }
    .end annotation

    .line 1784
    invoke-virtual {p1}, Landroid/media/midi/MidiDeviceInfo;->getProperties()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1785
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "MIDI 1.0"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_18

    .line 1786
    return-void

    .line 1788
    :cond_18
    invoke-virtual {p0, v0}, Lcom/android/server/midi/MidiService;->extractUsbDeviceName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1789
    .local v1, "deviceName":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/android/server/midi/MidiService;->extractUsbDeviceTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1791
    .local v3, "tagName":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Removing "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MidiService"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1793
    const-string v4, "MIDI 2.0"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4c

    .line 1794
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mUsbMidiUniversalDeviceInUse:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_7a

    .line 1795
    :cond_4c
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    .line 1796
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7a

    .line 1797
    iget-object v2, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1798
    .local v2, "count":I
    const/4 v4, 0x1

    if-le v2, v4, :cond_75

    .line 1799
    iget-object v4, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    add-int/lit8 v5, v2, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7a

    .line 1801
    :cond_75
    iget-object v4, p0, Lcom/android/server/midi/MidiService;->mUsbMidiLegacyDeviceOpenCount:Ljava/util/HashMap;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1805
    .end local v2    # "count":I
    :cond_7a
    :goto_7a
    return-void
.end method

.method public setDeviceStatus(Landroid/media/midi/IMidiDeviceServer;Landroid/media/midi/MidiDeviceStatus;)V
    .registers 7
    .param p1, "server"    # Landroid/media/midi/IMidiDeviceServer;
    .param p2, "status"    # Landroid/media/midi/MidiDeviceStatus;

    .line 1287
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mDevicesByServer:Ljava/util/HashMap;

    invoke-interface {p1}, Landroid/media/midi/IMidiDeviceServer;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/midi/MidiService$Device;

    .line 1288
    .local v0, "device":Lcom/android/server/midi/MidiService$Device;
    if-eqz v0, :cond_47

    .line 1289
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0}, Lcom/android/server/midi/MidiService$Device;->getUid()I

    move-result v2

    if-ne v1, v2, :cond_1f

    .line 1293
    invoke-virtual {v0, p2}, Lcom/android/server/midi/MidiService$Device;->setDeviceStatus(Landroid/media/midi/MidiDeviceStatus;)V

    .line 1294
    invoke-direct {p0, v0, p2}, Lcom/android/server/midi/MidiService;->notifyDeviceStatusChanged(Lcom/android/server/midi/MidiService$Device;Landroid/media/midi/MidiDeviceStatus;)V

    goto :goto_47

    .line 1290
    :cond_1f
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setDeviceStatus() caller UID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not match device\'s UID "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1291
    invoke-virtual {v0}, Lcom/android/server/midi/MidiService$Device;->getUid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1296
    :cond_47
    :goto_47
    return-void
.end method

.method public unregisterDeviceServer(Landroid/media/midi/IMidiDeviceServer;)V
    .registers 5
    .param p1, "server"    # Landroid/media/midi/IMidiDeviceServer;

    .line 1239
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v0

    .line 1240
    :try_start_3
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByServer:Ljava/util/HashMap;

    invoke-interface {p1}, Landroid/media/midi/IMidiDeviceServer;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/midi/MidiService$Device;

    .line 1241
    .local v1, "device":Lcom/android/server/midi/MidiService$Device;
    if-eqz v1, :cond_17

    .line 1242
    invoke-virtual {v1}, Lcom/android/server/midi/MidiService$Device;->closeLocked()V

    goto :goto_17

    .line 1244
    .end local v1    # "device":Lcom/android/server/midi/MidiService$Device;
    :catchall_15
    move-exception v1

    goto :goto_19

    :cond_17
    :goto_17
    monitor-exit v0

    .line 1245
    return-void

    .line 1244
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_15

    throw v1
.end method

.method public unregisterListener(Landroid/os/IBinder;Landroid/media/midi/IMidiDeviceListener;)V
    .registers 4
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "listener"    # Landroid/media/midi/IMidiDeviceListener;

    .line 1049
    invoke-direct {p0, p1}, Lcom/android/server/midi/MidiService;->getClient(Landroid/os/IBinder;)Lcom/android/server/midi/MidiService$Client;

    move-result-object v0

    .line 1050
    .local v0, "client":Lcom/android/server/midi/MidiService$Client;
    if-nez v0, :cond_7

    return-void

    .line 1051
    :cond_7
    invoke-virtual {v0, p2}, Lcom/android/server/midi/MidiService$Client;->removeListener(Landroid/media/midi/IMidiDeviceListener;)V

    .line 1052
    return-void
.end method

.method public updateTotalBytes(Landroid/media/midi/IMidiDeviceServer;II)V
    .registers 7
    .param p1, "server"    # Landroid/media/midi/IMidiDeviceServer;
    .param p2, "totalInputBytes"    # I
    .param p3, "totalOutputBytes"    # I

    .line 1707
    iget-object v0, p0, Lcom/android/server/midi/MidiService;->mDevicesByInfo:Ljava/util/HashMap;

    monitor-enter v0

    .line 1708
    :try_start_3
    iget-object v1, p0, Lcom/android/server/midi/MidiService;->mDevicesByServer:Ljava/util/HashMap;

    invoke-interface {p1}, Landroid/media/midi/IMidiDeviceServer;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/midi/MidiService$Device;

    .line 1709
    .local v1, "device":Lcom/android/server/midi/MidiService$Device;
    if-eqz v1, :cond_17

    .line 1710
    invoke-virtual {v1, p2, p3}, Lcom/android/server/midi/MidiService$Device;->updateTotalBytes(II)V

    goto :goto_17

    .line 1712
    .end local v1    # "device":Lcom/android/server/midi/MidiService$Device;
    :catchall_15
    move-exception v1

    goto :goto_19

    :cond_17
    :goto_17
    monitor-exit v0

    .line 1713
    return-void

    .line 1712
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_15

    throw v1
.end method
