.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;
.super Ljava/lang/Object;
.source "ReadyForAdapter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/ReadyForAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getClipboardProperty()Ljava/lang/String;
    .registers 2

    .line 86
    const-string v0, "ready_for_pc_clipboard"

    return-object v0
.end method

.method public getDesktopMaxScreenTimeoutPropertyName()Ljava/lang/String;
    .registers 2

    .line 54
    const-string v0, "desktop_max_screen_timeout_seconds"

    return-object v0
.end method

.method public getDesktopModePropertyName()Ljava/lang/String;
    .registers 2

    .line 62
    const-string v0, "ready_for_desktop_mode"

    return-object v0
.end method

.method public getDisplayPropertyName()Ljava/lang/String;
    .registers 2

    .line 34
    const-string v0, "ready_for_display"

    return-object v0
.end method

.method public getFileTransferPropertyName()Ljava/lang/String;
    .registers 2

    .line 42
    const-string v0, "ready_for_file_transfer"

    return-object v0
.end method

.method public getGameModePropertyName()Ljava/lang/String;
    .registers 2

    .line 74
    const-string v0, "ready_for_game_mode"

    return-object v0
.end method

.method public getMirrorModePropertyName()Ljava/lang/String;
    .registers 2

    .line 82
    const-string v0, "ready_for_mirror_mode"

    return-object v0
.end method

.method public getPowerSaveSecMaxPropertyName()Ljava/lang/String;
    .registers 2

    .line 50
    const-string v0, "ready_for_power_save_sec_max"

    return-object v0
.end method

.method public getRDPPropertyName()Ljava/lang/String;
    .registers 2

    .line 38
    const-string v0, "ready_for_rdp"

    return-object v0
.end method

.method public getReadyForAllProperty()Ljava/lang/String;
    .registers 2

    .line 90
    const-string v0, "ready_for_pc_all"

    return-object v0
.end method

.method public getReadyForCrossControlProperty()Ljava/lang/String;
    .registers 2

    .line 96
    const-string v0, "ready_for_cross_control"

    return-object v0
.end method

.method public getReadyForPcLockProperty()Ljava/lang/String;
    .registers 2

    .line 93
    const-string v0, "ready_for_pc_lock"

    return-object v0
.end method

.method public getShareMobileDataPropertyName()Ljava/lang/String;
    .registers 2

    .line 46
    const-string v0, "ready_for_proxy"

    return-object v0
.end method

.method public getStreamingPropertyName()Ljava/lang/String;
    .registers 2

    .line 58
    const-string v0, "ready_for_app_stream"

    return-object v0
.end method

.method public getTvModePropertyName()Ljava/lang/String;
    .registers 2

    .line 66
    const-string v0, "ready_for_tv_mode"

    return-object v0
.end method

.method public getVideoChatModePropertyName()Ljava/lang/String;
    .registers 2

    .line 70
    const-string v0, "ready_for_video_chat_mode"

    return-object v0
.end method

.method public getW365ModePropertyName()Ljava/lang/String;
    .registers 2

    .line 78
    const-string v0, "ready_for_w365_tile"

    return-object v0
.end method

.method public getWebcamPropertyName()Ljava/lang/String;
    .registers 2

    .line 30
    const-string v0, "ready_for_webcam"

    return-object v0
.end method

.method public isSupported()Z
    .registers 2

    .line 17
    const/4 v0, 0x0

    .line 26
    .local v0, "isSupported":Z
    return v0
.end method
