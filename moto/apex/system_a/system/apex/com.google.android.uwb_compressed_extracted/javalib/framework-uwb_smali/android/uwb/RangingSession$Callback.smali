.class public interface abstract Landroid/uwb/RangingSession$Callback;
.super Ljava/lang/Object;
.source "RangingSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/RangingSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/RangingSession$Callback$ControleeDeviceRole;,
        Landroid/uwb/RangingSession$Callback$DataFailureReason;,
        Landroid/uwb/RangingSession$Callback$ControleeFailureReason;,
        Landroid/uwb/RangingSession$Callback$Reason;
    }
.end annotation


# static fields
.field public static final whitelist CONTROLEE_DEVICE_ROLE_INITIATOR:I = 0x0

.field public static final whitelist CONTROLEE_DEVICE_ROLE_RESPONDER:I = 0x1

.field public static final whitelist CONTROLEE_FAILURE_REASON_MAX_CONTROLEE_REACHED:I = 0x0

.field public static final whitelist DATA_FAILURE_REASON_DATA_SIZE_TOO_LARGE:I = 0xa

.field public static final whitelist REASON_BAD_PARAMETERS:I = 0x3

.field public static final whitelist REASON_GENERIC_ERROR:I = 0x4

.field public static final whitelist REASON_INBAND_SESSION_STOP:I = 0x10

.field public static final whitelist REASON_INSUFFICIENT_SLOTS_PER_RR:I = 0xe

.field public static final whitelist REASON_LOCAL_REQUEST:I = 0x1

.field public static final whitelist REASON_MAX_RR_RETRY_REACHED:I = 0x9

.field public static final whitelist REASON_MAX_SESSIONS_REACHED:I = 0x5

.field public static final whitelist REASON_PROTOCOL_SPECIFIC_ERROR:I = 0x7

.field public static final whitelist REASON_REMOTE_REQUEST:I = 0x2

.field public static final whitelist REASON_SERVICE_CONNECTION_FAILURE:I = 0xb

.field public static final whitelist REASON_SERVICE_DISCOVERY_FAILURE:I = 0xa

.field public static final whitelist REASON_SE_INTERACTION_FAILURE:I = 0xd

.field public static final whitelist REASON_SE_NOT_SUPPORTED:I = 0xc

.field public static final whitelist REASON_SYSTEM_POLICY:I = 0x6

.field public static final whitelist REASON_SYSTEM_REGULATION:I = 0xf

.field public static final whitelist REASON_UNKNOWN:I


# virtual methods
.method public abstract whitelist onClosed(ILandroid/os/PersistableBundle;)V
.end method

.method public whitelist onControleeAddFailed(ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 360
    return-void
.end method

.method public whitelist onControleeAdded(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 351
    return-void
.end method

.method public whitelist onControleeRemoveFailed(ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 376
    return-void
.end method

.method public whitelist onControleeRemoved(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 367
    return-void
.end method

.method public blacklist onControleeRoleChanged(I)V
    .registers 2
    .param p1, "deviceRole"    # I

    .line 510
    return-void
.end method

.method public whitelist onDataReceiveFailed(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "reason"    # I
    .param p3, "parameters"    # Landroid/os/PersistableBundle;

    .line 481
    return-void
.end method

.method public whitelist onDataReceived(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 4
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "parameters"    # Landroid/os/PersistableBundle;
    .param p3, "data"    # [B

    .line 471
    return-void
.end method

.method public whitelist onDataSendFailed(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "reason"    # I
    .param p3, "parameters"    # Landroid/os/PersistableBundle;

    .line 435
    return-void
.end method

.method public whitelist onDataSent(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 420
    return-void
.end method

.method public whitelist onDataTransferPhaseConfigFailed(ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 498
    return-void
.end method

.method public whitelist onDataTransferPhaseConfigured(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 489
    return-void
.end method

.method public whitelist onHybridSessionControleeConfigurationFailed(ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 577
    return-void
.end method

.method public whitelist onHybridSessionControleeConfigured(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 568
    return-void
.end method

.method public whitelist onHybridSessionControllerConfigurationFailed(ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 559
    return-void
.end method

.method public whitelist onHybridSessionControllerConfigured(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 549
    return-void
.end method

.method public whitelist onLogicalLinkClosed(II)V
    .registers 3
    .param p1, "connectId"    # I
    .param p2, "reason"    # I

    .line 623
    return-void
.end method

.method public whitelist onLogicalLinkClosureFailed(II)V
    .registers 3
    .param p1, "connectId"    # I
    .param p2, "status"    # I

    .line 634
    return-void
.end method

.method public whitelist onLogicalLinkCreated(Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 3
    .param p1, "params"    # Landroid/uwb/LogicalLinkCreationParams;
    .param p2, "connectId"    # I

    .line 591
    return-void
.end method

.method public whitelist onLogicalLinkCreationFailed(Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 3
    .param p1, "params"    # Landroid/uwb/LogicalLinkCreationParams;
    .param p2, "status"    # I

    .line 606
    return-void
.end method

.method public abstract whitelist onOpenFailed(ILandroid/os/PersistableBundle;)V
.end method

.method public abstract whitelist onOpened(Landroid/uwb/RangingSession;)V
.end method

.method public whitelist onPauseFailed(ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 391
    return-void
.end method

.method public whitelist onPaused(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 383
    return-void
.end method

.method public whitelist onRangingRoundsUpdateDtTagStatus(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 540
    return-void
.end method

.method public abstract whitelist onReconfigureFailed(ILandroid/os/PersistableBundle;)V
.end method

.method public abstract whitelist onReconfigured(Landroid/os/PersistableBundle;)V
.end method

.method public whitelist onRemoteLogicalLinkRequested(Landroid/uwb/LogicalLinkConnectionRequest;)V
    .registers 2
    .param p1, "linkInfo"    # Landroid/uwb/LogicalLinkConnectionRequest;

    .line 655
    return-void
.end method

.method public abstract whitelist onReportReceived(Landroid/uwb/RangingReport;)V
.end method

.method public whitelist onResumeFailed(ILandroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 406
    return-void
.end method

.method public whitelist onResumed(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 398
    return-void
.end method

.method public whitelist onServiceConnected(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 532
    return-void
.end method

.method public whitelist onServiceDiscovered(Landroid/os/PersistableBundle;)V
    .registers 2
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 521
    return-void
.end method

.method public abstract whitelist onStartFailed(ILandroid/os/PersistableBundle;)V
.end method

.method public abstract whitelist onStarted(Landroid/os/PersistableBundle;)V
.end method

.method public abstract whitelist onStopFailed(ILandroid/os/PersistableBundle;)V
.end method

.method public abstract whitelist onStopped(ILandroid/os/PersistableBundle;)V
.end method
