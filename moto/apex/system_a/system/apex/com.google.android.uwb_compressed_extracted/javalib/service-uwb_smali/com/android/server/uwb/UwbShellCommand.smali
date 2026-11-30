.class public Lcom/android/server/uwb/UwbShellCommand;
.super Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;
.source "UwbShellCommand.java"


# static fields
.field public static final DEFAULT_ALIRO_OPEN_RANGING_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

.field public static final DEFAULT_CCC_OPEN_RANGING_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

.field public static final DEFAULT_DL_TDOA_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

.field public static final DEFAULT_DL_TDOA_RANGING_ROUNDS_UPDATE:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

.field public static final DEFAULT_FIRA_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

.field public static final DEFAULT_RADAR_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

.field private static final NON_PRIVILEGED_COMMANDS:[Ljava/lang/String;

.field public static SHELL_PACKAGE_NAME:Ljava/lang/String; = "com.android.shell"

.field private static sSessionHandleIdNext:I

.field private static final sSessionIdToInfo:Ljava/util/Map;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeviceConfig:Lcom/android/server/uwb/DeviceConfigFacade;

.field private final mLooper:Landroid/os/Looper;

.field private final mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

.field private final mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

.field private final mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

.field private final mUwbDiagnostics:Lcom/android/server/uwb/UwbDiagnostics;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private final mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

.field private final mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;


# direct methods
.method public static synthetic $r8$lambda$3db-HEaa93nbTtWuHrHxWVJy21o(Lcom/android/server/uwb/UwbShellCommand;Ljava/lang/String;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbShellCommand;->lambda$onCommand$1(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DdsmCyX_i9xb6pwrO-TSV5PMT7g(Lcom/android/server/uwb/UwbShellCommand;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand;->lambda$onCommand$2()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$S20OhfBnM4xSRJ66TurdAySKqRs(Ljava/lang/Integer;)I
    .registers 1

    .line 1295
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$eTUjFGg68x-QgQfuW2G59O5hAHQ(Lcom/android/server/uwb/UwbShellCommand;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand;->lambda$onCommand$3()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsSessionIdToInfo()Ljava/util/Map;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smbundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/uwb/UwbShellCommand;->bundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 27

    .line 161
    const-string v25, "disable-diagnostics-notification"

    const-string v26, "take-bugreport"

    const-string v1, "help"

    const-string v2, "status"

    const-string v3, "get-country-code"

    const-string v4, "get-log-mode"

    const-string v5, "enable-uwb"

    const-string v6, "disable-uwb"

    const-string v7, "enable-uwb-hw"

    const-string v8, "disable-uwb-hw"

    const-string v9, "simulate-app-state-change"

    const-string v10, "start-fira-ranging-session"

    const-string v11, "start-dl-tdoa-ranging-session"

    const-string v12, "start-ccc-ranging-session"

    const-string v13, "start-aliro-ranging-session"

    const-string v14, "start-radar-session"

    const-string v15, "reconfigure-fira-ranging-session"

    const-string v16, "update-dl-tdoa-ranging-rounds"

    const-string v17, "get-ranging-session-reports"

    const-string v18, "get-all-ranging-session-reports"

    const-string v19, "stop-ranging-session"

    const-string v20, "stop-radar-session"

    const-string v21, "stop-all-ranging-sessions"

    const-string v22, "stop-all-radar-sessions"

    const-string v23, "get-specification-info"

    const-string v24, "enable-diagnostics-notification"

    filled-new-array/range {v1 .. v26}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->NON_PRIVILEGED_COMMANDS:[Ljava/lang/String;

    .line 191
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>()V

    sget-object v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_1_1:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 193
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 194
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v2, 0x0

    .line 195
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/16 v3, 0x9

    .line 196
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 197
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 198
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v4, 0x2

    new-array v5, v4, [B

    fill-array-data v5, :array_1e8

    .line 199
    invoke-static {v5}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    new-array v5, v1, [Landroid/uwb/UwbAddress;

    new-array v6, v4, [B

    fill-array-data v6, :array_1ee

    .line 200
    invoke-static {v6}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDestAddressList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 201
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 202
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    new-array v5, v4, [B

    fill-array-data v5, :array_1f4

    .line 203
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setVendorId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v5, 0x6

    new-array v6, v5, [B

    fill-array-data v6, :array_1fa

    .line 204
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStaticStsIV([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_FIRA_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 207
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>()V

    sget-object v6, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;->PROTOCOL_VERSION_2_0:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    .line 210
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 211
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 212
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/16 v6, 0x8

    .line 213
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 214
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    const/4 v6, 0x5

    .line 215
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 216
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 218
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    .line 219
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSfdId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    new-array v6, v4, [B

    fill-array-data v6, :array_202

    .line 220
    invoke-static {v6}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    new-array v4, v4, [B

    fill-array-data v4, :array_208

    .line 221
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setVendorId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    new-array v4, v5, [B

    fill-array-data v4, :array_20e

    .line 222
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStaticStsIV([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_DL_TDOA_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 225
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;-><init>()V

    const-wide/16 v6, 0x1

    .line 227
    invoke-virtual {v0, v6, v7}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object v0

    .line 228
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setNoOfRangingRounds(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object v0

    new-array v4, v1, [B

    aput-byte v2, v4, v2

    .line 229
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setRangingRoundIndexes([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_DL_TDOA_RANGING_ROUNDS_UPDATE:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    .line 232
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;-><init>()V

    sget-object v4, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    .line 234
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 235
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    new-instance v4, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    invoke-direct {v4, v2, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;-><init>(II)V

    .line 236
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 240
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const/4 v4, 0x4

    .line 241
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 242
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    const/4 v6, 0x3

    .line 243
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 244
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 245
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 246
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 247
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    .line 248
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_CCC_OPEN_RANGING_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 251
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;-><init>()V

    sget-object v7, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    .line 253
    invoke-virtual {v0, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setProtocolVersion(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 254
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    new-instance v7, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    invoke-direct {v7, v1, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;-><init>(II)V

    .line 255
    invoke-virtual {v0, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 259
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 260
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 261
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 262
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 263
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 264
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 265
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 266
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    .line 267
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    const/16 v4, 0x20

    new-array v4, v4, [B

    fill-array-data v4, :array_216

    .line 268
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_ALIRO_OPEN_RANGING_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    .line 273
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;-><init>()V

    .line 275
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const/16 v4, 0x40

    .line 276
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setBurstPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const/16 v5, 0x12c0

    .line 277
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const/16 v5, 0x10

    .line 278
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepsPerBurst(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 279
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 280
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const/16 v3, 0x14

    .line 281
    invoke-virtual {v0, v3}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 282
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 283
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const/16 v1, 0xb

    .line 284
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    const/16 v1, 0x32

    .line 285
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 286
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 287
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 288
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setNumberOfBursts(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    .line 289
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setRadarDataType(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_RADAR_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    .line 291
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    .line 292
    sput v2, Lcom/android/server/uwb/UwbShellCommand;->sSessionHandleIdNext:I

    return-void

    nop

    :array_1e8
    .array-data 1
        0x4t
        0x6t
    .end array-data

    nop

    :array_1ee
    .array-data 1
        0x4t
        0x6t
    .end array-data

    nop

    :array_1f4
    .array-data 1
        0x8t
        0x7t
    .end array-data

    nop

    :array_1fa
    .array-data 1
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
    .end array-data

    nop

    :array_202
    .array-data 1
        0x4t
        0x6t
    .end array-data

    nop

    :array_208
    .array-data 1
        0x8t
        0x7t
    .end array-data

    nop

    :array_20e
    .array-data 1
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
    .end array-data

    nop

    :array_216
    .array-data 1
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
        0x10t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
        0x10t
    .end array-data
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/UwbServiceImpl;Landroid/content/Context;)V
    .registers 4

    .line 305
    invoke-direct {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;-><init>()V

    .line 306
    iput-object p1, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 307
    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    .line 308
    iput-object p3, p0, Lcom/android/server/uwb/UwbShellCommand;->mContext:Landroid/content/Context;

    .line 309
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getUwbCountryCode()Lcom/android/server/uwb/UwbCountryCode;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 310
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getUciLogModeStore()Lcom/android/server/uwb/UciLogModeStore;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    .line 311
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getNativeUwbManager()Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 312
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    .line 313
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getUwbDiagnostics()Lcom/android/server/uwb/UwbDiagnostics;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbDiagnostics:Lcom/android/server/uwb/UwbDiagnostics;

    .line 314
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mDeviceConfig:Lcom/android/server/uwb/DeviceConfigFacade;

    .line 315
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceLooper()Landroid/os/Looper;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbShellCommand;->mLooper:Landroid/os/Looper;

    return-void
.end method

.method private static argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1759
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 1761
    :cond_8
    invoke-virtual {p2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 p0, 0x0

    return p0

    .line 1764
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' or \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' as next arg but got \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private buildAliroOpenRangingParams()Landroid/util/Pair;
    .registers 10

    .line 1041
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_ALIRO_OPEN_RANGING_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    invoke-direct {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;)V

    .line 1044
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_d
    if-eqz v1, :cond_2dc

    .line 1045
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x2

    const/4 v7, 0x1

    sparse-switch v4, :sswitch_data_2ea

    :goto_1c
    move v4, v5

    goto/16 :goto_18d

    :sswitch_1f
    const-string v4, "--channel"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28

    goto :goto_1c

    :cond_28
    const/16 v4, 0x1b

    goto/16 :goto_18d

    :sswitch_2c
    const-string v4, "--hopping-sequence"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    goto :goto_1c

    :cond_35
    const/16 v4, 0x1a

    goto/16 :goto_18d

    :sswitch_39
    const-string v4, "--session-key"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_42

    goto :goto_1c

    :cond_42
    const/16 v4, 0x19

    goto/16 :goto_18d

    :sswitch_46
    const-string v4, "--num-slots-per-round"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4f

    goto :goto_1c

    :cond_4f
    const/16 v4, 0x18

    goto/16 :goto_18d

    :sswitch_53
    const-string v4, "--num-chaps-per-slot"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5c

    goto :goto_1c

    :cond_5c
    const/16 v4, 0x17

    goto/16 :goto_18d

    :sswitch_60
    const-string v4, "--ran-multiplier"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_69

    goto :goto_1c

    :cond_69
    const/16 v4, 0x16

    goto/16 :goto_18d

    :sswitch_6d
    const-string v4, "--sync-code-index"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_76

    goto :goto_1c

    :cond_76
    const/16 v4, 0x15

    goto/16 :goto_18d

    :sswitch_7a
    const-string v4, "--num-responder-nodes"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_83

    goto :goto_1c

    :cond_83
    const/16 v4, 0x14

    goto/16 :goto_18d

    :sswitch_87
    const-string v4, "-u"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_90

    goto :goto_1c

    :cond_90
    const/16 v4, 0x13

    goto/16 :goto_18d

    :sswitch_94
    const-string v4, "-s"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9e

    goto/16 :goto_1c

    :cond_9e
    const/16 v4, 0x12

    goto/16 :goto_18d

    :sswitch_a2
    const-string v4, "-r"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ac

    goto/16 :goto_1c

    :cond_ac
    const/16 v4, 0x11

    goto/16 :goto_18d

    :sswitch_b0
    const-string v4, "-p"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ba

    goto/16 :goto_1c

    :cond_ba
    const/16 v4, 0x10

    goto/16 :goto_18d

    :sswitch_be
    const-string v4, "-o"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c8

    goto/16 :goto_1c

    :cond_c8
    const/16 v4, 0xf

    goto/16 :goto_18d

    :sswitch_cc
    const-string v4, "-n"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d6

    goto/16 :goto_1c

    :cond_d6
    const/16 v4, 0xe

    goto/16 :goto_18d

    :sswitch_da
    const-string v4, "-m"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e4

    goto/16 :goto_1c

    :cond_e4
    const/16 v4, 0xd

    goto/16 :goto_18d

    :sswitch_e8
    const-string v4, "-k"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f2

    goto/16 :goto_1c

    :cond_f2
    const/16 v4, 0xc

    goto/16 :goto_18d

    :sswitch_f6
    const-string v4, "-i"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_100

    goto/16 :goto_1c

    :cond_100
    const/16 v4, 0xb

    goto/16 :goto_18d

    :sswitch_104
    const-string v4, "-h"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    goto/16 :goto_1c

    :cond_10e
    const/16 v4, 0xa

    goto/16 :goto_18d

    :sswitch_112
    const-string v4, "-c"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11c

    goto/16 :goto_1c

    :cond_11c
    const/16 v4, 0x9

    goto/16 :goto_18d

    :sswitch_120
    const-string v4, "-b"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12a

    goto/16 :goto_1c

    :cond_12a
    const/16 v4, 0x8

    goto/16 :goto_18d

    :sswitch_12e
    const-string v4, "-a"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_138

    goto/16 :goto_1c

    :cond_138
    const/4 v4, 0x7

    goto :goto_18d

    :sswitch_13a
    const-string v4, "-S"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_144

    goto/16 :goto_1c

    :cond_144
    const/4 v4, 0x6

    goto :goto_18d

    :sswitch_146
    const-string v4, "--session-id"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_150

    goto/16 :goto_1c

    :cond_150
    const/4 v4, 0x5

    goto :goto_18d

    :sswitch_152
    const-string v4, "--hopping-config-mode"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15c

    goto/16 :goto_1c

    :cond_15c
    const/4 v4, 0x4

    goto :goto_18d

    :sswitch_15e
    const-string v4, "--sts-index"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_168

    goto/16 :goto_1c

    :cond_168
    const/4 v4, 0x3

    goto :goto_18d

    :sswitch_16a
    const-string v4, "--pulse-shape-combo"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_174

    goto/16 :goto_1c

    :cond_174
    move v4, v6

    goto :goto_18d

    :sswitch_176
    const-string v4, "--blocking"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_180

    goto/16 :goto_1c

    :cond_180
    move v4, v7

    goto :goto_18d

    :sswitch_182
    const-string v4, "--uwb-config"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_18c

    goto/16 :goto_1c

    :cond_18c
    move v4, v2

    :goto_18d
    const/4 v8, 0x0

    packed-switch v4, :pswitch_data_35c

    .line 1110
    const-string p0, "Unsupported option: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v8

    .line 1073
    :pswitch_19b
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1063
    :pswitch_1a8
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1071
    :pswitch_1b5
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1069
    :pswitch_1c2
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1067
    :pswitch_1cf
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1102
    :pswitch_1dc
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 1103
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_1f7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x40

    if-ne v4, v5, :cond_1f1

    goto :goto_1f7

    .line 1106
    :cond_1f1
    const-string p0, "sessionKey expecting 16 or 32 bytes"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v8

    .line 1104
    :cond_1f7
    :goto_1f7
    invoke-static {}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decode(Ljava/lang/CharSequence;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1065
    :pswitch_204
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1088
    :pswitch_211
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 1089
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v4, "aes"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_237

    const-string v4, "default"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_232

    .line 1093
    const-string p0, "Unknown hopping sequence: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v8

    .line 1090
    :cond_232
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1091
    :cond_237
    invoke-virtual {v0, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1061
    :pswitch_23c
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto/16 :goto_2d6

    .line 1075
    :pswitch_249
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 1076
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_398

    goto :goto_278

    :sswitch_258
    const-string v4, "continuous"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_261

    goto :goto_278

    :cond_261
    move v5, v6

    goto :goto_278

    :sswitch_263
    const-string v4, "none"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_26c

    goto :goto_278

    :cond_26c
    move v5, v7

    goto :goto_278

    :sswitch_26e
    const-string v4, "adaptive"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_277

    goto :goto_278

    :cond_277
    move v5, v2

    :goto_278
    packed-switch v5, :pswitch_data_3a6

    .line 1083
    const-string p0, "Unknown hopping config mode: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v8

    .line 1079
    :pswitch_285
    invoke-virtual {v0, v7}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto :goto_2d6

    .line 1077
    :pswitch_289
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto :goto_2d6

    .line 1081
    :pswitch_28d
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto :goto_2d6

    .line 1098
    :pswitch_291
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1099
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto :goto_2d6

    .line 1050
    :pswitch_29d
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1051
    array-length v4, v1

    if-ne v4, v6, :cond_2bf

    .line 1055
    new-instance v4, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;

    aget-object v5, v1, v2

    .line 1057
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    aget-object v1, v1, v7

    .line 1058
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v4, v5, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;-><init>(II)V

    .line 1055
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    goto :goto_2d6

    .line 1052
    :cond_2bf
    const-string p0, "Erroneous pulse combo: "

    .line 1053
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v8

    :pswitch_2c9
    move v3, v7

    goto :goto_2d6

    .line 1048
    :pswitch_2cb
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;

    .line 1044
    :goto_2d6
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_d

    .line 1114
    :cond_2dc
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_2ea
    .sparse-switch
        -0x28471ab1 -> :sswitch_182
        -0x26ac2e2b -> :sswitch_176
        -0x2403e972 -> :sswitch_16a
        -0x1feba429 -> :sswitch_15e
        -0x178abde4 -> :sswitch_152
        -0x16855eae -> :sswitch_146
        0x5c6 -> :sswitch_13a
        0x5d4 -> :sswitch_12e
        0x5d5 -> :sswitch_120
        0x5d6 -> :sswitch_112
        0x5db -> :sswitch_104
        0x5dc -> :sswitch_f6
        0x5de -> :sswitch_e8
        0x5e0 -> :sswitch_da
        0x5e1 -> :sswitch_cc
        0x5e2 -> :sswitch_be
        0x5e3 -> :sswitch_b0
        0x5e5 -> :sswitch_a2
        0x5e6 -> :sswitch_94
        0x5e8 -> :sswitch_87
        0x14d68f3f -> :sswitch_7a
        0x1dbb3dc4 -> :sswitch_6d
        0x2c8ee5cf -> :sswitch_60
        0x3958f5e3 -> :sswitch_53
        0x40d7dd5f -> :sswitch_46
        0x45d99108 -> :sswitch_39
        0x4b6729b3 -> :sswitch_2c
        0x7ea7e363 -> :sswitch_1f
    .end sparse-switch

    :pswitch_data_35c
    .packed-switch 0x0
        :pswitch_2cb
        :pswitch_2c9
        :pswitch_29d
        :pswitch_291
        :pswitch_249
        :pswitch_23c
        :pswitch_291
        :pswitch_211
        :pswitch_2c9
        :pswitch_204
        :pswitch_249
        :pswitch_23c
        :pswitch_1dc
        :pswitch_1cf
        :pswitch_1c2
        :pswitch_1b5
        :pswitch_29d
        :pswitch_1a8
        :pswitch_19b
        :pswitch_2cb
        :pswitch_1c2
        :pswitch_19b
        :pswitch_1a8
        :pswitch_1cf
        :pswitch_1b5
        :pswitch_1dc
        :pswitch_211
        :pswitch_204
    .end packed-switch

    :sswitch_data_398
    .sparse-switch
        -0x4dd8298a -> :sswitch_26e
        0x33af38 -> :sswitch_263
        0x1698d30f -> :sswitch_258
    .end sparse-switch

    :pswitch_data_3a6
    .packed-switch 0x0
        :pswitch_28d
        :pswitch_289
        :pswitch_285
    .end packed-switch
.end method

.method private buildCccOpenRangingParams()Landroid/util/Pair;
    .registers 10

    .line 973
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_CCC_OPEN_RANGING_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    invoke-direct {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;)V

    .line 976
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_d
    if-eqz v1, :cond_298

    .line 977
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x2

    const/4 v7, 0x1

    sparse-switch v4, :sswitch_data_2a6

    :goto_1c
    move v4, v5

    goto/16 :goto_171

    :sswitch_1f
    const-string v4, "--channel"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28

    goto :goto_1c

    :cond_28
    const/16 v4, 0x19

    goto/16 :goto_171

    :sswitch_2c
    const-string v4, "--hopping-sequence"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    goto :goto_1c

    :cond_35
    const/16 v4, 0x18

    goto/16 :goto_171

    :sswitch_39
    const-string v4, "--num-slots-per-round"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_42

    goto :goto_1c

    :cond_42
    const/16 v4, 0x17

    goto/16 :goto_171

    :sswitch_46
    const-string v4, "--num-chaps-per-slot"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4f

    goto :goto_1c

    :cond_4f
    const/16 v4, 0x16

    goto/16 :goto_171

    :sswitch_53
    const-string v4, "--ran-multiplier"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5c

    goto :goto_1c

    :cond_5c
    const/16 v4, 0x15

    goto/16 :goto_171

    :sswitch_60
    const-string v4, "--sync-code-index"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_69

    goto :goto_1c

    :cond_69
    const/16 v4, 0x14

    goto/16 :goto_171

    :sswitch_6d
    const-string v4, "--num-responder-nodes"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_76

    goto :goto_1c

    :cond_76
    const/16 v4, 0x13

    goto/16 :goto_171

    :sswitch_7a
    const-string v4, "-u"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_83

    goto :goto_1c

    :cond_83
    const/16 v4, 0x12

    goto/16 :goto_171

    :sswitch_87
    const-string v4, "-s"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_90

    goto :goto_1c

    :cond_90
    const/16 v4, 0x11

    goto/16 :goto_171

    :sswitch_94
    const-string v4, "-r"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9e

    goto/16 :goto_1c

    :cond_9e
    const/16 v4, 0x10

    goto/16 :goto_171

    :sswitch_a2
    const-string v4, "-p"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ac

    goto/16 :goto_1c

    :cond_ac
    const/16 v4, 0xf

    goto/16 :goto_171

    :sswitch_b0
    const-string v4, "-o"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ba

    goto/16 :goto_1c

    :cond_ba
    const/16 v4, 0xe

    goto/16 :goto_171

    :sswitch_be
    const-string v4, "-n"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c8

    goto/16 :goto_1c

    :cond_c8
    const/16 v4, 0xd

    goto/16 :goto_171

    :sswitch_cc
    const-string v4, "-m"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d6

    goto/16 :goto_1c

    :cond_d6
    const/16 v4, 0xc

    goto/16 :goto_171

    :sswitch_da
    const-string v4, "-i"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e4

    goto/16 :goto_1c

    :cond_e4
    const/16 v4, 0xb

    goto/16 :goto_171

    :sswitch_e8
    const-string v4, "-h"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f2

    goto/16 :goto_1c

    :cond_f2
    const/16 v4, 0xa

    goto/16 :goto_171

    :sswitch_f6
    const-string v4, "-c"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_100

    goto/16 :goto_1c

    :cond_100
    const/16 v4, 0x9

    goto/16 :goto_171

    :sswitch_104
    const-string v4, "-b"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    goto/16 :goto_1c

    :cond_10e
    const/16 v4, 0x8

    goto/16 :goto_171

    :sswitch_112
    const-string v4, "-a"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11c

    goto/16 :goto_1c

    :cond_11c
    const/4 v4, 0x7

    goto :goto_171

    :sswitch_11e
    const-string v4, "-S"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_128

    goto/16 :goto_1c

    :cond_128
    const/4 v4, 0x6

    goto :goto_171

    :sswitch_12a
    const-string v4, "--session-id"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_134

    goto/16 :goto_1c

    :cond_134
    const/4 v4, 0x5

    goto :goto_171

    :sswitch_136
    const-string v4, "--hopping-config-mode"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_140

    goto/16 :goto_1c

    :cond_140
    const/4 v4, 0x4

    goto :goto_171

    :sswitch_142
    const-string v4, "--sts-index"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14c

    goto/16 :goto_1c

    :cond_14c
    const/4 v4, 0x3

    goto :goto_171

    :sswitch_14e
    const-string v4, "--pulse-shape-combo"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_158

    goto/16 :goto_1c

    :cond_158
    move v4, v6

    goto :goto_171

    :sswitch_15a
    const-string v4, "--blocking"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_164

    goto/16 :goto_1c

    :cond_164
    move v4, v7

    goto :goto_171

    :sswitch_166
    const-string v4, "--uwb-config"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_170

    goto/16 :goto_1c

    :cond_170
    move v4, v2

    :goto_171
    const/4 v8, 0x0

    packed-switch v4, :pswitch_data_310

    .line 1033
    const-string p0, "Unsupported option: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v8

    .line 1005
    :pswitch_17f
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setSyncCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 995
    :pswitch_18c
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 1003
    :pswitch_199
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumSlotsPerRound(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 1001
    :pswitch_1a6
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumResponderNodes(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 999
    :pswitch_1b3
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setNumChapsPerSlot(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 997
    :pswitch_1c0
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setChannel(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 1020
    :pswitch_1cd
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 1021
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v4, "aes"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f3

    const-string v4, "default"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1ee

    .line 1025
    const-string p0, "Unknown hopping sequence: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v8

    .line 1022
    :cond_1ee
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 1023
    :cond_1f3
    invoke-virtual {v0, v7}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingSequence(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 993
    :pswitch_1f8
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto/16 :goto_292

    .line 1007
    :pswitch_205
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 1008
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_348

    goto :goto_234

    :sswitch_214
    const-string v4, "continuous"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_21d

    goto :goto_234

    :cond_21d
    move v5, v6

    goto :goto_234

    :sswitch_21f
    const-string v4, "none"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_228

    goto :goto_234

    :cond_228
    move v5, v7

    goto :goto_234

    :sswitch_22a
    const-string v4, "adaptive"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_233

    goto :goto_234

    :cond_233
    move v5, v2

    :goto_234
    packed-switch v5, :pswitch_data_356

    .line 1015
    const-string p0, "Unknown hopping config mode: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v8

    .line 1011
    :pswitch_241
    invoke-virtual {v0, v7}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto :goto_292

    .line 1009
    :pswitch_245
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto :goto_292

    .line 1013
    :pswitch_249
    invoke-virtual {v0, v6}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setHoppingConfigMode(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto :goto_292

    .line 1030
    :pswitch_24d
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1031
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setStsIndex(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto :goto_292

    .line 982
    :pswitch_259
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 983
    array-length v4, v1

    if-ne v4, v6, :cond_27b

    .line 987
    new-instance v4, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;

    aget-object v5, v1, v2

    .line 989
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    aget-object v1, v1, v7

    .line 990
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v4, v5, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;-><init>(II)V

    .line 987
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setPulseShapeCombo(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccPulseShapeCombo;)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    goto :goto_292

    .line 984
    :cond_27b
    const-string p0, "Erroneous pulse combo: "

    .line 985
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v8

    :pswitch_285
    move v3, v7

    goto :goto_292

    .line 980
    :pswitch_287
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->setUwbConfig(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;

    .line 976
    :goto_292
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_d

    .line 1037
    :cond_298
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_2a6
    .sparse-switch
        -0x28471ab1 -> :sswitch_166
        -0x26ac2e2b -> :sswitch_15a
        -0x2403e972 -> :sswitch_14e
        -0x1feba429 -> :sswitch_142
        -0x178abde4 -> :sswitch_136
        -0x16855eae -> :sswitch_12a
        0x5c6 -> :sswitch_11e
        0x5d4 -> :sswitch_112
        0x5d5 -> :sswitch_104
        0x5d6 -> :sswitch_f6
        0x5db -> :sswitch_e8
        0x5dc -> :sswitch_da
        0x5e0 -> :sswitch_cc
        0x5e1 -> :sswitch_be
        0x5e2 -> :sswitch_b0
        0x5e3 -> :sswitch_a2
        0x5e5 -> :sswitch_94
        0x5e6 -> :sswitch_87
        0x5e8 -> :sswitch_7a
        0x14d68f3f -> :sswitch_6d
        0x1dbb3dc4 -> :sswitch_60
        0x2c8ee5cf -> :sswitch_53
        0x3958f5e3 -> :sswitch_46
        0x40d7dd5f -> :sswitch_39
        0x4b6729b3 -> :sswitch_2c
        0x7ea7e363 -> :sswitch_1f
    .end sparse-switch

    :pswitch_data_310
    .packed-switch 0x0
        :pswitch_287
        :pswitch_285
        :pswitch_259
        :pswitch_24d
        :pswitch_205
        :pswitch_1f8
        :pswitch_24d
        :pswitch_1cd
        :pswitch_285
        :pswitch_1c0
        :pswitch_205
        :pswitch_1f8
        :pswitch_1b3
        :pswitch_1a6
        :pswitch_199
        :pswitch_259
        :pswitch_18c
        :pswitch_17f
        :pswitch_287
        :pswitch_1a6
        :pswitch_17f
        :pswitch_18c
        :pswitch_1b3
        :pswitch_199
        :pswitch_1cd
        :pswitch_1c0
    .end packed-switch

    :sswitch_data_348
    .sparse-switch
        -0x4dd8298a -> :sswitch_22a
        0x33af38 -> :sswitch_21f
        0x1698d30f -> :sswitch_214
    .end sparse-switch

    :pswitch_data_356
    .packed-switch 0x0
        :pswitch_249
        :pswitch_245
        :pswitch_241
    .end packed-switch
.end method

.method private buildDlTdoaOpenSessionParams()Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;
    .registers 13

    .line 873
    sget-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_DL_TDOA_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 874
    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_DL_TDOA_RANGING_ROUNDS_UPDATE:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    .line 876
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_a
    const/4 v5, 0x0

    if-eqz v2, :cond_295

    .line 877
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/16 v7, 0xc

    const/4 v8, 0x4

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, -0x1

    sparse-switch v6, :sswitch_data_2ac

    goto/16 :goto_171

    :sswitch_1f
    const-string v6, "--slot-duration-rstu"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_29

    goto/16 :goto_171

    :cond_29
    const/16 v11, 0x19

    goto/16 :goto_171

    :sswitch_2d
    const-string v6, "--slots-per-ranging-round"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_37

    goto/16 :goto_171

    :cond_37
    const/16 v11, 0x18

    goto/16 :goto_171

    :sswitch_3b
    const-string v6, "--sts-iv"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_45

    goto/16 :goto_171

    :cond_45
    const/16 v11, 0x17

    goto/16 :goto_171

    :sswitch_49
    const-string v6, "--device-address"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_53

    goto/16 :goto_171

    :cond_53
    const/16 v11, 0x16

    goto/16 :goto_171

    :sswitch_57
    const-string v6, "--max-ranging-round-retries"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_61

    goto/16 :goto_171

    :cond_61
    const/16 v11, 0x15

    goto/16 :goto_171

    :sswitch_65
    const-string v6, "--max-number-of-measurements"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6f

    goto/16 :goto_171

    :cond_6f
    const/16 v11, 0x14

    goto/16 :goto_171

    :sswitch_73
    const-string v6, "--ranging-interval-ms"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7d

    goto/16 :goto_171

    :cond_7d
    const/16 v11, 0x13

    goto/16 :goto_171

    :sswitch_81
    const-string v6, "-v"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8b

    goto/16 :goto_171

    :cond_8b
    const/16 v11, 0x12

    goto/16 :goto_171

    :sswitch_8f
    const-string v6, "-s"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_99

    goto/16 :goto_171

    :cond_99
    const/16 v11, 0x11

    goto/16 :goto_171

    :sswitch_9d
    const-string v6, "-l"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a7

    goto/16 :goto_171

    :cond_a7
    const/16 v11, 0x10

    goto/16 :goto_171

    :sswitch_ab
    const-string v6, "-j"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b5

    goto/16 :goto_171

    :cond_b5
    const/16 v11, 0xf

    goto/16 :goto_171

    :sswitch_b9
    const-string v6, "-i"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c3

    goto/16 :goto_171

    :cond_c3
    const/16 v11, 0xe

    goto/16 :goto_171

    :sswitch_c7
    const-string v6, "-h"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d1

    goto/16 :goto_171

    :cond_d1
    const/16 v11, 0xd

    goto/16 :goto_171

    :sswitch_d5
    const-string v6, "-g"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_df

    goto/16 :goto_171

    :cond_df
    move v11, v7

    goto/16 :goto_171

    :sswitch_e2
    const-string v6, "-d"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ec

    goto/16 :goto_171

    :cond_ec
    const/16 v11, 0xb

    goto/16 :goto_171

    :sswitch_f0
    const-string v6, "-c"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fa

    goto/16 :goto_171

    :cond_fa
    const/16 v11, 0xa

    goto/16 :goto_171

    :sswitch_fe
    const-string v6, "-b"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_108

    goto/16 :goto_171

    :cond_108
    const/16 v11, 0x9

    goto/16 :goto_171

    :sswitch_10c
    const-string v6, "-a"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_116

    goto/16 :goto_171

    :cond_116
    const/16 v11, 0x8

    goto/16 :goto_171

    :sswitch_11a
    const-string v6, "--number-of-ranging-rounds"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_123

    goto :goto_171

    :cond_123
    const/4 v11, 0x7

    goto :goto_171

    :sswitch_125
    const-string v6, "--channel-number"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12e

    goto :goto_171

    :cond_12e
    const/4 v11, 0x6

    goto :goto_171

    :sswitch_130
    const-string v6, "--session-id"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_139

    goto :goto_171

    :cond_139
    const/4 v11, 0x5

    goto :goto_171

    :sswitch_13b
    const-string v6, "--vendor-id"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_144

    goto :goto_171

    :cond_144
    move v11, v8

    goto :goto_171

    :sswitch_146
    const-string v6, "--blocking"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_14f

    goto :goto_171

    :cond_14f
    const/4 v11, 0x3

    goto :goto_171

    :sswitch_151
    const-string v6, "--preamble-code-index"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_15a

    goto :goto_171

    :cond_15a
    move v11, v9

    goto :goto_171

    :sswitch_15c
    const-string v6, "--error-streak-timeout-ms"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_165

    goto :goto_171

    :cond_165
    move v11, v10

    goto :goto_171

    :sswitch_167
    const-string v6, "--ranging-round-indexes"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_170

    goto :goto_171

    :cond_170
    move v11, v3

    :goto_171
    packed-switch v11, :pswitch_data_316

    .line 951
    const-string p0, "Unsupported option: "

    invoke-virtual {p0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v5

    .line 930
    :pswitch_17e
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 931
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxRangingRoundRetries(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 926
    :pswitch_18b
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 927
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxNumberOfMeasurements(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 890
    :pswitch_198
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 889
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotsPerRangingRound(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 897
    :pswitch_1a5
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 896
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingIntervalMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 892
    :pswitch_1b2
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 893
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotDurationRstu(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 902
    :pswitch_1bf
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 903
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v7, :cond_1da

    .line 905
    invoke-static {}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    move-result-object v5

    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/base/Ascii;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decode(Ljava/lang/CharSequence;)[B

    move-result-object v2

    .line 904
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStaticStsIV([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 907
    :cond_1da
    const-string p0, "staticSTSIV expecting 6 bytes"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v5

    .line 922
    :pswitch_1e0
    invoke-static {v9}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 923
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v5

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 924
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 921
    invoke-static {v2}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v2

    .line 920
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 939
    :pswitch_1fd
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 940
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setNoOfRangingRounds(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    goto/16 :goto_28f

    .line 887
    :pswitch_20a
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_28f

    .line 881
    :pswitch_217
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 882
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    int-to-long v5, v2

    .line 883
    invoke-virtual {v1, v5, v6}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    goto :goto_28f

    .line 911
    :pswitch_227
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 912
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v8, :cond_241

    .line 914
    invoke-static {}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    move-result-object v5

    invoke-static {v2}, Lcom/android/x/uwb/com/google/common/base/Ascii;->toUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decode(Ljava/lang/CharSequence;)[B

    move-result-object v2

    .line 913
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setVendorId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_28f

    .line 916
    :cond_241
    const-string p0, "vendorId expecting 2 bytes"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v5

    :pswitch_247
    move v4, v10

    goto :goto_28f

    .line 900
    :pswitch_249
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 899
    invoke-virtual {v0, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_28f

    .line 934
    :pswitch_255
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v5, v2

    .line 935
    invoke-virtual {v0, v5, v6}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingErrorStreakTimeoutMs(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_28f

    .line 943
    :pswitch_262
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v5, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda5;

    invoke-direct {v5}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda5;-><init>()V

    .line 944
    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v2

    .line 945
    array-length v5, v2

    new-array v5, v5, [B

    move v6, v3

    .line 946
    :goto_281
    array-length v7, v2

    if-ge v6, v7, :cond_28c

    .line 947
    aget v7, v2, v6

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_281

    .line 949
    :cond_28c
    invoke-virtual {v1, v5}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setRangingRoundIndexes([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    .line 876
    :goto_28f
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_a

    .line 956
    :cond_295
    new-instance p0, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;

    invoke-direct {p0, v5}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;-><init>(Lcom/android/server/uwb/UwbShellCommand-IA;)V

    .line 957
    invoke-static {p0, v4}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->-$$Nest$fputshouldBlockCall(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;Z)V

    .line 958
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->-$$Nest$fputopenSessionParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;)V

    .line 959
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->-$$Nest$fputupdateRangingParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V

    return-object p0

    :sswitch_data_2ac
    .sparse-switch
        -0x6a38b3b2 -> :sswitch_167
        -0x667bb6e4 -> :sswitch_15c
        -0x2d58312d -> :sswitch_151
        -0x26ac2e2b -> :sswitch_146
        -0x239f05e0 -> :sswitch_13b
        -0x16855eae -> :sswitch_130
        -0x12d7a30d -> :sswitch_125
        -0x68e7e16 -> :sswitch_11a
        0x5d4 -> :sswitch_10c
        0x5d5 -> :sswitch_fe
        0x5d6 -> :sswitch_f0
        0x5d7 -> :sswitch_e2
        0x5da -> :sswitch_d5
        0x5db -> :sswitch_c7
        0x5dc -> :sswitch_b9
        0x5dd -> :sswitch_ab
        0x5df -> :sswitch_9d
        0x5e6 -> :sswitch_8f
        0x5e9 -> :sswitch_81
        0x35067b7b -> :sswitch_73
        0x49900a12 -> :sswitch_65
        0x4b8e4ceb -> :sswitch_57
        0x59cc951d -> :sswitch_49
        0x59e24048 -> :sswitch_3b
        0x6e0f30d3 -> :sswitch_2d
        0x72e0a52c -> :sswitch_1f
    .end sparse-switch

    :pswitch_data_316
    .packed-switch 0x0
        :pswitch_262
        :pswitch_255
        :pswitch_249
        :pswitch_247
        :pswitch_227
        :pswitch_217
        :pswitch_20a
        :pswitch_1fd
        :pswitch_1e0
        :pswitch_247
        :pswitch_20a
        :pswitch_249
        :pswitch_1bf
        :pswitch_1b2
        :pswitch_217
        :pswitch_255
        :pswitch_1a5
        :pswitch_198
        :pswitch_227
        :pswitch_1a5
        :pswitch_18b
        :pswitch_17e
        :pswitch_1e0
        :pswitch_1bf
        :pswitch_198
        :pswitch_1b2
    .end packed-switch
.end method

.method private buildDlTdoaRangingRoundsUpdate(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;
    .registers 6

    .line 1345
    sget-object v0, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_DL_TDOA_RANGING_ROUNDS_UPDATE:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    int-to-long v1, p1

    .line 1346
    invoke-virtual {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    .line 1348
    :goto_6
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_64

    .line 1349
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string v1, "--ranging-round-indexes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "--number-of-ranging-rounds"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    .line 1363
    const-string p0, "Unsupported option: "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 1351
    :cond_2a
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1352
    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setNoOfRangingRounds(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    goto :goto_6

    .line 1355
    :cond_36
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda5;-><init>()V

    .line 1356
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p1

    .line 1357
    array-length v1, p1

    new-array v1, v1, [B

    const/4 v2, 0x0

    .line 1358
    :goto_55
    array-length v3, p1

    if-ge v2, v3, :cond_60

    .line 1359
    aget v3, p1, v2

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    .line 1361
    :cond_60
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setRangingRoundIndexes([B)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    goto :goto_6

    .line 1368
    :cond_64
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object p0

    return-object p0
.end method

.method private buildFiraOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;)Landroid/util/Pair;
    .registers 21

    move-object/from16 v0, p0

    .line 533
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    sget-object v2, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_FIRA_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    invoke-direct {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;)V

    .line 538
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_11
    if-eqz v2, :cond_90f

    .line 539
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/16 v11, 0xc

    const/16 v13, 0x40

    const/16 v14, 0x20

    const/16 v16, 0x0

    const/4 v7, 0x3

    sparse-switch v9, :sswitch_data_938

    :goto_26
    const/4 v9, -0x1

    goto/16 :goto_3d1

    :sswitch_29
    const-string v9, "--slot-duration-rstu"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_32

    goto :goto_26

    :cond_32
    const/16 v9, 0x44

    goto/16 :goto_3d1

    :sswitch_36
    const-string v9, "--slots-per-ranging-round"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3f

    goto :goto_26

    :cond_3f
    const/16 v9, 0x43

    goto/16 :goto_3d1

    :sswitch_43
    const-string v9, "--sts-iv"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4c

    goto :goto_26

    :cond_4c
    const/16 v9, 0x42

    goto/16 :goto_3d1

    :sswitch_50
    const-string v9, "--device-address"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_59

    goto :goto_26

    :cond_59
    const/16 v9, 0x41

    goto/16 :goto_3d1

    :sswitch_5d
    const-string v9, "--sfd-id"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_66

    goto :goto_26

    :cond_66
    move v9, v13

    goto/16 :goto_3d1

    :sswitch_69
    const-string v9, "--psdu-data-rate"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_72

    goto :goto_26

    :cond_72
    const/16 v9, 0x3f

    goto/16 :goto_3d1

    :sswitch_76
    const-string v9, "--max-ranging-round-retries"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7f

    goto :goto_26

    :cond_7f
    const/16 v9, 0x3e

    goto/16 :goto_3d1

    :sswitch_83
    const-string v9, "--result-report-config"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_8c

    goto :goto_26

    :cond_8c
    const/16 v9, 0x3d

    goto/16 :goto_3d1

    :sswitch_90
    const-string v9, "--max-number-of-measurements"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_99

    goto :goto_26

    :cond_99
    const/16 v9, 0x3c

    goto/16 :goto_3d1

    :sswitch_9d
    const-string v9, "--session-key"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a6

    goto :goto_26

    :cond_a6
    const/16 v9, 0x3b

    goto/16 :goto_3d1

    :sswitch_aa
    const-string v9, "--ranging-interval-ms"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b4

    goto/16 :goto_26

    :cond_b4
    const/16 v9, 0x3a

    goto/16 :goto_3d1

    :sswitch_b8
    const-string v9, "--range-data-notification"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_c2

    goto/16 :goto_26

    :cond_c2
    const/16 v9, 0x39

    goto/16 :goto_3d1

    :sswitch_c6
    const-string v9, "--tx-adaptive-power"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_d0

    goto/16 :goto_26

    :cond_d0
    const/16 v9, 0x38

    goto/16 :goto_3d1

    :sswitch_d4
    const-string v9, "--interleaving-ratio"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_de

    goto/16 :goto_26

    :cond_de
    const/16 v9, 0x37

    goto/16 :goto_3d1

    :sswitch_e2
    const-string v9, "--hopping-mode"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_ec

    goto/16 :goto_26

    :cond_ec
    const/16 v9, 0x36

    goto/16 :goto_3d1

    :sswitch_f0
    const-string v9, "--sub-session-key"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_fa

    goto/16 :goto_26

    :cond_fa
    const/16 v9, 0x35

    goto/16 :goto_3d1

    :sswitch_fe
    const-string v9, "--sts-config-type"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_108

    goto/16 :goto_26

    :cond_108
    const/16 v9, 0x34

    goto/16 :goto_3d1

    :sswitch_10c
    const-string v9, "-z"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_116

    goto/16 :goto_26

    :cond_116
    const/16 v9, 0x33

    goto/16 :goto_3d1

    :sswitch_11a
    const-string v9, "-y"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_124

    goto/16 :goto_26

    :cond_124
    const/16 v9, 0x32

    goto/16 :goto_3d1

    :sswitch_128
    const-string v9, "-x"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_132

    goto/16 :goto_26

    :cond_132
    const/16 v9, 0x31

    goto/16 :goto_3d1

    :sswitch_136
    const-string v9, "-w"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_140

    goto/16 :goto_26

    :cond_140
    const/16 v9, 0x30

    goto/16 :goto_3d1

    :sswitch_144
    const-string v9, "-v"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_14e

    goto/16 :goto_26

    :cond_14e
    const/16 v9, 0x2f

    goto/16 :goto_3d1

    :sswitch_152
    const-string v9, "-u"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_15c

    goto/16 :goto_26

    :cond_15c
    const/16 v9, 0x2e

    goto/16 :goto_3d1

    :sswitch_160
    const-string v9, "-t"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_16a

    goto/16 :goto_26

    :cond_16a
    const/16 v9, 0x2d

    goto/16 :goto_3d1

    :sswitch_16e
    const-string v9, "-s"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_178

    goto/16 :goto_26

    :cond_178
    const/16 v9, 0x2c

    goto/16 :goto_3d1

    :sswitch_17c
    const-string v9, "-r"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_186

    goto/16 :goto_26

    :cond_186
    const/16 v9, 0x2b

    goto/16 :goto_3d1

    :sswitch_18a
    const-string v9, "-q"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_194

    goto/16 :goto_26

    :cond_194
    const/16 v9, 0x2a

    goto/16 :goto_3d1

    :sswitch_198
    const-string v9, "-p"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1a2

    goto/16 :goto_26

    :cond_1a2
    const/16 v9, 0x29

    goto/16 :goto_3d1

    :sswitch_1a6
    const-string v9, "-o"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1b0

    goto/16 :goto_26

    :cond_1b0
    const/16 v9, 0x28

    goto/16 :goto_3d1

    :sswitch_1b4
    const-string v9, "-n"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1be

    goto/16 :goto_26

    :cond_1be
    const/16 v9, 0x27

    goto/16 :goto_3d1

    :sswitch_1c2
    const-string v9, "-m"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1cc

    goto/16 :goto_26

    :cond_1cc
    const/16 v9, 0x26

    goto/16 :goto_3d1

    :sswitch_1d0
    const-string v9, "-l"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1da

    goto/16 :goto_26

    :cond_1da
    const/16 v9, 0x25

    goto/16 :goto_3d1

    :sswitch_1de
    const-string v9, "-k"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1e8

    goto/16 :goto_26

    :cond_1e8
    const/16 v9, 0x24

    goto/16 :goto_3d1

    :sswitch_1ec
    const-string v9, "-j"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1f6

    goto/16 :goto_26

    :cond_1f6
    const/16 v9, 0x23

    goto/16 :goto_3d1

    :sswitch_1fa
    const-string v9, "-i"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_204

    goto/16 :goto_26

    :cond_204
    const/16 v9, 0x22

    goto/16 :goto_3d1

    :sswitch_208
    const-string v9, "-h"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_212

    goto/16 :goto_26

    :cond_212
    const/16 v9, 0x21

    goto/16 :goto_3d1

    :sswitch_216
    const-string v9, "-g"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_220

    goto/16 :goto_26

    :cond_220
    move v9, v14

    goto/16 :goto_3d1

    :sswitch_223
    const-string v9, "-f"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_22d

    goto/16 :goto_26

    :cond_22d
    const/16 v9, 0x1f

    goto/16 :goto_3d1

    :sswitch_231
    const-string v9, "-e"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_23b

    goto/16 :goto_26

    :cond_23b
    const/16 v9, 0x1e

    goto/16 :goto_3d1

    :sswitch_23f
    const-string v9, "-d"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_249

    goto/16 :goto_26

    :cond_249
    const/16 v9, 0x1d

    goto/16 :goto_3d1

    :sswitch_24d
    const-string v9, "-c"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_257

    goto/16 :goto_26

    :cond_257
    const/16 v9, 0x1c

    goto/16 :goto_3d1

    :sswitch_25b
    const-string v9, "-b"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_265

    goto/16 :goto_26

    :cond_265
    const/16 v9, 0x1b

    goto/16 :goto_3d1

    :sswitch_269
    const-string v9, "-a"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_273

    goto/16 :goto_26

    :cond_273
    const/16 v9, 0x1a

    goto/16 :goto_3d1

    :sswitch_277
    const-string v9, "-S"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_281

    goto/16 :goto_26

    :cond_281
    const/16 v9, 0x19

    goto/16 :goto_3d1

    :sswitch_285
    const-string v9, "-R"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_28f

    goto/16 :goto_26

    :cond_28f
    const/16 v9, 0x18

    goto/16 :goto_3d1

    :sswitch_293
    const-string v9, "-P"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_29d

    goto/16 :goto_26

    :cond_29d
    const/16 v9, 0x17

    goto/16 :goto_3d1

    :sswitch_2a1
    const-string v9, "-D"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2ab

    goto/16 :goto_26

    :cond_2ab
    const/16 v9, 0x16

    goto/16 :goto_3d1

    :sswitch_2af
    const-string v9, "-B"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2b9

    goto/16 :goto_26

    :cond_2b9
    const/16 v9, 0x15

    goto/16 :goto_3d1

    :sswitch_2bd
    const-string v9, "-A"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2c7

    goto/16 :goto_26

    :cond_2c7
    const/16 v9, 0x14

    goto/16 :goto_3d1

    :sswitch_2cb
    const-string v9, "--bprf-phr-data-rate"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2d5

    goto/16 :goto_26

    :cond_2d5
    const/16 v9, 0x13

    goto/16 :goto_3d1

    :sswitch_2d9
    const-string v9, "--channel-number"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2e3

    goto/16 :goto_26

    :cond_2e3
    const/16 v9, 0x12

    goto/16 :goto_3d1

    :sswitch_2e7
    const-string v9, "--session-id"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2f1

    goto/16 :goto_26

    :cond_2f1
    const/16 v9, 0x11

    goto/16 :goto_3d1

    :sswitch_2f5
    const-string v9, "--device-type"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2ff

    goto/16 :goto_26

    :cond_2ff
    const/16 v9, 0x10

    goto/16 :goto_3d1

    :sswitch_303
    const-string v9, "--device-role"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_30d

    goto/16 :goto_26

    :cond_30d
    const/16 v9, 0xf

    goto/16 :goto_3d1

    :sswitch_311
    const-string v9, "--round-usage"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_31b

    goto/16 :goto_26

    :cond_31b
    const/16 v9, 0xe

    goto/16 :goto_3d1

    :sswitch_31f
    const-string v9, "--vendor-id"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_329

    goto/16 :goto_26

    :cond_329
    const/16 v9, 0xd

    goto/16 :goto_3d1

    :sswitch_32d
    const-string v9, "--is-key-rotation-enabled"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_337

    goto/16 :goto_26

    :cond_337
    move v9, v11

    goto/16 :goto_3d1

    :sswitch_33a
    const-string v9, "--blocking"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_344

    goto/16 :goto_26

    :cond_344
    const/16 v9, 0xb

    goto/16 :goto_3d1

    :sswitch_348
    const-string v9, "--in-band-termination-attempt-count"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_352

    goto/16 :goto_26

    :cond_352
    const/16 v9, 0xa

    goto/16 :goto_3d1

    :sswitch_356
    const-string v9, "--dest-addresses"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_360

    goto/16 :goto_26

    :cond_360
    const/16 v9, 0x9

    goto/16 :goto_3d1

    :sswitch_364
    const-string v9, "--preamble-code-index"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_36e

    goto/16 :goto_26

    :cond_36e
    const/16 v9, 0x8

    goto/16 :goto_3d1

    :sswitch_372
    const-string v9, "--range-data-ntf-proximity"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_37c

    goto/16 :goto_26

    :cond_37c
    const/4 v9, 0x7

    goto :goto_3d1

    :sswitch_37e
    const-string v9, "--prf-mode"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_388

    goto/16 :goto_26

    :cond_388
    const/4 v9, 0x6

    goto :goto_3d1

    :sswitch_38a
    const-string v9, "--key-rotation-rate"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_394

    goto/16 :goto_26

    :cond_394
    const/4 v9, 0x5

    goto :goto_3d1

    :sswitch_396
    const-string v9, "--error-streak-timeout-ms"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3a0

    goto/16 :goto_26

    :cond_3a0
    const/4 v9, 0x4

    goto :goto_3d1

    :sswitch_3a2
    const-string v9, "--session-priority"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3ac

    goto/16 :goto_26

    :cond_3ac
    move v9, v7

    goto :goto_3d1

    :sswitch_3ae
    const-string v9, "--has-result-report-phase"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3b8

    goto/16 :goto_26

    :cond_3b8
    const/4 v9, 0x2

    goto :goto_3d1

    :sswitch_3ba
    const-string v9, "--aoa-result-request"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3c4

    goto/16 :goto_26

    :cond_3c4
    const/4 v9, 0x1

    goto :goto_3d1

    :sswitch_3c6
    const-string v9, "--multi-node-mode"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3d0

    goto/16 :goto_26

    :cond_3d0
    move v9, v3

    .line 840
    :goto_3d1
    const-string v10, "6m81"

    const/16 v17, 0x2

    const-string v12, "disabled"

    const-string v15, "enabled"

    const/16 v18, 0x1

    const-string v8, ","

    packed-switch v9, :pswitch_data_a4e

    const-string v0, "Unsupported option: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 829
    :pswitch_3ea
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 830
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxRangingRoundRetries(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 833
    :pswitch_3f7
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 834
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMaxNumberOfMeasurements(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 655
    :pswitch_404
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 656
    array-length v5, v2

    if-ne v5, v7, :cond_42d

    .line 663
    aget-object v5, v2, v3

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 664
    aget-object v7, v2, v18

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 665
    aget-object v2, v2, v17

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v8, 0xf0

    .line 667
    invoke-virtual {v1, v8}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 669
    invoke-virtual {v1, v5, v7, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMeasurementFocusRatio(III)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move/from16 v5, v18

    goto/16 :goto_909

    .line 657
    :cond_42d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 659
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 657
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected interleaving ratio: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 659
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " expected to be <numRange, numAoaAzimuth, numAoaElevation>"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 733
    :pswitch_44a
    invoke-direct {v0, v15, v12}, Lcom/android/server/uwb/UwbShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 734
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHoppingMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 619
    :pswitch_453
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotsPerRangingRound(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 741
    :pswitch_460
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 742
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v8, "provisioned"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_482

    const-string v7, "static"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_47d

    .line 745
    const-string v0, "unknown sts config type"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 743
    :cond_47d
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 744
    :cond_482
    invoke-virtual {v1, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStsConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 749
    :pswitch_487
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 750
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-eq v7, v14, :cond_49e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v13, :cond_498

    goto :goto_49e

    .line 753
    :cond_498
    const-string v0, "sessionKey expecting 16 or 32 bytes"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 751
    :cond_49e
    :goto_49e
    invoke-static {}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    move-result-object v7

    invoke-virtual {v7, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decode(Ljava/lang/CharSequence;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 617
    :pswitch_4ab
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingIntervalMs(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 757
    :pswitch_4b8
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 758
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-eq v7, v14, :cond_4cf

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v13, :cond_4c9

    goto :goto_4cf

    .line 761
    :cond_4c9
    const-string v0, "subSessionKey expecting 16 or 32 bytes"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 759
    :cond_4cf
    :goto_4cf
    invoke-static {}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    move-result-object v7

    invoke-virtual {v7, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decode(Ljava/lang/CharSequence;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSubsessionKey([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 724
    :pswitch_4dc
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 725
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSlotDurationRstu(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 707
    :pswitch_4e9
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 708
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v11, :cond_504

    .line 710
    invoke-static {}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    move-result-object v7

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decode(Ljava/lang/CharSequence;)[B

    move-result-object v2

    .line 709
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setStaticStsIV([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 712
    :cond_504
    const-string v0, "staticSTSIV expecting 6 bytes"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 693
    :pswitch_50a
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 694
    array-length v8, v2

    move v9, v3

    :goto_514
    if-ge v9, v8, :cond_909

    aget-object v10, v2, v9

    .line 695
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_adc

    :goto_522
    const/4 v11, -0x1

    goto :goto_551

    :sswitch_524
    const-string v11, "tof"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_52d

    goto :goto_522

    :cond_52d
    move v11, v7

    goto :goto_551

    :sswitch_52f
    const-string v11, "elevation"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_538

    goto :goto_522

    :cond_538
    move/from16 v11, v17

    goto :goto_551

    :sswitch_53b
    const-string v11, "azimuth"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_544

    goto :goto_522

    :cond_544
    move/from16 v11, v18

    goto :goto_551

    :sswitch_547
    const-string v11, "aoa-fom"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_550

    goto :goto_522

    :cond_550
    move v11, v3

    :goto_551
    packed-switch v11, :pswitch_data_aee

    .line 701
    const-string v0, "Unknown result report config: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    :pswitch_55e
    move/from16 v10, v18

    .line 696
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasTimeOfFlightReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_575

    :pswitch_564
    move/from16 v10, v18

    .line 698
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalElevationReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_575

    :pswitch_56a
    move/from16 v10, v18

    .line 697
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalAzimuthReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_575

    :pswitch_570
    move/from16 v10, v18

    .line 699
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasAngleOfArrivalFigureOfMeritReport(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    :goto_575
    add-int/lit8 v9, v9, 0x1

    const/16 v18, 0x1

    goto :goto_514

    .line 566
    :pswitch_57a
    invoke-static/range {v17 .. v17}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 567
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v7

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 568
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    .line 565
    invoke-static {v2}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v2

    .line 564
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceAddress(Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 813
    :pswitch_597
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_5a9

    const/4 v7, 0x4

    if-gt v2, v7, :cond_5a9

    .line 817
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSfdId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 815
    :cond_5a9
    const-string v0, "SFD_ID should be in range 0-4"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 641
    :pswitch_5af
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 642
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5d1

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5cc

    .line 650
    const-string v0, "Unknown range data ntf setting: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 644
    :cond_5cc
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :cond_5d1
    const/4 v10, 0x1

    .line 647
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 788
    :pswitch_5d7
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 789
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_afa

    :goto_5e5
    const/4 v12, -0x1

    goto :goto_611

    :sswitch_5e7
    const-string v8, "7m80"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5f0

    goto :goto_5e5

    :cond_5f0
    move v12, v7

    goto :goto_611

    :sswitch_5f2
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5f9

    goto :goto_5e5

    :cond_5f9
    move/from16 v12, v17

    goto :goto_611

    :sswitch_5fc
    const-string v8, "31m2"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_605

    goto :goto_5e5

    :cond_605
    const/4 v12, 0x1

    goto :goto_611

    :sswitch_607
    const-string v8, "27m2"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_610

    goto :goto_5e5

    :cond_610
    move v12, v3

    :goto_611
    packed-switch v12, :pswitch_data_b0c

    .line 795
    const-string v0, "Wrong arguments for psduDataRate"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    :pswitch_61a
    const/4 v10, 0x1

    .line 791
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 790
    :pswitch_620
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 793
    :pswitch_625
    invoke-virtual {v1, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :pswitch_62a
    move/from16 v2, v17

    .line 792
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPsduDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 811
    :pswitch_631
    invoke-direct {v0, v15, v12}, Lcom/android/server/uwb/UwbShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 810
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsTxAdaptivePayloadPowerEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 800
    :pswitch_63a
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 801
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_65a

    const-string v7, "850k"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_655

    .line 805
    const-string v0, "Wrong arguments for bprfPhrDataRate"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 802
    :cond_655
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setBprfPhrDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :cond_65a
    const/4 v10, 0x1

    .line 803
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setBprfPhrDataRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 544
    :pswitch_660
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 542
    :pswitch_66d
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 546
    :pswitch_67a
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 547
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v7, "controlee"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6a1

    const-string v7, "controller"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_69b

    .line 551
    const-string v0, "Unknown device type: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    :cond_69b
    const/4 v10, 0x1

    .line 548
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 549
    :cond_6a1
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceType(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 555
    :pswitch_6a6
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 556
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v7, "responder"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6cd

    const-string v7, "initiator"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6c7

    .line 560
    const-string v0, "Unknown device role: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    :cond_6c7
    const/4 v10, 0x1

    .line 557
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 558
    :cond_6cd
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDeviceRole(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 598
    :pswitch_6d2
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 599
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_b18

    :goto_6e0
    const/4 v12, -0x1

    goto :goto_70d

    :sswitch_6e2
    const-string v8, "ss-twr-non-deferred"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6eb

    goto :goto_6e0

    :cond_6eb
    move v12, v7

    goto :goto_70d

    :sswitch_6ed
    const-string v8, "ds-twr-non-deferred"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6f6

    goto :goto_6e0

    :cond_6f6
    const/4 v12, 0x2

    goto :goto_70d

    :sswitch_6f8
    const-string v8, "ss-twr"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_701

    goto :goto_6e0

    :cond_701
    const/4 v12, 0x1

    goto :goto_70d

    :sswitch_703
    const-string v8, "ds-twr"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_70c

    goto :goto_6e0

    :cond_70c
    move v12, v3

    :goto_70d
    packed-switch v12, :pswitch_data_b2a

    .line 613
    const-string v0, "Unknown round usage: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 610
    :pswitch_71a
    invoke-virtual {v1, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :pswitch_71f
    const/4 v7, 0x4

    .line 607
    invoke-virtual {v1, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :pswitch_725
    const/4 v10, 0x1

    .line 604
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :pswitch_72b
    const/4 v2, 0x2

    .line 601
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingRoundUsage(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :pswitch_731
    const/4 v7, 0x4

    .line 716
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 717
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v8, v7, :cond_74d

    .line 718
    invoke-static {}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->base16()Lcom/android/x/uwb/com/google/common/io/BaseEncoding;

    move-result-object v7

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/android/x/uwb/com/google/common/io/BaseEncoding;->decode(Ljava/lang/CharSequence;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setVendorId([B)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 720
    :cond_74d
    const-string v0, "vendorId expecting 2 bytes"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 821
    :pswitch_753
    invoke-direct {v0, v15, v12}, Lcom/android/server/uwb/UwbShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 822
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsKeyRotationEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    :pswitch_75c
    const/4 v6, 0x1

    goto/16 :goto_909

    .line 837
    :pswitch_75f
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 838
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setInBandTerminationAttemptCount(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 570
    :pswitch_76c
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 571
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 572
    array-length v8, v2

    move v9, v3

    :goto_77b
    if-ge v9, v8, :cond_79b

    aget-object v10, v2, v9

    const/16 v17, 0x2

    .line 575
    invoke-static/range {v17 .. v17}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 576
    invoke-static {v10}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v10

    invoke-virtual {v11, v10}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 577
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v10

    .line 574
    invoke-static {v10}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v10

    .line 573
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_77b

    .line 579
    :cond_79b
    invoke-virtual {v1, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setDestAddressList(Ljava/util/List;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 581
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v2

    const/4 v10, 0x1

    if-le v2, v10, :cond_7a7

    const/4 v8, 0x1

    goto :goto_7a8

    :cond_7a7
    move v8, v3

    .line 580
    :goto_7a8
    invoke-virtual {v1, v8}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 737
    :pswitch_7ad
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 738
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 621
    :pswitch_7ba
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 622
    array-length v7, v2

    const/4 v8, 0x2

    if-ne v7, v8, :cond_7df

    .line 628
    aget-object v7, v2, v3

    .line 629
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/16 v18, 0x1

    .line 630
    aget-object v2, v2, v18

    .line 631
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 633
    invoke-virtual {v1, v8}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 635
    invoke-virtual {v1, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 636
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangeDataNtfProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 623
    :cond_7df
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 625
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 623
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected range data ntf proximity range:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 625
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " expected to be <proximity-near-cm, proximity-far-cm>"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 779
    :pswitch_7fc
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 780
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v7, "bprf"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_81f

    const-string v7, "hprf"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_819

    .line 784
    const-string v0, "Wrong arguments for prmMode"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    :cond_819
    const/4 v10, 0x1

    .line 782
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 781
    :cond_81f
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 825
    :pswitch_824
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 826
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setKeyRotationRate(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 766
    :pswitch_831
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v7, v2

    .line 767
    invoke-virtual {v1, v7, v8}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setRangingErrorStreakTimeoutMs(J)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 770
    :pswitch_83f
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v10, 0x1

    if-lt v2, v10, :cond_857

    const/16 v7, 0x64

    if-gt v2, v7, :cond_857

    const/16 v7, 0x32

    if-eq v2, v7, :cond_857

    .line 776
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 772
    :cond_857
    const-string v0, "sessionPriority expecting value between 1-49 or 51-100. 50 is reserved for default and has no effect."

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 729
    :pswitch_85d
    invoke-direct {v0, v15, v12}, Lcom/android/server/uwb/UwbShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 730
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setHasRangingResultReportMessage(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto/16 :goto_909

    .line 674
    :pswitch_866
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 675
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_b36

    :goto_874
    const/4 v12, -0x1

    goto :goto_89f

    :sswitch_876
    const-string v4, "elevation-only"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_87f

    goto :goto_874

    :cond_87f
    move v12, v7

    goto :goto_89f

    :sswitch_881
    const-string v4, "azimuth-only"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_88a

    goto :goto_874

    :cond_88a
    const/4 v12, 0x2

    goto :goto_89f

    :sswitch_88c
    const-string v4, "none"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_895

    goto :goto_874

    :cond_895
    const/4 v12, 0x1

    goto :goto_89f

    :sswitch_897
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_89e

    goto :goto_874

    :cond_89e
    move v12, v3

    :goto_89f
    packed-switch v12, :pswitch_data_b48

    .line 688
    const-string v0, "Unknown aoa type: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 685
    :pswitch_8ac
    invoke-virtual {v1, v7}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_8bd

    :pswitch_8b0
    const/4 v2, 0x2

    .line 682
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_8bd

    .line 677
    :pswitch_8b5
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_8bd

    :pswitch_8b9
    const/4 v10, 0x1

    .line 679
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setAoaResultRequest(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    :goto_8bd
    const/4 v4, 0x1

    goto :goto_909

    .line 586
    :pswitch_8bf
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 587
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_b54

    :goto_8cd
    const/4 v12, -0x1

    goto :goto_8ef

    :sswitch_8cf
    const-string v7, "one-to-many"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8d8

    goto :goto_8cd

    :cond_8d8
    const/4 v12, 0x2

    goto :goto_8ef

    :sswitch_8da
    const-string v7, "unicast"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8e3

    goto :goto_8cd

    :cond_8e3
    const/4 v12, 0x1

    goto :goto_8ef

    :sswitch_8e5
    const-string v7, "many-to-many"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8ee

    goto :goto_8cd

    :cond_8ee
    move v12, v3

    :goto_8ef
    packed-switch v12, :pswitch_data_b62

    .line 593
    const-string v0, "Unknown multi-node-mode: "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    :pswitch_8fc
    const/4 v10, 0x1

    .line 589
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_909

    .line 588
    :pswitch_901
    invoke-virtual {v1, v3}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    goto :goto_909

    :pswitch_905
    const/4 v2, 0x2

    .line 591
    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setMultiNodeMode(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 538
    :cond_909
    :goto_909
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_11

    :cond_90f
    const/16 v16, 0x0

    if-eqz v4, :cond_91c

    if-nez v5, :cond_916

    goto :goto_91c

    .line 844
    :cond_916
    const-string v0, "Both interleaving (-z) and aoa result req (-e) cannot be specified"

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v16

    .line 848
    :cond_91c
    :goto_91c
    invoke-virtual/range {p1 .. p1}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->getFiraSpecificationParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraSpecificationParams;->hasRssiReportingSupport()Z

    move-result v0

    if-eqz v0, :cond_92a

    const/4 v10, 0x1

    .line 849
    invoke-virtual {v1, v10}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->setIsRssiReportingEnabled(Z)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    .line 852
    :cond_92a
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_938
    .sparse-switch
        -0x773a96a6 -> :sswitch_3c6
        -0x772b4267 -> :sswitch_3ba
        -0x71e07a01 -> :sswitch_3ae
        -0x67c53765 -> :sswitch_3a2
        -0x667bb6e4 -> :sswitch_396
        -0x5cbfb6bf -> :sswitch_38a
        -0x4d49eb34 -> :sswitch_37e
        -0x42d45a61 -> :sswitch_372
        -0x2d58312d -> :sswitch_364
        -0x27fe5829 -> :sswitch_356
        -0x274eaa8a -> :sswitch_348
        -0x26ac2e2b -> :sswitch_33a
        -0x24d44f3d -> :sswitch_32d
        -0x239f05e0 -> :sswitch_31f
        -0x1ba668fe -> :sswitch_311
        -0x1775c013 -> :sswitch_303
        -0x1774b14f -> :sswitch_2f5
        -0x16855eae -> :sswitch_2e7
        -0x12d7a30d -> :sswitch_2d9
        -0x33ea15b -> :sswitch_2cb
        0x5b4 -> :sswitch_2bd
        0x5b5 -> :sswitch_2af
        0x5b7 -> :sswitch_2a1
        0x5c3 -> :sswitch_293
        0x5c5 -> :sswitch_285
        0x5c6 -> :sswitch_277
        0x5d4 -> :sswitch_269
        0x5d5 -> :sswitch_25b
        0x5d6 -> :sswitch_24d
        0x5d7 -> :sswitch_23f
        0x5d8 -> :sswitch_231
        0x5d9 -> :sswitch_223
        0x5da -> :sswitch_216
        0x5db -> :sswitch_208
        0x5dc -> :sswitch_1fa
        0x5dd -> :sswitch_1ec
        0x5de -> :sswitch_1de
        0x5df -> :sswitch_1d0
        0x5e0 -> :sswitch_1c2
        0x5e1 -> :sswitch_1b4
        0x5e2 -> :sswitch_1a6
        0x5e3 -> :sswitch_198
        0x5e4 -> :sswitch_18a
        0x5e5 -> :sswitch_17c
        0x5e6 -> :sswitch_16e
        0x5e7 -> :sswitch_160
        0x5e8 -> :sswitch_152
        0x5e9 -> :sswitch_144
        0x5ea -> :sswitch_136
        0x5eb -> :sswitch_128
        0x5ec -> :sswitch_11a
        0x5ed -> :sswitch_10c
        0x7f1022a -> :sswitch_fe
        0x1367d0fb -> :sswitch_f0
        0x1724b495 -> :sswitch_e2
        0x213824f6 -> :sswitch_d4
        0x2d3977b7 -> :sswitch_c6
        0x30d1abfe -> :sswitch_b8
        0x35067b7b -> :sswitch_aa
        0x45d99108 -> :sswitch_9d
        0x49900a12 -> :sswitch_90
        0x4a5b4deb -> :sswitch_83
        0x4b8e4ceb -> :sswitch_76
        0x4e82b60a -> :sswitch_69
        0x59162597 -> :sswitch_5d
        0x59cc951d -> :sswitch_50
        0x59e24048 -> :sswitch_43
        0x6e0f30d3 -> :sswitch_36
        0x72e0a52c -> :sswitch_29
    .end sparse-switch

    :pswitch_data_a4e
    .packed-switch 0x0
        :pswitch_8bf
        :pswitch_866
        :pswitch_85d
        :pswitch_83f
        :pswitch_831
        :pswitch_824
        :pswitch_7fc
        :pswitch_7ba
        :pswitch_7ad
        :pswitch_76c
        :pswitch_75f
        :pswitch_75c
        :pswitch_753
        :pswitch_731
        :pswitch_6d2
        :pswitch_6a6
        :pswitch_67a
        :pswitch_66d
        :pswitch_660
        :pswitch_63a
        :pswitch_631
        :pswitch_63a
        :pswitch_5d7
        :pswitch_7fc
        :pswitch_5af
        :pswitch_597
        :pswitch_57a
        :pswitch_75c
        :pswitch_660
        :pswitch_76c
        :pswitch_866
        :pswitch_50a
        :pswitch_4e9
        :pswitch_4dc
        :pswitch_66d
        :pswitch_831
        :pswitch_4b8
        :pswitch_4ab
        :pswitch_8bf
        :pswitch_487
        :pswitch_460
        :pswitch_7ad
        :pswitch_83f
        :pswitch_6a6
        :pswitch_453
        :pswitch_67a
        :pswitch_6d2
        :pswitch_731
        :pswitch_85d
        :pswitch_7ba
        :pswitch_44a
        :pswitch_404
        :pswitch_460
        :pswitch_4b8
        :pswitch_44a
        :pswitch_404
        :pswitch_631
        :pswitch_5af
        :pswitch_4ab
        :pswitch_487
        :pswitch_3f7
        :pswitch_50a
        :pswitch_3ea
        :pswitch_5d7
        :pswitch_597
        :pswitch_57a
        :pswitch_4e9
        :pswitch_453
        :pswitch_4dc
    .end packed-switch

    :sswitch_data_adc
    .sparse-switch
        -0x31ecb616 -> :sswitch_547
        -0x1e995a94 -> :sswitch_53b
        -0x42d1a3 -> :sswitch_52f
        0x1c14b -> :sswitch_524
    .end sparse-switch

    :pswitch_data_aee
    .packed-switch 0x0
        :pswitch_570
        :pswitch_56a
        :pswitch_564
        :pswitch_55e
    .end packed-switch

    :sswitch_data_afa
    .sparse-switch
        0x17966a -> :sswitch_607
        0x17f443 -> :sswitch_5fc
        0x1a2c30 -> :sswitch_5f2
        0x1aa08e -> :sswitch_5e7
    .end sparse-switch

    :pswitch_data_b0c
    .packed-switch 0x0
        :pswitch_62a
        :pswitch_625
        :pswitch_620
        :pswitch_61a
    .end packed-switch

    :sswitch_data_b18
    .sparse-switch
        -0x4ef09bef -> :sswitch_703
        -0x3557ea9e -> :sswitch_6f8
        0x5a885b1b -> :sswitch_6ed
        0x6784156a -> :sswitch_6e2
    .end sparse-switch

    :pswitch_data_b2a
    .packed-switch 0x0
        :pswitch_72b
        :pswitch_725
        :pswitch_71f
        :pswitch_71a
    .end packed-switch

    :sswitch_data_b36
    .sparse-switch
        -0x5ff074bf -> :sswitch_897
        0x33af38 -> :sswitch_88c
        0x58f21f6d -> :sswitch_881
        0x6eb0851c -> :sswitch_876
    .end sparse-switch

    :pswitch_data_b48
    .packed-switch 0x0
        :pswitch_8b9
        :pswitch_8b5
        :pswitch_8b0
        :pswitch_8ac
    .end packed-switch

    :sswitch_data_b54
    .sparse-switch
        -0x47cef6fd -> :sswitch_8e5
        -0x111bb7d1 -> :sswitch_8da
        0xb6ba0a -> :sswitch_8cf
    .end sparse-switch

    :pswitch_data_b62
    .packed-switch 0x0
        :pswitch_905
        :pswitch_901
        :pswitch_8fc
    .end packed-switch
.end method

.method private buildFiraReconfigureParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;
    .registers 10

    .line 1264
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;-><init>()V

    .line 1266
    :goto_5
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1a5

    .line 1267
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, -0x1

    sparse-switch v2, :sswitch_data_1aa

    goto/16 :goto_c6

    :sswitch_1b
    const-string v2, "--range-data-ntf-config"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    goto/16 :goto_c6

    :cond_25
    const/16 v6, 0xd

    goto/16 :goto_c6

    :sswitch_29
    const-string v2, "--action"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    goto/16 :goto_c6

    :cond_33
    const/16 v6, 0xc

    goto/16 :goto_c6

    :sswitch_37
    const-string v2, "--block-stride-length"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_41

    goto/16 :goto_c6

    :cond_41
    const/16 v6, 0xb

    goto/16 :goto_c6

    :sswitch_45
    const-string v2, "--sub-session-ids"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4f

    goto/16 :goto_c6

    :cond_4f
    const/16 v6, 0xa

    goto/16 :goto_c6

    :sswitch_53
    const-string v2, "-s"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5d

    goto/16 :goto_c6

    :cond_5d
    const/16 v6, 0x9

    goto/16 :goto_c6

    :sswitch_61
    const-string v2, "-n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6b

    goto/16 :goto_c6

    :cond_6b
    const/16 v6, 0x8

    goto/16 :goto_c6

    :sswitch_6f
    const-string v2, "-f"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_78

    goto :goto_c6

    :cond_78
    const/4 v6, 0x7

    goto :goto_c6

    :sswitch_7a
    const-string v2, "-d"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_83

    goto :goto_c6

    :cond_83
    const/4 v6, 0x6

    goto :goto_c6

    :sswitch_85
    const-string v2, "-c"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8e

    goto :goto_c6

    :cond_8e
    const/4 v6, 0x5

    goto :goto_c6

    :sswitch_90
    const-string v2, "-b"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_99

    goto :goto_c6

    :cond_99
    const/4 v6, 0x4

    goto :goto_c6

    :sswitch_9b
    const-string v2, "-a"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a4

    goto :goto_c6

    :cond_a4
    const/4 v6, 0x3

    goto :goto_c6

    :sswitch_a6
    const-string v2, "--range-data-proximity-far"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_af

    goto :goto_c6

    :cond_af
    move v6, v3

    goto :goto_c6

    :sswitch_b1
    const-string v2, "--range-data-proximity-near"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ba

    goto :goto_c6

    :cond_ba
    move v6, v4

    goto :goto_c6

    :sswitch_bc
    const-string v2, "--dest-addresses"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c5

    goto :goto_c6

    :cond_c5
    move v6, v5

    :goto_c6
    const/4 v2, 0x0

    .line 1313
    const-string v7, ","

    packed-switch v6, :pswitch_data_1e4

    const-string p0, "Unsupported option: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v2

    .line 1290
    :pswitch_d6
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1291
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1292
    array-length v3, v1

    :goto_e4
    if-ge v5, v3, :cond_f6

    aget-object v4, v1, v5

    .line 1293
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_e4

    .line 1295
    :cond_f6
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setSubSessionIdList([I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1302
    :pswitch_10c
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1303
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataNtfConfig(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1298
    :pswitch_119
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1299
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setBlockStrideLength(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1269
    :pswitch_126
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    .line 1270
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    const-string v3, "delete"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14c

    const-string v3, "add"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_147

    .line 1274
    const-string p0, "Unexpected action "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-object v2

    .line 1271
    :cond_147
    invoke-virtual {v0, v5}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1272
    :cond_14c
    invoke-virtual {v0, v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAction(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1310
    :pswitch_151
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1311
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityFar(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1306
    :pswitch_15e
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1307
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setRangeDataProximityNear(I)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1278
    :pswitch_16b
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1279
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1280
    array-length v4, v1

    move v6, v5

    :goto_17a
    if-ge v6, v4, :cond_198

    aget-object v7, v1, v6

    .line 1283
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 1284
    invoke-static {v7}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result v7

    invoke-virtual {v8, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 1285
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v7

    .line 1282
    invoke-static {v7}, Landroid/uwb/UwbAddress;->fromBytes([B)Landroid/uwb/UwbAddress;

    move-result-object v7

    .line 1281
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_17a

    .line 1287
    :cond_198
    new-array v1, v5, [Landroid/uwb/UwbAddress;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/uwb/UwbAddress;

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->setAddressList([Landroid/uwb/UwbAddress;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;

    goto/16 :goto_5

    .line 1317
    :cond_1a5
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object p0

    return-object p0

    :sswitch_data_1aa
    .sparse-switch
        -0x27fe5829 -> :sswitch_bc
        -0xb30c4f7 -> :sswitch_b1
        -0x5c87ea -> :sswitch_a6
        0x5d4 -> :sswitch_9b
        0x5d5 -> :sswitch_90
        0x5d6 -> :sswitch_85
        0x5d7 -> :sswitch_7a
        0x5d9 -> :sswitch_6f
        0x5e1 -> :sswitch_61
        0x5e6 -> :sswitch_53
        0x1367c954 -> :sswitch_45
        0x2147217a -> :sswitch_37
        0x3a3ccbd6 -> :sswitch_29
        0x5edb8222 -> :sswitch_1b
    .end sparse-switch

    :pswitch_data_1e4
    .packed-switch 0x0
        :pswitch_16b
        :pswitch_15e
        :pswitch_151
        :pswitch_126
        :pswitch_119
        :pswitch_10c
        :pswitch_16b
        :pswitch_151
        :pswitch_15e
        :pswitch_d6
        :pswitch_d6
        :pswitch_119
        :pswitch_126
        :pswitch_10c
    .end packed-switch
.end method

.method private buildRadarOpenSessionParams()Landroid/util/Pair;
    .registers 8

    .line 1420
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_RADAR_OPEN_SESSION_PARAMS:Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    invoke-direct {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;-><init>(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;)V

    .line 1424
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_d
    if-eqz v1, :cond_26a

    .line 1425
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, -0x1

    sparse-switch v4, :sswitch_data_278

    goto/16 :goto_1a8

    :sswitch_1d
    const-string v4, "--bits-per-sample"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_27

    goto/16 :goto_1a8

    :cond_27
    const/16 v6, 0x1d

    goto/16 :goto_1a8

    :sswitch_2b
    const-string v4, "--burst-period"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    goto/16 :goto_1a8

    :cond_35
    const/16 v6, 0x1c

    goto/16 :goto_1a8

    :sswitch_39
    const-string v4, "--number-of-bursts"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_43

    goto/16 :goto_1a8

    :cond_43
    const/16 v6, 0x1b

    goto/16 :goto_1a8

    :sswitch_47
    const-string v4, "-x"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_51

    goto/16 :goto_1a8

    :cond_51
    const/16 v6, 0x1a

    goto/16 :goto_1a8

    :sswitch_55
    const-string v4, "-u"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5f

    goto/16 :goto_1a8

    :cond_5f
    const/16 v6, 0x19

    goto/16 :goto_1a8

    :sswitch_63
    const-string v4, "-t"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6d

    goto/16 :goto_1a8

    :cond_6d
    const/16 v6, 0x18

    goto/16 :goto_1a8

    :sswitch_71
    const-string v4, "-s"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7b

    goto/16 :goto_1a8

    :cond_7b
    const/16 v6, 0x17

    goto/16 :goto_1a8

    :sswitch_7f
    const-string v4, "-r"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_89

    goto/16 :goto_1a8

    :cond_89
    const/16 v6, 0x16

    goto/16 :goto_1a8

    :sswitch_8d
    const-string v4, "-p"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_97

    goto/16 :goto_1a8

    :cond_97
    const/16 v6, 0x15

    goto/16 :goto_1a8

    :sswitch_9b
    const-string v4, "-o"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a5

    goto/16 :goto_1a8

    :cond_a5
    const/16 v6, 0x14

    goto/16 :goto_1a8

    :sswitch_a9
    const-string v4, "-n"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b3

    goto/16 :goto_1a8

    :cond_b3
    const/16 v6, 0x13

    goto/16 :goto_1a8

    :sswitch_b7
    const-string v4, "-m"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c1

    goto/16 :goto_1a8

    :cond_c1
    const/16 v6, 0x12

    goto/16 :goto_1a8

    :sswitch_c5
    const-string v4, "-i"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_cf

    goto/16 :goto_1a8

    :cond_cf
    const/16 v6, 0x11

    goto/16 :goto_1a8

    :sswitch_d3
    const-string v4, "-f"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_dd

    goto/16 :goto_1a8

    :cond_dd
    const/16 v6, 0x10

    goto/16 :goto_1a8

    :sswitch_e1
    const-string v4, "-e"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_eb

    goto/16 :goto_1a8

    :cond_eb
    const/16 v6, 0xf

    goto/16 :goto_1a8

    :sswitch_ef
    const-string v4, "-d"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f9

    goto/16 :goto_1a8

    :cond_f9
    const/16 v6, 0xe

    goto/16 :goto_1a8

    :sswitch_fd
    const-string v4, "-c"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_107

    goto/16 :goto_1a8

    :cond_107
    const/16 v6, 0xd

    goto/16 :goto_1a8

    :sswitch_10b
    const-string v4, "-b"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_115

    goto/16 :goto_1a8

    :cond_115
    const/16 v6, 0xc

    goto/16 :goto_1a8

    :sswitch_119
    const-string v4, "--sweeps-per-burst"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_123

    goto/16 :goto_1a8

    :cond_123
    const/16 v6, 0xb

    goto/16 :goto_1a8

    :sswitch_127
    const-string v4, "--channel-number"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_131

    goto/16 :goto_1a8

    :cond_131
    const/16 v6, 0xa

    goto/16 :goto_1a8

    :sswitch_135
    const-string v4, "--session-id"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_13f

    goto/16 :goto_1a8

    :cond_13f
    const/16 v6, 0x9

    goto/16 :goto_1a8

    :sswitch_143
    const-string v4, "--preamble-code-index"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14d

    goto/16 :goto_1a8

    :cond_14d
    const/16 v6, 0x8

    goto/16 :goto_1a8

    :sswitch_151
    const-string v4, "--preamble-duration"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15a

    goto :goto_1a8

    :cond_15a
    const/4 v6, 0x7

    goto :goto_1a8

    :sswitch_15c
    const-string v4, "--rframe-config"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_165

    goto :goto_1a8

    :cond_165
    const/4 v6, 0x6

    goto :goto_1a8

    :sswitch_167
    const-string v4, "--samples-per-sweep"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_170

    goto :goto_1a8

    :cond_170
    const/4 v6, 0x5

    goto :goto_1a8

    :sswitch_172
    const-string v4, "--prf-mode"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17b

    goto :goto_1a8

    :cond_17b
    const/4 v6, 0x4

    goto :goto_1a8

    :sswitch_17d
    const-string v4, "--sweep-period"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_186

    goto :goto_1a8

    :cond_186
    const/4 v6, 0x3

    goto :goto_1a8

    :sswitch_188
    const-string v4, "--sweep-offset"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_191

    goto :goto_1a8

    :cond_191
    const/4 v6, 0x2

    goto :goto_1a8

    :sswitch_193
    const-string v4, "--block"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19c

    goto :goto_1a8

    :cond_19c
    move v6, v5

    goto :goto_1a8

    :sswitch_19e
    const-string v4, "--session-priority"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a7

    goto :goto_1a8

    :cond_1a7
    move v6, v2

    :goto_1a8
    packed-switch v6, :pswitch_data_2f2

    .line 1455
    const-string p0, "Unsupported option: "

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 1450
    :pswitch_1b6
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto/16 :goto_264

    .line 1454
    :pswitch_1c3
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setNumberOfBursts(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto/16 :goto_264

    .line 1432
    :pswitch_1d0
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setBurstPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto/16 :goto_264

    .line 1436
    :pswitch_1dd
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepsPerBurst(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto/16 :goto_264

    .line 1430
    :pswitch_1ea
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setChannelNumber(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto/16 :goto_264

    .line 1428
    :pswitch_1f7
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    .line 1446
    :pswitch_203
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPreambleCodeIndex(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    .line 1444
    :pswitch_20f
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPreambleDuration(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    .line 1442
    :pswitch_21b
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setRframeConfig(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    .line 1438
    :pswitch_227
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    .line 1452
    :pswitch_233
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setPrfMode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    .line 1434
    :pswitch_23f
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepPeriod(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    .line 1440
    :pswitch_24b
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    goto :goto_264

    :pswitch_257
    move v3, v5

    goto :goto_264

    .line 1448
    :pswitch_259
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->setSessionPriority(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;

    .line 1424
    :goto_264
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_d

    .line 1458
    :cond_26a
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_278
    .sparse-switch
        -0x67c53765 -> :sswitch_19e
        -0x6125bd13 -> :sswitch_193
        -0x51b22bcc -> :sswitch_188
        -0x50061a9e -> :sswitch_17d
        -0x4d49eb34 -> :sswitch_172
        -0x4bb9bc28 -> :sswitch_167
        -0x42f3bc8c -> :sswitch_15c
        -0x3afbe44b -> :sswitch_151
        -0x2d58312d -> :sswitch_143
        -0x16855eae -> :sswitch_135
        -0x12d7a30d -> :sswitch_127
        -0x8b6e136 -> :sswitch_119
        0x5d5 -> :sswitch_10b
        0x5d6 -> :sswitch_fd
        0x5d7 -> :sswitch_ef
        0x5d8 -> :sswitch_e1
        0x5d9 -> :sswitch_d3
        0x5dc -> :sswitch_c5
        0x5e0 -> :sswitch_b7
        0x5e1 -> :sswitch_a9
        0x5e2 -> :sswitch_9b
        0x5e3 -> :sswitch_8d
        0x5e5 -> :sswitch_7f
        0x5e6 -> :sswitch_71
        0x5e7 -> :sswitch_63
        0x5e8 -> :sswitch_55
        0x5eb -> :sswitch_47
        0x22a16425 -> :sswitch_39
        0x266208ae -> :sswitch_2b
        0x4a7d31e1 -> :sswitch_1d
    .end sparse-switch

    :pswitch_data_2f2
    .packed-switch 0x0
        :pswitch_259
        :pswitch_257
        :pswitch_24b
        :pswitch_23f
        :pswitch_233
        :pswitch_227
        :pswitch_21b
        :pswitch_20f
        :pswitch_203
        :pswitch_1f7
        :pswitch_1ea
        :pswitch_1dd
        :pswitch_257
        :pswitch_1ea
        :pswitch_203
        :pswitch_227
        :pswitch_1d0
        :pswitch_1f7
        :pswitch_233
        :pswitch_1c3
        :pswitch_24b
        :pswitch_1b6
        :pswitch_21b
        :pswitch_23f
        :pswitch_20f
        :pswitch_1dd
        :pswitch_259
        :pswitch_1c3
        :pswitch_1d0
        :pswitch_1b6
    .end packed-switch
.end method

.method private static bundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_a

    .line 321
    invoke-virtual {p0}, Landroid/os/PersistableBundle;->isEmpty()Z

    .line 322
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 324
    :cond_a
    const-string p0, "null"

    return-object p0
.end method

.method private getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 1772
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object p0

    .line 1773
    invoke-static {p0, p1, p2}, Lcom/android/server/uwb/UwbShellCommand;->argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$onCommand$1(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 2

    .line 1549
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setOverrideCountryCode(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 1550
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$onCommand$2()Ljava/lang/Integer;
    .registers 1

    .line 1554
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbCountryCode;->clearOverrideCountryCode()V

    const/4 p0, 0x0

    .line 1555
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$onCommand$3()V
    .registers 2

    .line 1738
    iget-object v0, p0, Lcom/android/server/uwb/UwbShellCommand;->mDeviceConfig:Lcom/android/server/uwb/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isDeviceErrorBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1739
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbDiagnostics:Lcom/android/server/uwb/UwbDiagnostics;

    const-string v0, "Uwb bugreport test"

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbDiagnostics;->takeBugReport(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method private onCmdUpdateDlTdoaRangingRounds(Ljava/io/PrintWriter;)V
    .registers 5

    .line 1400
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1401
    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    if-nez v1, :cond_2d

    .line 1403
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "No active session with session ID: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " found"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1406
    :cond_2d
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbShellCommand;->buildDlTdoaRangingRoundsUpdate(I)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object v0

    .line 1407
    invoke-direct {p0, v0, p1}, Lcom/android/server/uwb/UwbShellCommand;->updateDlTdoaRangingRounds(Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;Ljava/io/PrintWriter;)Z

    return-void
.end method

.method private onHelpNonPrivileged(Ljava/io/PrintWriter;)V
    .registers 2

    .line 1792
    const-string p0, "  status"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1793
    const-string p0, "    Gets status of UWB stack"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1794
    const-string p0, "  get-country-code"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1795
    const-string p0, "    Gets country code as a two-letter string"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1796
    const-string p0, "  get-log-mode"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1797
    const-string p0, "    Get the log mode for UCI packet capturing"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1798
    const-string p0, "  enable-uwb"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1799
    const-string p0, "    Toggle UWB on"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1800
    const-string p0, "  disable-uwb"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1801
    const-string p0, "    Toggle UWB off"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1802
    const-string p0, "  enable-uwb-hw"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1803
    const-string p0, "    If \'hw_idle_turn_off_enabled\' feature is enabled, vote for UWB on"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1804
    const-string p0, "  disable-uwb-hw"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1805
    const-string p0, "    If \'hw_idle_turn_off_enabled\' feature is enabled, vote for UWB off"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1806
    const-string p0, "  start-fira-ranging-session\n    [-b blocking call](block)\n    [-i <sessionId>](session-id)\n    [-c <channel>](channel-number)\n    [-t controller|controlee](device-type)\n    [-r initiator|responder](device-role)\n    [-a <deviceAddress>](device-address)\n    [-d <destAddress-1, destAddress-2,...>](dest-addresses)\n    [-m <unicast|one-to-many|many-to-many>](multi-node-mode)\n    [-u ds-twr|ss-twr|ds-twr-non-deferred|ss-twr-non-deferred](round-usage)\n    [-l <ranging-interval-ms>](ranging-interval-ms)\n    [-s <slots-per-ranging-round>](slots-per-ranging-round)\n    [-x <proximity-near-cm, proximity-far-cm>](range-data-ntf-proximity)\n    [-R enabled|disabled](range-data-notification)\n    [-z <numRangeMrmts, numAoaAzimuthMrmts, numAoaElevationMrmts>(interleaving-ratio)\n    [-e none|enabled|azimuth-only|elevation-only](aoa-result-request)\n    [-f <tof,azimuth,elevation,aoa-fom>(result-report-config)\n    [-g <staticStsIV>(sts-iv: staticStsIV 6-bytes)\n    [-v <staticStsVendorId>(vendor-id: staticStsVendorId 2-bytes)\n    [-h <slot-duration-rstu>(slot-duration-rstu, default=2400)\n    [-w enabled|disabled](has-result-report-phase)\n    [-y enabled|disabled](hopping-mode, default = disabled)\n    [-p <preamble-code-index>](preamble-code-index, default = 10)\n    [-o static|provisioned](sts-config-type)\n    [-n <sessionKey>](session-key 16 or 32 bytes)\n    [-k <subSessionKey>](sub-session-key 16 or 32 bytes)\n    [-j <errorStreakTimeoutMs>](error-streak-timeout-ms in millis, default=30000)\n    [-q <sessionPriority>](session-priority 1-49 or 51-100)\n    [-P bprf|hprf](prf-mode)\n    [-D 6m81|7m80|27m2|31m2](psdu-data-rate)\n    [-B 850k|6m81](bprf-phr-data-rate)\n    [-A enabled|disabled](tx-adaptive-power, default = disabled)\n    [-S <sfd_id>](sfd-id 0-4, default = 2)\n    [--is-key-rotation-enabled enabled|disabled]\n    [--key-rotation-rate <int>]\n    [--max-ranging-round-retries <int>]\n    [--max-number-of-measurements <int>]\n    [--in-band-termination-attempt-count <int>]\n    Starts a FiRa ranging session with the provided params. Note: default behavior is to cache the latest ranging reports which can be retrieved using |get-ranging-session-reports|"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1850
    const-string p0, "  start-dl-tdoa-ranging-session\n    [-b blocking call](block)\n    [-i <sessionId>](session-id)\n    [-c <channel>](channel-number)\n    [-s <slots-per-ranging-round>](slots-per-ranging-round)\n    [-h <slot-duration-rstu>(slot-duration-rstu, default=2400)\n    [-l <ranging-interval-ms>](ranging-interval-ms)\n    [-d <preambleCodeIndex>](preamble-code-index)\n    [-g <staticStsIV>(sts-iv: staticStsIV 6-bytes)\n    [-v <staticStsVendorId>(vendor-id: staticStsVendorId 2-bytes)\n    [-a <deviceAddress>](device-address)\n    [--max-number-of-measurements <int>]\n    [--max-ranging-round-retries <int>]\n    [-j <errorStreakTimeoutMs>](error-streak-timeout-ms in millis, default=30000)\n    [--number-of-ranging-rounds <int>](number-of-ranging-rounds)\n    [--ranging-round-indexes <int>,<int>,...,<int>]\n    Starts a FiRa DL-TDoA ranging session for DT-Tag.\n"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1869
    const-string p0, "  start-ccc-ranging-session\n    [-b](blocking call) Ranging reports will be displayed on screen)\n    [-u 0|1](uwb-config)\n    [-p <tx>,<rx>](pulse-shape-combo)\n    [-i <sessionId>](session-id)\n    [-r <ran_multiplier>](ran-multiplier)\n    [-c <channel>](channel)\n    [-m <num-chaps-per-slot>](num-chaps-per-slot)\n    [-n <num-responder-nodes>](num-responder-nodes)\n    [-o <num-slots-per-round>](num-slots-per-round)\n    [-s <sync-code-index>](sync-code-index)\n    [-h none|continuous|adaptive](hopping-config-mode)\n    [-a default|aes](hopping-sequence)\n    [-S <stsIndex>](sts-index)"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1884
    const-string p0, "    Starts a CCC ranging session with the provided params. Note: default behavior is to cache the latest ranging reports which can be retrieved using |get-ranging-session-reports|"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1887
    const-string p0, "  start-aliro-ranging-session\n    [-b](blocking call) Ranging reports will be displayed on screen)\n    [-u 0|1](uwb-config)\n    [-p <tx>,<rx>](pulse-shape-combo)\n    [-i <sessionId>](session-id)\n    [-r <ran_multiplier>](ran-multiplier)\n    [-c <channel>](channel)\n    [-m <num-chaps-per-slot>](num-chaps-per-slot)\n    [-n <num-responder-nodes>](num-responder-nodes)\n    [-o <num-slots-per-round>](num-slots-per-round)\n    [-s <sync-code-index>](sync-code-index)\n    [-h none|continuous|adaptive](hopping-config-mode)\n    [-a default|aes](hopping-sequence)\n    [-S <stsIndex>](sts-index)\n    [-k <session-key>](URSK)"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1903
    const-string p0, "    Starts a Aliro ranging session with the provided params. Note: default behavior is to cache the latest ranging reports which can be retrieved using |get-ranging-session-reports|"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1906
    const-string p0, "  start-radar-session\n    [-b](blocking call) Radar data will be displayed on screen)\n    [-i <sessionId>](session-id)\n    [-c <channel>](channel-number)\n    [-f <burstPeriod>](burst-period)\n    [-s <sweepPeriod>](sweep-period)\n    [-u <sweepsPerBurst>](sweeps-per-burst)\n    [-e <samplesPerSweep>](samples-per-sweep)\n    [-o <sweepOffset>](sweep-offset)\n    [-r <rframeConfig>](rframe-config)\n    [-t <preambleDuration>](preamble-duration)\n    [-d <preambleCodeIndex>](preamble-code-index)\n    [-x <sessionPriority>](session-priority)\n    [-p <bitsPerSample>](bits-per-sample)\n    [-m <prfMode>](prf-mode)\n    [-n <numberOfBursts>](number-of-bursts)"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1923
    const-string p0, "    Starts a Radar session with the provided params defined in the radar UCI    spec."

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1925
    const-string p0, "  reconfigure-fira-ranging-session <sessionId>\n    [-a add|delete](action)\n    [-d <destAddress-1, destAddress-2,...>](dest-addresses)\n    [-s <subSessionId-1, subSessionId-2,...>](sub-session-ids)\n    [-b <block-striding>](block-stride-length)\n    [-c <range-data-ntf-cfg>](range-data-ntf-cfg)\n    [-n <proximity-near>(range-data-proximity-near)\n    [-f <proximity-far>](range-data-proximity-far)"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1934
    const-string p0, "  update-dl-tdoa-ranging-rounds <sessionId>\n    [--number-of-ranging-rounds <int>](number-of-ranging-rounds)\n    [--ranging-round-indexes <int>,<int>,...,<int>]\n    Updates the number of ranging rounds and the ranging round indexes for a FiRa DL-TDoA ranging session.\n"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1941
    const-string p0, "  get-ranging-session-reports <sessionId>"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1942
    const-string p0, "    Displays latest cached ranging reports for an ongoing ranging session"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1943
    const-string p0, "  get-all-ranging-session-reports"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1944
    const-string p0, "    Displays latest cached ranging reports for all ongoing ranging session"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1945
    const-string p0, "  stop-ranging-session <sessionId>"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1946
    const-string p0, "    Stops an ongoing ranging session"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1947
    const-string p0, "  stop-radar-session <sessionId>"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1948
    const-string p0, "    Stops an ongoing radar session"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1949
    const-string p0, "  stop-all-ranging-sessions"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1950
    const-string p0, "    Stops all ongoing ranging sessions"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1951
    const-string p0, "  stop-all-radar-sessions"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1952
    const-string p0, "    Stops all ongoing radar sessions"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1953
    const-string p0, "  get-specification-info"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1954
    const-string p0, "    Gets specification info from uwb chip"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1955
    const-string p0, "  enable-diagnostics-notification\n    [-r](enable rssi)\n    [-a](enable aoa)\n    [-c](enable cir)\n    [-s](enable segment-metrics)"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1960
    const-string p0, "    Enable vendor diagnostics notification"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1961
    const-string p0, "  disable-diagnostics-notification"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1962
    const-string p0, "    Disable vendor diagnostics notification"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1963
    const-string p0, "  take-bugreport"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1964
    const-string p0, "    take bugreport through betterBug or alternatively bugreport manager"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1965
    const-string p0, "  simulate-app-state-change <package-name> foreground|background"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1966
    const-string p0, "    Simulate app moving to foreground/background to test stack handling"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private onHelpPrivileged(Ljava/io/PrintWriter;)V
    .registers 2

    .line 1970
    const-string p0, "  force-country-code enabled <two-letter code> | disabled "

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1971
    const-string p0, "    Sets country code to <two-letter code> or left for normal value"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1972
    const-string p0, "  get-power-stats"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1973
    const-string p0, "    Get power stats"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1974
    const-string p0, "  set-log-mode disabled|filtered|unfiltered"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1975
    const-string p0, "    Sets the log mode for UCI packet capturing"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private printStatus(Ljava/io/PrintWriter;)V
    .registers 4

    .line 1777
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceImpl;->getAdapterState()I

    move-result p0

    if-eqz p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    const/4 v1, 0x3

    if-ne p0, v1, :cond_11

    .line 1782
    const-string p0, "enabled by user, but no clients have voted to enable hw"

    goto :goto_18

    :cond_11
    if-eqz v0, :cond_16

    .line 1784
    const-string p0, "enabled"

    goto :goto_18

    .line 1786
    :cond_16
    const-string p0, "disabled"

    .line 1788
    :goto_18
    const-string v0, "Uwb is "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private reconfigureFiraRangingSession(Ljava/io/PrintWriter;)V
    .registers 5

    .line 1321
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1322
    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    if-nez v1, :cond_2d

    .line 1324
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "No active session with session ID: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " found"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1327
    :cond_2d
    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand;->buildFiraReconfigureParams()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    move-result-object v0

    .line 1329
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object v2, v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/android/server/uwb/UwbServiceImpl;->reconfigureRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1332
    :try_start_3c
    iget-object p0, v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingReconfiguredFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x2710

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_4c
    .catch Ljava/lang/InterruptedException; {:try_start_3c .. :try_end_4c} :catch_4d
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3c .. :try_end_4c} :catch_4d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_3c .. :try_end_4c} :catch_4d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3c .. :try_end_4c} :catch_4d

    goto :goto_4e

    :catch_4d
    const/4 p0, 0x0

    :goto_4e
    if-nez p0, :cond_56

    .line 1338
    const-string p0, "Failed to reconfigure ranging session. Aborting!"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1341
    :cond_56
    const-string p0, "Ranging session reconfigured"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;)I
    .registers 3

    .line 1412
    :try_start_0
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const/16 v0, 0x2710

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result p0
    :try_end_8
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_8} :catch_9
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_8} :catch_9
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 1414
    const-string p1, "ShellCommand"

    const-string v0, "Failed to send command"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, -0x1

    return p0
.end method

.method private startAliroRangingSession(Ljava/io/PrintWriter;)V
    .registers 10

    .line 1133
    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand;->buildAliroOpenRangingParams()Landroid/util/Pair;

    move-result-object v0

    .line 1134
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;

    .line 1135
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;-><init>()V

    .line 1136
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getSessionId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object v1

    .line 1137
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getRanMultiplier()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object v1

    .line 1138
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;

    move-result-object v1

    .line 1139
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroStartRangingParams;

    move-result-object v4

    .line 1143
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroOpenRangingParams;->getSessionId()I

    move-result v5

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    .line 1144
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    move-object v2, p0

    move-object v7, p1

    .line 1140
    invoke-direct/range {v2 .. v7}, Lcom/android/server/uwb/UwbShellCommand;->startRangingSession(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/Params;IZLjava/io/PrintWriter;)V

    return-void
.end method

.method private startCccRangingSession(Ljava/io/PrintWriter;)V
    .registers 10

    .line 1119
    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand;->buildCccOpenRangingParams()Landroid/util/Pair;

    move-result-object v0

    .line 1120
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;

    .line 1121
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;

    invoke-direct {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;-><init>()V

    .line 1122
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getSessionId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;->setSessionId(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;

    move-result-object v1

    .line 1123
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getRanMultiplier()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;->setRanMultiplier(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;

    move-result-object v1

    .line 1124
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getInitiationTimeMs()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;->setInitiationTimeMs(J)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;

    move-result-object v1

    .line 1125
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccStartRangingParams;

    move-result-object v4

    .line 1127
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccOpenRangingParams;->getSessionId()I

    move-result v5

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    .line 1128
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    move-object v2, p0

    move-object v7, p1

    .line 1126
    invoke-direct/range {v2 .. v7}, Lcom/android/server/uwb/UwbShellCommand;->startRangingSession(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/Params;IZLjava/io/PrintWriter;)V

    return-void
.end method

.method private startDlTdoaRangingSession(Ljava/io/PrintWriter;)V
    .registers 9

    .line 964
    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand;->buildDlTdoaOpenSessionParams()Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;

    move-result-object v0

    .line 965
    invoke-static {v0}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->-$$Nest$fgetopenSessionParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v2

    invoke-static {v0}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->-$$Nest$fgetopenSessionParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v1

    .line 967
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionId()I

    move-result v4

    invoke-static {v0}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->-$$Nest$fgetshouldBlockCall(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;)Z

    move-result v5

    const/4 v3, 0x0

    move-object v1, p0

    move-object v6, p1

    .line 965
    invoke-direct/range {v1 .. v6}, Lcom/android/server/uwb/UwbShellCommand;->startRangingSession(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/Params;IZLjava/io/PrintWriter;)V

    .line 969
    invoke-static {v0}, Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;->-$$Nest$fgetupdateRangingParams(Lcom/android/server/uwb/UwbShellCommand$ShellDlTdoaOpenSessionParams;)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object p0

    invoke-direct {v1, p0, v6}, Lcom/android/server/uwb/UwbShellCommand;->updateDlTdoaRangingRounds(Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;Ljava/io/PrintWriter;)Z

    return-void
.end method

.method private startFiraRangingSession(Ljava/io/PrintWriter;)V
    .registers 10

    .line 856
    iget-object v0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    iget-object v1, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    .line 857
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbServiceImpl;->getDefaultChipId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v0

    .line 859
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbShellCommand;->buildFiraOpenSessionParams(Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;)Landroid/util/Pair;

    move-result-object v0

    .line 860
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    check-cast v1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 861
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionId()I

    move-result v5

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    .line 862
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    const/4 v4, 0x0

    move-object v2, p0

    move-object v7, p1

    .line 860
    invoke-direct/range {v2 .. v7}, Lcom/android/server/uwb/UwbShellCommand;->startRangingSession(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/Params;IZLjava/io/PrintWriter;)V

    return-void
.end method

.method private startRadarSession(Ljava/io/PrintWriter;)V
    .registers 16

    .line 1463
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-direct {p0}, Lcom/android/server/uwb/UwbShellCommand;->buildRadarOpenSessionParams()Landroid/util/Pair;

    move-result-object v1

    .line 1464
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;

    .line 1465
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->getSessionId()I

    move-result v5

    .line 1467
    sget-object v2, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 1468
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Session with session ID: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " already ongoing. Stop that session before you start a new session"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1472
    :cond_32
    new-instance v2, Landroid/content/AttributionSource$Builder;

    const/16 v3, 0x7d0

    invoke-direct {v2, v3}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    sget-object v3, Lcom/android/server/uwb/UwbShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    .line 1473
    invoke-virtual {v2, v3}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    move-result-object v2

    .line 1474
    invoke-virtual {v2}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object v2

    .line 1475
    new-instance v6, Landroid/uwb/SessionHandle;

    sget v3, Lcom/android/server/uwb/UwbShellCommand;->sSessionHandleIdNext:I

    add-int/lit8 v4, v3, 0x1

    sput v4, Lcom/android/server/uwb/UwbShellCommand;->sSessionHandleIdNext:I

    .line 1476
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    invoke-direct {v6, v3, v2, v4}, Landroid/uwb/SessionHandle;-><init>(ILandroid/content/AttributionSource;I)V

    .line 1477
    new-instance v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    const/4 v9, 0x1

    move-object v4, p0

    move-object v8, p1

    invoke-direct/range {v3 .. v9}, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;-><init>(Lcom/android/server/uwb/UwbShellCommand;ILandroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/io/PrintWriter;Z)V

    move-object p0, v8

    .line 1479
    iget-object v8, v4, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object v10, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    iget-object v11, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->uwbRangingCbs:Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;

    .line 1483
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v12

    const/4 v13, 0x0

    move-object v9, v2

    .line 1479
    invoke-virtual/range {v8 .. v13}, Lcom/android/server/uwb/UwbServiceImpl;->openRanging(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/PersistableBundle;Ljava/lang/String;)V

    const/4 p1, 0x0

    const-wide/16 v8, 0x2710

    .line 1487
    :try_start_6d
    iget-object v2, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v2, v8, v9, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_79
    .catch Ljava/lang/InterruptedException; {:try_start_6d .. :try_end_79} :catch_7a
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6d .. :try_end_79} :catch_7a
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_6d .. :try_end_79} :catch_7a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6d .. :try_end_79} :catch_7a

    goto :goto_7b

    :catch_7a
    move v2, p1

    :goto_7b
    if-nez v2, :cond_83

    .line 1493
    const-string p1, "Failed to open radar session. Aborting!"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1496
    :cond_83
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "Radar session opened with params: "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1497
    invoke-virtual {v7}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/uwb/UwbShellCommand;->bundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1496
    invoke-virtual {p0, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1499
    iget-object v2, v4, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object v4, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    new-instance v6, Landroid/os/PersistableBundle;

    invoke-direct {v6}, Landroid/os/PersistableBundle;-><init>()V

    invoke-virtual {v2, v4, v6}, Lcom/android/server/uwb/UwbServiceImpl;->startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1502
    :try_start_a8
    iget-object v2, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v2, v8, v9, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_b4
    .catch Ljava/lang/InterruptedException; {:try_start_a8 .. :try_end_b4} :catch_b4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_a8 .. :try_end_b4} :catch_b4
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_a8 .. :try_end_b4} :catch_b4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a8 .. :try_end_b4} :catch_b4

    :catch_b4
    if-nez p1, :cond_bc

    .line 1508
    const-string p1, "Failed to start radar session. Aborting!"

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1511
    :cond_bc
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Radar session started for sessionId: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1512
    sget-object p0, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1513
    :goto_d6
    iget-object p0, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_e4

    .line 1514
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_d6

    :cond_e4
    return-void
.end method

.method private startRangingSession(Lcom/android/x/uwb/com/google/uwb/support/base/Params;Lcom/android/x/uwb/com/google/uwb/support/base/Params;IZLjava/io/PrintWriter;)V
    .registers 19

    move/from16 v3, p3

    move-object/from16 v6, p5

    .line 1150
    const-string v8, "Failed to set ranging rounds for DT tag"

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v0, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1151
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Session with session ID: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " already ongoing. Stop that session before you start a new session"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1155
    :cond_2b
    new-instance v0, Landroid/content/AttributionSource$Builder;

    const/16 v1, 0x7d0

    invoke-direct {v0, v1}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    .line 1156
    invoke-virtual {v0, v1}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    move-result-object v0

    .line 1157
    invoke-virtual {v0}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object v0

    .line 1158
    new-instance v4, Landroid/uwb/SessionHandle;

    sget v1, Lcom/android/server/uwb/UwbShellCommand;->sSessionHandleIdNext:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lcom/android/server/uwb/UwbShellCommand;->sSessionHandleIdNext:I

    .line 1159
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-direct {v4, v1, v0, v2}, Landroid/uwb/SessionHandle;-><init>(ILandroid/content/AttributionSource;I)V

    .line 1160
    new-instance v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    const/4 v7, 0x0

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;-><init>(Lcom/android/server/uwb/UwbShellCommand;ILandroid/uwb/SessionHandle;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/io/PrintWriter;Z)V

    move-object v12, v1

    move v10, v3

    move-object v11, v6

    .line 1162
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UWBS timestamp : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbServiceImpl;->queryUwbsTimestampMicros()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1163
    iget-object v1, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object v3, v12, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    iget-object v4, v12, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->uwbRangingCbs:Lcom/android/server/uwb/UwbShellCommand$UwbRangingCallbacks;

    .line 1167
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v5

    const/4 v6, 0x0

    move-object v2, v0

    .line 1163
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/uwb/UwbServiceImpl;->openRanging(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/PersistableBundle;Ljava/lang/String;)V

    const-wide/16 v1, 0x2710

    const/4 v3, 0x0

    .line 1171
    :try_start_7f
    iget-object v0, v12, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v0, v1, v2, v9}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_8b
    .catch Ljava/lang/InterruptedException; {:try_start_7f .. :try_end_8b} :catch_8c
    .catch Ljava/util/concurrent/CancellationException; {:try_start_7f .. :try_end_8b} :catch_8c
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_7f .. :try_end_8b} :catch_8c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_7f .. :try_end_8b} :catch_8c

    goto :goto_8d

    :catch_8c
    move v0, v3

    :goto_8d
    if-nez v0, :cond_95

    .line 1177
    const-string p0, "Failed to open ranging session. Aborting!"

    invoke-virtual {v11, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1180
    :cond_95
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Ranging session opened with params: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1181
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/uwb/UwbShellCommand;->bundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1180
    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1182
    sget-object v0, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1184
    instance-of v0, p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    if-eqz v0, :cond_e3

    check-cast p1, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    .line 1185
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->getDeviceRole()I

    move-result p1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_e3

    .line 1187
    sget-object p1, Lcom/android/server/uwb/UwbShellCommand;->DEFAULT_DL_TDOA_RANGING_ROUNDS_UPDATE:Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    int-to-long v4, v10

    .line 1188
    invoke-virtual {p1, v4, v5}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setSessionId(J)Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object p1

    .line 1189
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object p1

    .line 1192
    :try_start_d0
    invoke-direct {p0, p1, v11}, Lcom/android/server/uwb/UwbShellCommand;->updateDlTdoaRangingRounds(Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;Ljava/io/PrintWriter;)Z

    move-result p1
    :try_end_d4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_d0 .. :try_end_d4} :catch_d5

    goto :goto_dd

    :catch_d5
    move-exception v0

    move-object p1, v0

    .line 1194
    const-string v0, "ShellCommand"

    invoke-static {v0, v8, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move p1, v3

    :goto_dd
    if-nez p1, :cond_e3

    .line 1197
    invoke-virtual {v11, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1201
    :cond_e3
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object p1, v12, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    if-eqz p2, :cond_ee

    .line 1204
    invoke-virtual {p2}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p2

    goto :goto_f3

    .line 1205
    :cond_ee
    new-instance p2, Landroid/os/PersistableBundle;

    invoke-direct {p2}, Landroid/os/PersistableBundle;-><init>()V

    .line 1201
    :goto_f3
    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbServiceImpl;->startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1208
    :try_start_f6
    iget-object p0, v12, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingStartedFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {p0, v1, v2, v9}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3
    :try_end_102
    .catch Ljava/lang/InterruptedException; {:try_start_f6 .. :try_end_102} :catch_102
    .catch Ljava/util/concurrent/CancellationException; {:try_start_f6 .. :try_end_102} :catch_102
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_f6 .. :try_end_102} :catch_102
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f6 .. :try_end_102} :catch_102

    :catch_102
    if-nez v3, :cond_10a

    .line 1214
    const-string p0, "Failed to start ranging session. Aborting!"

    invoke-virtual {v11, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1217
    :cond_10a
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Ranging session started for sessionId: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v11, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_11b
    if-eqz p4, :cond_121

    .line 1219
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_11b

    :cond_121
    return-void
.end method

.method private stopRangingSession(Ljava/io/PrintWriter;)V
    .registers 3

    .line 1224
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1225
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/UwbShellCommand;->stopRangingSession(Ljava/io/PrintWriter;I)V

    return-void
.end method

.method private stopRangingSession(Ljava/io/PrintWriter;I)V
    .registers 8

    .line 1229
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v1, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    if-nez v1, :cond_27

    .line 1231
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "No active session with session ID: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " found"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1234
    :cond_27
    iget-object p2, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object v2, v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {p2, v2}, Lcom/android/server/uwb/UwbServiceImpl;->stopRanging(Landroid/uwb/SessionHandle;)V

    const-wide/16 v2, 0x2710

    const/4 p2, 0x0

    .line 1237
    :try_start_31
    iget-object v4, v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingStoppedFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {v4, v2, v3, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_3d
    .catch Ljava/lang/InterruptedException; {:try_start_31 .. :try_end_3d} :catch_3e
    .catch Ljava/util/concurrent/CancellationException; {:try_start_31 .. :try_end_3d} :catch_3e
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_31 .. :try_end_3d} :catch_3e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_31 .. :try_end_3d} :catch_3e

    goto :goto_3f

    :catch_3e
    move v4, p2

    :goto_3f
    if-nez v4, :cond_47

    .line 1243
    const-string p0, "Failed to stop ranging session. Aborting!"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1246
    :cond_47
    const-string v4, "Ranging session stopped"

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1248
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object v4, v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {p0, v4}, Lcom/android/server/uwb/UwbServiceImpl;->closeRanging(Landroid/uwb/SessionHandle;)V

    .line 1251
    :try_start_53
    iget-object p0, v1, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingClosedFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {p0, v2, v3, v0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2
    :try_end_5f
    .catch Ljava/lang/InterruptedException; {:try_start_53 .. :try_end_5f} :catch_5f
    .catch Ljava/util/concurrent/CancellationException; {:try_start_53 .. :try_end_5f} :catch_5f
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_53 .. :try_end_5f} :catch_5f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_53 .. :try_end_5f} :catch_5f

    :catch_5f
    if-nez p2, :cond_67

    .line 1257
    const-string p0, "Failed to close ranging session. Aborting!"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1260
    :cond_67
    const-string p0, "Ranging session closed"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private updateDlTdoaRangingRounds(Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;Ljava/io/PrintWriter;)Z
    .registers 9

    .line 1373
    const-string v0, "Failed to set ranging rounds for DT tag"

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->getSessionId()J

    move-result-wide v1

    long-to-int v1, v1

    .line 1374
    sget-object v2, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    const/4 v3, 0x0

    if-nez v2, :cond_2d

    .line 1376
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "No active session with session ID: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " found"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 1380
    :cond_2d
    iget-object p0, p0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    iget-object v1, v2, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    .line 1381
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v4

    .line 1380
    invoke-virtual {p0, v1, v4}, Lcom/android/server/uwb/UwbServiceImpl;->updateRangingRoundsDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    .line 1384
    :try_start_38
    iget-object p0, v2, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->rangingOpenedFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x2710

    invoke-virtual {p0, v4, v5, v1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_48
    .catch Ljava/lang/InterruptedException; {:try_start_38 .. :try_end_48} :catch_49
    .catch Ljava/util/concurrent/CancellationException; {:try_start_38 .. :try_end_48} :catch_49
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_38 .. :try_end_48} :catch_49
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_38 .. :try_end_48} :catch_49

    goto :goto_50

    :catch_49
    move-exception p0

    .line 1388
    const-string v1, "ShellCommand"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move p0, v3

    :goto_50
    if-nez p0, :cond_56

    .line 1391
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v3

    .line 1394
    :cond_56
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Ranging rounds updated with params: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1395
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/uwb/UwbShellCommand;->bundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1394
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1521
    const-string v2, ": "

    const-string v3, "Invalid argument: Country code must be a 2-Character alphanumeric code. But got countryCode "

    const-string v4, "Uwb Country Code = "

    const-string v5, "Unable to find package name: "

    const-string v6, "Failed to set log mode. "

    const-string v7, "Invalid argument: Log mode must be one of the following: Disabled, Filtered, or Unfiltered. But got log mode "

    const-string v8, "UWB Log Mode = "

    const-string v9, "No active session with session ID: "

    const-string v10, "Specification info: "

    if-eqz v1, :cond_20

    const-string v11, ""

    invoke-virtual {v1, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_22

    .line 1522
    :cond_20
    const-string v1, "help"

    .line 1525
    :cond_22
    sget-object v11, Lcom/android/server/uwb/UwbShellCommand;->NON_PRIVILEGED_COMMANDS:[Ljava/lang/String;

    invoke-static {v11, v1}, Lcom/android/server/uwb/util/ArrayUtils;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v11

    const/4 v12, -0x1

    if-ne v11, v12, :cond_53

    .line 1526
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    if-nez v11, :cond_32

    goto :goto_53

    .line 1528
    :cond_32
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Uid "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " does not have access to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " uwb command (or such command doesn\'t exist)"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1534
    :cond_53
    :goto_53
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v11

    .line 1536
    :try_start_57
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v13
    :try_end_5b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_57 .. :try_end_5b} :catch_49d
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_5b} :catch_482

    const-string v14, " instead"

    move/from16 p1, v12

    const/4 v12, 0x1

    const/4 v15, 0x0

    sparse-switch v13, :sswitch_data_4b8

    goto/16 :goto_47d

    :sswitch_66
    :try_start_66
    const-string v3, "start-radar-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1641
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->startRadarSession(Ljava/io/PrintWriter;)V

    return v15

    :catch_72
    move-exception v0

    goto/16 :goto_485

    :catch_75
    move-exception v0

    goto/16 :goto_4a0

    .line 1536
    :sswitch_78
    const-string v3, "enable-uwb"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1607
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {v0, v12}, Lcom/android/server/uwb/UwbServiceImpl;->setEnabled(Z)V

    return v15

    .line 1536
    :sswitch_86
    const-string v3, "update-dl-tdoa-ranging-rounds"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1647
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->onCmdUpdateDlTdoaRangingRounds(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_92
    const-string v3, "set-log-mode"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1585
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 1586
    invoke-static {v3}, Lcom/android/server/uwb/UciLogModeStore;->isValid(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b7

    .line 1587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1592
    :cond_b7
    iget-object v4, v0, Lcom/android/server/uwb/UwbShellCommand;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    invoke-virtual {v4, v3}, Lcom/android/server/uwb/UciLogModeStore;->storeMode(Ljava/lang/String;)Z

    .line 1593
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-virtual {v0, v3}, Lcom/android/server/uwb/jni/NativeUwbManager;->setLogMode(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d9

    .line 1594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " log mode will be set on next UWB restart"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    :cond_d9
    return v15

    .line 1536
    :sswitch_da
    const-string v3, "start-fira-ranging-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1632
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->startFiraRangingSession(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_e6
    const-string v3, "disable-diagnostics-notification"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1733
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0, v15, v15}, Lcom/android/server/uwb/UwbServiceCore;->enableDiagnostics(ZB)V

    return v15

    .line 1536
    :sswitch_f4
    const-string v3, "disable-uwb"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1610
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {v0, v15}, Lcom/android/server/uwb/UwbServiceImpl;->setEnabled(Z)V

    return v15

    .line 1536
    :sswitch_102
    const-string v3, "stop-radar-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    goto/16 :goto_1dd

    :sswitch_10c
    const-string v3, "stop-all-radar-sessions"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1686
    new-instance v3, Ljava/util/ArrayList;

    sget-object v4, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v15

    :cond_124
    :goto_124
    if-ge v5, v4, :cond_142

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1687
    sget-object v8, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    iget-boolean v6, v6, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->isRadarSession:Z

    if-eqz v6, :cond_124

    .line 1688
    invoke-direct {v0, v11, v7}, Lcom/android/server/uwb/UwbShellCommand;->stopRangingSession(Ljava/io/PrintWriter;I)V

    goto :goto_124

    :cond_142
    return v15

    .line 1536
    :sswitch_143
    const-string v3, "get-all-ranging-session-reports"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1663
    sget-object v0, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_155
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_192

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    .line 1664
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Last Ranging results for sessionId "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->sessionId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1666
    iget-object v3, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->lastRangingReports:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_182
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_155

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/uwb/RangingReport;

    .line 1667
    invoke-virtual {v11, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_182

    :cond_192
    return v15

    .line 1536
    :sswitch_193
    const-string v3, "disable-uwb-hw"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1621
    new-instance v3, Landroid/content/AttributionSource$Builder;

    const/16 v4, 0x7d0

    invoke-direct {v3, v4}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    sget-object v4, Lcom/android/server/uwb/UwbShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    .line 1623
    invoke-virtual {v3, v4}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    move-result-object v3

    .line 1624
    invoke-virtual {v3}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object v3

    .line 1625
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    new-instance v4, Landroid/os/Binder;

    invoke-direct {v4}, Landroid/os/Binder;-><init>()V

    invoke-virtual {v0, v15, v3, v4}, Lcom/android/server/uwb/UwbServiceImpl;->requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V

    return v15

    .line 1536
    :sswitch_1b7
    const-string v3, "get-log-mode"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1601
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UciLogModeStore;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v15

    .line 1536
    :sswitch_1d5
    const-string v3, "stop-ranging-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1675
    :goto_1dd
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->stopRangingSession(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_1e1
    const-string v3, "start-ccc-ranging-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1635
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->startCccRangingSession(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_1ed
    const-string v3, "get-specification-info"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1694
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/android/server/uwb/UwbServiceImpl;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1695
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/server/uwb/UwbShellCommand;->bundleToString(Landroid/os/PersistableBundle;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v15

    .line 1536
    :sswitch_210
    const-string v3, "simulate-app-state-change"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1564
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 1565
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_25c

    .line 1567
    const-string v6, "foreground"

    const-string v7, "background"

    invoke-static {v4, v6, v7}, Lcom/android/server/uwb/UwbShellCommand;->argTrueOrFalse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4
    :try_end_22a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_66 .. :try_end_22a} :catch_75
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_22a} :catch_72

    if-eqz v4, :cond_22f

    const/16 v4, 0x64

    goto :goto_231

    :cond_22f
    const/16 v4, 0x190

    .line 1571
    :goto_231
    :try_start_231
    iget-object v6, v0, Lcom/android/server/uwb/UwbShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v6, v3, v15}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v5, v6, Landroid/content/pm/ApplicationInfo;->uid:I
    :try_end_23d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_231 .. :try_end_23d} :catch_24c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_231 .. :try_end_23d} :catch_75
    .catch Ljava/lang/Exception; {:try_start_231 .. :try_end_23d} :catch_72

    .line 1577
    :try_start_23d
    iget-object v6, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v6, v3, v4}, Lcom/android/server/uwb/UwbInjector;->setOverridePackageImportance(Ljava/lang/String;I)V

    .line 1578
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbSessionManager()Lcom/android/server/uwb/UwbSessionManager;

    move-result-object v0

    invoke-virtual {v0, v5, v4}, Lcom/android/server/uwb/UwbSessionManager;->onUidImportance(II)V

    goto :goto_261

    .line 1574
    :catch_24c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1580
    :cond_25c
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0, v3}, Lcom/android/server/uwb/UwbInjector;->resetOverridePackageImportance(Ljava/lang/String;)V

    :goto_261
    return v15

    .line 1536
    :sswitch_262
    const-string v3, "enable-uwb-hw"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1613
    new-instance v3, Landroid/content/AttributionSource$Builder;

    const/16 v4, 0x7d0

    invoke-direct {v3, v4}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    sget-object v4, Lcom/android/server/uwb/UwbShellCommand;->SHELL_PACKAGE_NAME:Ljava/lang/String;

    .line 1615
    invoke-virtual {v3, v4}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    move-result-object v3

    .line 1616
    invoke-virtual {v3}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object v3

    .line 1617
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    new-instance v4, Landroid/os/Binder;

    invoke-direct {v4}, Landroid/os/Binder;-><init>()V

    invoke-virtual {v0, v12, v3, v4}, Lcom/android/server/uwb/UwbServiceImpl;->requestHwEnabled(ZLandroid/content/AttributionSource;Landroid/os/IBinder;)V

    return v15

    .line 1536
    :sswitch_286
    const-string v3, "take-bugreport"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1737
    new-instance v3, Landroid/os/Handler;

    iget-object v4, v0, Lcom/android/server/uwb/UwbShellCommand;->mLooper:Landroid/os/Looper;

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/UwbShellCommand;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v15

    .line 1536
    :sswitch_29e
    const-string v4, "force-country-code"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_47d

    .line 1538
    const-string v4, "enabled"

    const-string v5, "disabled"

    invoke-direct {v0, v4, v5}, Lcom/android/server/uwb/UwbShellCommand;->getNextArgRequiredTrueOrFalse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2d8

    .line 1541
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v4

    .line 1542
    invoke-static {v4}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2cd

    .line 1543
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1548
    :cond_2cd
    new-instance v3, Ljava/util/concurrent/FutureTask;

    new-instance v5, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0, v4}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/UwbShellCommand;Ljava/lang/String;)V

    invoke-direct {v3, v5}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    goto :goto_2e2

    .line 1553
    :cond_2d8
    new-instance v3, Ljava/util/concurrent/FutureTask;

    new-instance v4, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lcom/android/server/uwb/UwbShellCommand$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/UwbShellCommand;)V

    invoke-direct {v3, v4}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 1558
    :goto_2e2
    invoke-direct {v0, v3}, Lcom/android/server/uwb/UwbShellCommand;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;)I

    move-result v0

    return v0

    .line 1536
    :sswitch_2e7
    const-string v3, "get-ranging-session-reports"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1650
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1651
    sget-object v3, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    if-nez v3, :cond_31a

    .line 1653
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " found"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1656
    :cond_31a
    const-string v0, "Last Ranging results:"

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1657
    iget-object v0, v3, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->lastRangingReports:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_325
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_335

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/uwb/RangingReport;

    .line 1658
    invoke-virtual {v11, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_325

    :cond_335
    return v15

    .line 1536
    :sswitch_336
    const-string v3, "reconfigure-fira-ranging-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1644
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->reconfigureFiraRangingSession(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_342
    const-string v3, "get-country-code"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1561
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbCountryCode;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return v15

    .line 1536
    :sswitch_360
    const-string v3, "status"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1604
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->printStatus(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_36c
    const-string v3, "enable-diagnostics-notification"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1715
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    move v4, v15

    :goto_379
    if-eqz v3, :cond_3f1

    .line 1718
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_52a

    goto :goto_3da

    :sswitch_383
    const-string v5, "--rssi"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    goto :goto_3af

    :sswitch_38c
    const-string v5, "--cir"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    goto :goto_3bc

    :sswitch_395
    const-string v5, "--aoa"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    goto :goto_3c7

    :sswitch_39e
    const-string v5, "-s"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    goto :goto_3d2

    :sswitch_3a7
    const-string v5, "-r"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    :goto_3af
    or-int/lit8 v3, v4, 0x1

    :goto_3b1
    int-to-byte v3, v3

    move v4, v3

    goto :goto_3d5

    :sswitch_3b4
    const-string v5, "-c"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    :goto_3bc
    or-int/lit8 v3, v4, 0x4

    goto :goto_3b1

    :sswitch_3bf
    const-string v5, "-a"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    :goto_3c7
    or-int/lit8 v3, v4, 0x2

    goto :goto_3b1

    :sswitch_3ca
    const-string v5, "--segment-metrics"

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3da

    :goto_3d2
    or-int/lit8 v3, v4, 0x20

    goto :goto_3b1

    .line 1717
    :goto_3d5
    invoke-virtual {v0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getNextOption()Ljava/lang/String;

    move-result-object v3

    goto :goto_379

    .line 1725
    :cond_3da
    :goto_3da
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unsupported option: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1729
    :cond_3f1
    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbServiceCore:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0, v12, v4}, Lcom/android/server/uwb/UwbServiceCore;->enableDiagnostics(ZB)V

    return v15

    .line 1536
    :sswitch_3f7
    const-string v3, "stop-all-ranging-sessions"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1678
    new-instance v3, Ljava/util/ArrayList;

    sget-object v4, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v15

    :cond_40f
    :goto_40f
    if-ge v5, v4, :cond_42d

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1679
    sget-object v8, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;

    iget-boolean v6, v6, Lcom/android/server/uwb/UwbShellCommand$SessionInfo;->isRadarSession:Z

    if-nez v6, :cond_40f

    .line 1680
    invoke-direct {v0, v11, v7}, Lcom/android/server/uwb/UwbShellCommand;->stopRangingSession(Ljava/io/PrintWriter;I)V

    goto :goto_40f

    :cond_42d
    return v15

    .line 1536
    :sswitch_42e
    const-string v3, "start-aliro-ranging-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1638
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->startAliroRangingSession(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_43a
    const-string v3, "start-dl-tdoa-ranging-session"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1629
    invoke-direct {v0, v11}, Lcom/android/server/uwb/UwbShellCommand;->startDlTdoaRangingSession(Ljava/io/PrintWriter;)V

    return v15

    .line 1536
    :sswitch_446
    const-string v3, "get-power-stats"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47d

    .line 1699
    iget-object v3, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/android/server/uwb/UwbServiceImpl;->getSpecificationInfo(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 1701
    invoke-static {v3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v3

    if-nez v3, :cond_461

    .line 1703
    const-string v0, "Spec info is empty"

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return p1

    .line 1706
    :cond_461
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;->hasPowerStatsSupport()Z

    move-result v3

    if-eqz v3, :cond_477

    .line 1707
    iget-object v3, v0, Lcom/android/server/uwb/UwbShellCommand;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    iget-object v0, v0, Lcom/android/server/uwb/UwbShellCommand;->mUwbService:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceImpl;->getDefaultChipId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/android/server/uwb/jni/NativeUwbManager;->getPowerStats(Ljava/lang/String;)Lcom/android/server/uwb/info/UwbPowerStats;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_47c

    .line 1709
    :cond_477
    const-string v0, "power stats query is not supported"

    invoke-virtual {v11, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_47c
    return v15

    .line 1745
    :cond_47d
    :goto_47d
    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result v0
    :try_end_481
    .catch Ljava/lang/IllegalArgumentException; {:try_start_23d .. :try_end_481} :catch_75
    .catch Ljava/lang/Exception; {:try_start_23d .. :try_end_481} :catch_72

    return v0

    :catch_482
    move-exception v0

    move/from16 p1, v12

    .line 1752
    :goto_485
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Exception while executing UwbShellCommand"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1753
    invoke-virtual {v0, v11}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    return p1

    :catch_49d
    move-exception v0

    move/from16 p1, v12

    .line 1748
    :goto_4a0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid args for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1749
    invoke-virtual {v0, v11}, Ljava/lang/IllegalArgumentException;->printStackTrace(Ljava/io/PrintWriter;)V

    return p1

    :sswitch_data_4b8
    .sparse-switch
        -0x7536e620 -> :sswitch_446
        -0x4d9b614e -> :sswitch_43a
        -0x3d733a1a -> :sswitch_42e
        -0x3a85be19 -> :sswitch_3f7
        -0x3556478a -> :sswitch_36c
        -0x3532300e -> :sswitch_360
        -0x2fb08925 -> :sswitch_342
        -0x2f7b839e -> :sswitch_336
        -0x2dba6d02 -> :sswitch_2e7
        -0x225a4a9a -> :sswitch_29e
        -0x146d791e -> :sswitch_286
        -0x5a5347a -> :sswitch_262
        -0x53662df -> :sswitch_210
        -0x4704cf1 -> :sswitch_1ed
        0x738ece -> :sswitch_1e1
        0x26ccab8 -> :sswitch_1d5
        0xd45f723 -> :sswitch_1b7
        0x1581e281 -> :sswitch_193
        0x20882a52 -> :sswitch_143
        0x41f0b8db -> :sswitch_10c
        0x45ec6044 -> :sswitch_102
        0x5098a99b -> :sswitch_f4
        0x548526b1 -> :sswitch_e6
        0x6950ad73 -> :sswitch_da
        0x6999b797 -> :sswitch_92
        0x704df8c2 -> :sswitch_86
        0x70c6e6b6 -> :sswitch_78
        0x7d8ff4a4 -> :sswitch_66
    .end sparse-switch

    :sswitch_data_52a
    .sparse-switch
        -0x13ba9977 -> :sswitch_3ca
        0x5d4 -> :sswitch_3bf
        0x5d6 -> :sswitch_3b4
        0x5e5 -> :sswitch_3a7
        0x5e6 -> :sswitch_39e
        0x2901053 -> :sswitch_395
        0x290172c -> :sswitch_38c
        0x4f79c5f7 -> :sswitch_383
    .end sparse-switch
.end method

.method public onHelp()V
    .registers 3

    .line 1980
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 1981
    const-string v1, "UWB (ultra wide-band) commands:"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1982
    const-string v1, "  help or -h"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1983
    const-string v1, "    Print this help text."

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1984
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbShellCommand;->onHelpNonPrivileged(Ljava/io/PrintWriter;)V

    .line 1985
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    if-nez v1, :cond_1f

    .line 1986
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbShellCommand;->onHelpPrivileged(Ljava/io/PrintWriter;)V

    .line 1988
    :cond_1f
    invoke-virtual {v0}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public reset()V
    .registers 1

    const/4 p0, 0x0

    .line 1993
    sput p0, Lcom/android/server/uwb/UwbShellCommand;->sSessionHandleIdNext:I

    .line 1994
    sget-object p0, Lcom/android/server/uwb/UwbShellCommand;->sSessionIdToInfo:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method
