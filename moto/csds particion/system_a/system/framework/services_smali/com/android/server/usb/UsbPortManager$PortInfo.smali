.class public final Lcom/android/server/usb/UsbPortManager$PortInfo;
.super Ljava/lang/Object;
.source "UsbPortManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/usb/UsbPortManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PortInfo"
.end annotation


# static fields
.field public static final ALTMODE_INFO_CHANGED:I = 0x1

.field public static final ALTMODE_INFO_UNCHANGED:I = 0x0

.field public static final COMPLIANCE_WARNING_CHANGED:I = 0x1

.field public static final COMPLIANCE_WARNING_UNCHANGED:I = 0x0

.field public static final DISPOSITION_ADDED:I = 0x0

.field public static final DISPOSITION_CHANGED:I = 0x1

.field public static final DISPOSITION_READY:I = 0x2

.field public static final DISPOSITION_REMOVED:I = 0x3


# instance fields
.field public mCanChangeDataRole:Z

.field public mCanChangeMode:Z

.field public mCanChangePowerRole:Z

.field public mComplianceWarningChange:I

.field public mConnectedAtMillis:J

.field public mDisplayPortAltModeChange:I

.field public mDisposition:I

.field public mLastConnectDurationMillis:J

.field public final mUsbPort:Landroid/hardware/usb/UsbPort;

.field public mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;


# direct methods
.method constructor <init>(Landroid/hardware/usb/UsbManager;Ljava/lang/String;IIZZZI)V
    .registers 20
    .param p1, "usbManager"    # Landroid/hardware/usb/UsbManager;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "portId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "supportedModes"    # I
    .param p4, "supportedContaminantProtectionModes"    # I
    .param p5, "supportsEnableContaminantPresenceDetection"    # Z
    .param p6, "supportsEnableContaminantPresenceProtection"    # Z
    .param p7, "supportsComplianceWarnings"    # Z
    .param p8, "supportedAltModes"    # I

    .line 1478
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1479
    new-instance v10, Landroid/hardware/usb/UsbPort;

    move-object v1, v10

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Landroid/hardware/usb/UsbPort;-><init>(Landroid/hardware/usb/UsbManager;Ljava/lang/String;IIZZZI)V

    iput-object v10, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPort:Landroid/hardware/usb/UsbPort;

    .line 1485
    const/4 v1, 0x0

    iput v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mComplianceWarningChange:I

    .line 1486
    iput v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mDisplayPortAltModeChange:I

    .line 1487
    return-void
.end method


# virtual methods
.method public complianceWarningsChanged([I)Z
    .registers 3
    .param p1, "complianceWarnings"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1490
    iget-object v0, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbPortStatus;->getComplianceWarnings()[I

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1491
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mComplianceWarningChange:I

    .line 1492
    return v0

    .line 1494
    :cond_10
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mComplianceWarningChange:I

    .line 1495
    return v0
.end method

.method public displayPortAltModeChanged(Landroid/hardware/usb/DisplayPortAltModeInfo;)Z
    .registers 6
    .param p1, "displayPortAltModeInfo"    # Landroid/hardware/usb/DisplayPortAltModeInfo;

    .line 1500
    iget-object v0, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1501
    invoke-virtual {v0}, Landroid/hardware/usb/UsbPortStatus;->getDisplayPortAltModeInfo()Landroid/hardware/usb/DisplayPortAltModeInfo;

    move-result-object v0

    .line 1503
    .local v0, "currentDisplayPortAltModeInfo":Landroid/hardware/usb/DisplayPortAltModeInfo;
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mDisplayPortAltModeChange:I

    .line 1505
    const/4 v2, 0x1

    if-nez p1, :cond_11

    if-eqz v0, :cond_11

    .line 1507
    iput v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mDisplayPortAltModeChange:I

    .line 1508
    return v2

    .line 1511
    :cond_11
    if-nez v0, :cond_19

    .line 1512
    if-eqz p1, :cond_18

    .line 1513
    iput v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mDisplayPortAltModeChange:I

    .line 1514
    return v2

    .line 1516
    :cond_18
    return v1

    .line 1519
    :cond_19
    invoke-virtual {v0, p1}, Landroid/hardware/usb/DisplayPortAltModeInfo;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_22

    .line 1520
    iput v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mDisplayPortAltModeChange:I

    .line 1521
    return v2

    .line 1523
    :cond_22
    return v1
.end method

.method dump(Lcom/android/internal/util/dump/DualDumpOutputStream;Ljava/lang/String;J)V
    .registers 13
    .param p1, "dump"    # Lcom/android/internal/util/dump/DualDumpOutputStream;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "idName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "id"    # J

    .line 1677
    invoke-virtual {p1, p2, p3, p4}, Lcom/android/internal/util/dump/DualDumpOutputStream;->start(Ljava/lang/String;J)J

    move-result-wide v6

    .line 1679
    .local v6, "token":J
    const-wide v0, 0x10b00000001L

    iget-object v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPort:Landroid/hardware/usb/UsbPort;

    const-string/jumbo v3, "port"

    invoke-static {p1, v3, v0, v1, v2}, Lcom/android/internal/usb/DumpUtils;->writePort(Lcom/android/internal/util/dump/DualDumpOutputStream;Ljava/lang/String;JLandroid/hardware/usb/UsbPort;)V

    .line 1680
    const-wide v0, 0x10b00000002L

    iget-object v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    const-string/jumbo v3, "status"

    invoke-static {p1, v3, v0, v1, v2}, Lcom/android/internal/usb/DumpUtils;->writePortStatus(Lcom/android/internal/util/dump/DualDumpOutputStream;Ljava/lang/String;JLandroid/hardware/usb/UsbPortStatus;)V

    .line 1681
    const-wide v0, 0x10800000003L

    iget-boolean v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeMode:Z

    const-string v3, "can_change_mode"

    invoke-virtual {p1, v3, v0, v1, v2}, Lcom/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JZ)V

    .line 1682
    const-wide v0, 0x10800000004L

    iget-boolean v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangePowerRole:Z

    const-string v3, "can_change_power_role"

    invoke-virtual {p1, v3, v0, v1, v2}, Lcom/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JZ)V

    .line 1684
    const-wide v0, 0x10800000005L

    iget-boolean v2, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeDataRole:Z

    const-string v3, "can_change_data_role"

    invoke-virtual {p1, v3, v0, v1, v2}, Lcom/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JZ)V

    .line 1686
    const-wide v2, 0x10300000006L

    iget-wide v4, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    const-string v1, "connected_at_millis"

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JJ)V

    .line 1688
    const-wide v2, 0x10300000007L

    iget-wide v4, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    const-string/jumbo v1, "last_connect_duration_millis"

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/util/dump/DualDumpOutputStream;->write(Ljava/lang/String;JJ)V

    .line 1690
    invoke-virtual {p1, v6, v7}, Lcom/android/internal/util/dump/DualDumpOutputStream;->end(J)V

    .line 1691
    return-void
.end method

.method public setStatus(IZIZIZI)Z
    .registers 32
    .param p1, "currentMode"    # I
    .param p2, "canChangeMode"    # Z
    .param p3, "currentPowerRole"    # I
    .param p4, "canChangePowerRole"    # Z
    .param p5, "currentDataRole"    # I
    .param p6, "canChangeDataRole"    # Z
    .param p7, "supportedRoleCombinations"    # I

    .line 1530
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1532
    .local v1, "dispositionChanged":Z
    move/from16 v2, p2

    iput-boolean v2, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeMode:Z

    .line 1533
    move/from16 v3, p4

    iput-boolean v3, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangePowerRole:Z

    .line 1534
    move/from16 v4, p6

    iput-boolean v4, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeDataRole:Z

    .line 1535
    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    if-eqz v5, :cond_4b

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1536
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getCurrentMode()I

    move-result v5

    move/from16 v15, p1

    if-ne v5, v15, :cond_44

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1537
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getCurrentPowerRole()I

    move-result v5

    move/from16 v14, p3

    if-ne v5, v14, :cond_3f

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1538
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getCurrentDataRole()I

    move-result v5

    move/from16 v13, p5

    if-ne v5, v13, :cond_3c

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1539
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getSupportedRoleCombinations()I

    move-result v5

    move/from16 v12, p7

    if-eq v5, v12, :cond_83

    goto :goto_53

    .line 1538
    :cond_3c
    move/from16 v12, p7

    goto :goto_53

    .line 1537
    :cond_3f
    move/from16 v13, p5

    move/from16 v12, p7

    goto :goto_53

    .line 1536
    :cond_44
    move/from16 v14, p3

    move/from16 v13, p5

    move/from16 v12, p7

    goto :goto_53

    .line 1535
    :cond_4b
    move/from16 v15, p1

    move/from16 v14, p3

    move/from16 v13, p5

    move/from16 v12, p7

    .line 1541
    :goto_53
    new-instance v5, Landroid/hardware/usb/UsbPortStatus;

    const/4 v6, 0x0

    new-array v11, v6, [I

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v6, v5

    move/from16 v7, p1

    move/from16 v8, p3

    move/from16 v9, p5

    move/from16 v10, p7

    move-object/from16 v23, v11

    move/from16 v11, v16

    move/from16 v12, v19

    move/from16 v13, v20

    move/from16 v14, v21

    move/from16 v15, v22

    move-object/from16 v16, v23

    invoke-direct/range {v6 .. v18}, Landroid/hardware/usb/UsbPortStatus;-><init>(IIIIIIIZI[IILandroid/hardware/usb/DisplayPortAltModeInfo;)V

    iput-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1547
    const/4 v1, 0x1

    .line 1550
    :cond_83
    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_9c

    iget-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    cmp-long v5, v8, v6

    if-nez v5, :cond_9c

    .line 1551
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iput-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    .line 1552
    iput-wide v6, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    goto :goto_b5

    .line 1553
    :cond_9c
    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v5

    if-nez v5, :cond_b5

    iget-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    cmp-long v5, v8, v6

    if-eqz v5, :cond_b5

    .line 1554
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-wide v10, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    sub-long/2addr v8, v10

    iput-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    .line 1555
    iput-wide v6, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    .line 1558
    :cond_b5
    :goto_b5
    return v1
.end method

.method public setStatus(IZIZIZIIIIZI)Z
    .registers 32
    .param p1, "currentMode"    # I
    .param p2, "canChangeMode"    # Z
    .param p3, "currentPowerRole"    # I
    .param p4, "canChangePowerRole"    # Z
    .param p5, "currentDataRole"    # I
    .param p6, "canChangeDataRole"    # Z
    .param p7, "supportedRoleCombinations"    # I
    .param p8, "contaminantProtectionStatus"    # I
    .param p9, "contaminantDetectionStatus"    # I
    .param p10, "usbDataStatus"    # I
    .param p11, "powerTransferLimited"    # Z
    .param p12, "powerBrickConnectionStatus"    # I

    .line 1567
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1569
    .local v1, "dispositionChanged":Z
    move/from16 v2, p2

    iput-boolean v2, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeMode:Z

    .line 1570
    move/from16 v3, p4

    iput-boolean v3, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangePowerRole:Z

    .line 1571
    move/from16 v4, p6

    iput-boolean v4, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeDataRole:Z

    .line 1572
    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    if-eqz v5, :cond_c2

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1573
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getCurrentMode()I

    move-result v5

    move/from16 v15, p1

    if-ne v5, v15, :cond_b1

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1574
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getCurrentPowerRole()I

    move-result v5

    move/from16 v14, p3

    if-ne v5, v14, :cond_a2

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1575
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getCurrentDataRole()I

    move-result v5

    move/from16 v13, p5

    if-ne v5, v13, :cond_95

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1576
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getSupportedRoleCombinations()I

    move-result v5

    move/from16 v12, p7

    if-ne v5, v12, :cond_8a

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1578
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getContaminantProtectionStatus()I

    move-result v5

    move/from16 v11, p8

    if-ne v5, v11, :cond_81

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1580
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getContaminantDetectionStatus()I

    move-result v5

    move/from16 v10, p9

    if-ne v5, v10, :cond_79

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1582
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getUsbDataStatus()I

    move-result v5

    move/from16 v9, p10

    if-ne v5, v9, :cond_73

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1584
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->isPowerTransferLimited()Z

    move-result v5

    move/from16 v8, p11

    if-ne v5, v8, :cond_6f

    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1586
    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->getPowerBrickConnectionStatus()I

    move-result v5

    move/from16 v7, p12

    if-eq v5, v7, :cond_f8

    goto/16 :goto_d4

    .line 1584
    :cond_6f
    move/from16 v7, p12

    goto/16 :goto_d4

    .line 1582
    :cond_73
    move/from16 v8, p11

    move/from16 v7, p12

    goto/16 :goto_d4

    .line 1580
    :cond_79
    move/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p12

    goto/16 :goto_d4

    .line 1578
    :cond_81
    move/from16 v10, p9

    move/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p12

    goto :goto_d4

    .line 1576
    :cond_8a
    move/from16 v11, p8

    move/from16 v10, p9

    move/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p12

    goto :goto_d4

    .line 1575
    :cond_95
    move/from16 v12, p7

    move/from16 v11, p8

    move/from16 v10, p9

    move/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p12

    goto :goto_d4

    .line 1574
    :cond_a2
    move/from16 v13, p5

    move/from16 v12, p7

    move/from16 v11, p8

    move/from16 v10, p9

    move/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p12

    goto :goto_d4

    .line 1573
    :cond_b1
    move/from16 v14, p3

    move/from16 v13, p5

    move/from16 v12, p7

    move/from16 v11, p8

    move/from16 v10, p9

    move/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p12

    goto :goto_d4

    .line 1572
    :cond_c2
    move/from16 v15, p1

    move/from16 v14, p3

    move/from16 v13, p5

    move/from16 v12, p7

    move/from16 v11, p8

    move/from16 v10, p9

    move/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p12

    .line 1588
    :goto_d4
    new-instance v5, Landroid/hardware/usb/UsbPortStatus;

    const/4 v6, 0x0

    new-array v6, v6, [I

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, v6

    move-object v6, v5

    move/from16 v7, p1

    move/from16 v8, p3

    move/from16 v9, p5

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    move/from16 v13, p10

    move/from16 v14, p11

    move/from16 v15, p12

    invoke-direct/range {v6 .. v18}, Landroid/hardware/usb/UsbPortStatus;-><init>(IIIIIIIZI[IILandroid/hardware/usb/DisplayPortAltModeInfo;)V

    iput-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1593
    const/4 v1, 0x1

    .line 1596
    :cond_f8
    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_111

    iget-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    cmp-long v5, v8, v6

    if-nez v5, :cond_111

    .line 1597
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iput-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    .line 1598
    iput-wide v6, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    goto :goto_12a

    .line 1599
    :cond_111
    iget-object v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v5}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v5

    if-nez v5, :cond_12a

    iget-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    cmp-long v5, v8, v6

    if-eqz v5, :cond_12a

    .line 1600
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    iget-wide v10, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    sub-long/2addr v8, v10

    iput-wide v8, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    .line 1601
    iput-wide v6, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    .line 1604
    :cond_12a
    :goto_12a
    return v1
.end method

.method public setStatus(IZIZIZIIIIZI[IILandroid/hardware/usb/DisplayPortAltModeInfo;)Z
    .registers 36
    .param p1, "currentMode"    # I
    .param p2, "canChangeMode"    # Z
    .param p3, "currentPowerRole"    # I
    .param p4, "canChangePowerRole"    # Z
    .param p5, "currentDataRole"    # I
    .param p6, "canChangeDataRole"    # Z
    .param p7, "supportedRoleCombinations"    # I
    .param p8, "contaminantProtectionStatus"    # I
    .param p9, "contaminantDetectionStatus"    # I
    .param p10, "usbDataStatus"    # I
    .param p11, "powerTransferLimited"    # Z
    .param p12, "powerBrickConnectionStatus"    # I
    .param p13, "complianceWarnings"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p14, "plugState"    # I
    .param p15, "displayPortAltModeInfo"    # Landroid/hardware/usb/DisplayPortAltModeInfo;

    .line 1615
    move-object/from16 v0, p0

    move-object/from16 v14, p13

    const/4 v15, 0x0

    .line 1616
    .local v15, "dispositionChanged":Z
    const/4 v1, 0x0

    .line 1617
    .local v1, "complianceChanged":Z
    const/4 v2, 0x0

    .line 1619
    .local v2, "displayPortChanged":Z
    iget-object v3, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    if-eqz v3, :cond_1a

    .line 1620
    invoke-virtual {v0, v14}, Lcom/android/server/usb/UsbPortManager$PortInfo;->complianceWarningsChanged([I)Z

    move-result v1

    .line 1621
    move-object/from16 v13, p15

    invoke-virtual {v0, v13}, Lcom/android/server/usb/UsbPortManager$PortInfo;->displayPortAltModeChanged(Landroid/hardware/usb/DisplayPortAltModeInfo;)Z

    move-result v2

    move/from16 v16, v1

    move/from16 v17, v2

    goto :goto_20

    .line 1619
    :cond_1a
    move-object/from16 v13, p15

    move/from16 v16, v1

    move/from16 v17, v2

    .line 1624
    .end local v1    # "complianceChanged":Z
    .end local v2    # "displayPortChanged":Z
    .local v16, "complianceChanged":Z
    .local v17, "displayPortChanged":Z
    :goto_20
    move/from16 v12, p2

    iput-boolean v12, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeMode:Z

    .line 1625
    move/from16 v11, p4

    iput-boolean v11, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangePowerRole:Z

    .line 1626
    move/from16 v10, p6

    iput-boolean v10, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeDataRole:Z

    .line 1627
    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    if-eqz v1, :cond_ec

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1628
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getCurrentMode()I

    move-result v1

    move/from16 v9, p1

    if-ne v1, v9, :cond_e7

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1629
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getCurrentPowerRole()I

    move-result v1

    move/from16 v8, p3

    if-ne v1, v8, :cond_e2

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1630
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getCurrentDataRole()I

    move-result v1

    move/from16 v7, p5

    if-ne v1, v7, :cond_dd

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1631
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getSupportedRoleCombinations()I

    move-result v1

    move/from16 v6, p7

    if-ne v1, v6, :cond_d8

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1633
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getContaminantProtectionStatus()I

    move-result v1

    move/from16 v5, p8

    if-ne v1, v5, :cond_d3

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1635
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getContaminantDetectionStatus()I

    move-result v1

    move/from16 v4, p9

    if-ne v1, v4, :cond_ce

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1637
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getUsbDataStatus()I

    move-result v1

    move/from16 v3, p10

    if-ne v1, v3, :cond_c9

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1639
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->isPowerTransferLimited()Z

    move-result v1

    move/from16 v2, p11

    if-ne v1, v2, :cond_c4

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1641
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getPowerBrickConnectionStatus()I

    move-result v1

    move/from16 v18, v15

    move/from16 v15, p12

    .end local v15    # "dispositionChanged":Z
    .local v18, "dispositionChanged":Z
    if-ne v1, v15, :cond_c1

    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1643
    invoke-virtual {v1}, Landroid/hardware/usb/UsbPortStatus;->getPlugState()I

    move-result v1

    move/from16 v15, p14

    if-eq v1, v15, :cond_98

    goto/16 :goto_f0

    .line 1657
    :cond_98
    if-nez v16, :cond_9c

    if-eqz v17, :cond_bd

    .line 1658
    :cond_9c
    new-instance v1, Landroid/hardware/usb/UsbPortStatus;

    move-object/from16 v19, v1

    move/from16 v2, p1

    move/from16 v3, p3

    move/from16 v4, p5

    move/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    move/from16 v8, p10

    move/from16 v9, p11

    move/from16 v10, p12

    move-object/from16 v11, p13

    move/from16 v12, p14

    move-object/from16 v13, p15

    invoke-direct/range {v1 .. v13}, Landroid/hardware/usb/UsbPortStatus;-><init>(IIIIIIIZI[IILandroid/hardware/usb/DisplayPortAltModeInfo;)V

    iput-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1665
    :cond_bd
    move/from16 v1, v18

    goto/16 :goto_11c

    .line 1641
    :cond_c1
    move/from16 v15, p14

    goto :goto_f0

    .line 1639
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_c4
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1637
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_c9
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1635
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_ce
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1633
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_d3
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1631
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_d8
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1630
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_dd
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1629
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_e2
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1628
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_e7
    move/from16 v18, v15

    move/from16 v15, p14

    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    goto :goto_f0

    .line 1627
    .end local v18    # "dispositionChanged":Z
    .restart local v15    # "dispositionChanged":Z
    :cond_ec
    move/from16 v18, v15

    move/from16 v15, p14

    .line 1645
    .end local v15    # "dispositionChanged":Z
    .restart local v18    # "dispositionChanged":Z
    :goto_f0
    iget-object v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    if-nez v1, :cond_fa

    array-length v1, v14

    if-lez v1, :cond_fa

    .line 1646
    const/4 v1, 0x1

    iput v1, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mComplianceWarningChange:I

    .line 1648
    :cond_fa
    new-instance v13, Landroid/hardware/usb/UsbPortStatus;

    move-object v1, v13

    move/from16 v2, p1

    move/from16 v3, p3

    move/from16 v4, p5

    move/from16 v5, p7

    move/from16 v6, p8

    move/from16 v7, p9

    move/from16 v8, p10

    move/from16 v9, p11

    move/from16 v10, p12

    move-object/from16 v11, p13

    move/from16 v12, p14

    move-object v14, v13

    move-object/from16 v13, p15

    invoke-direct/range {v1 .. v13}, Landroid/hardware/usb/UsbPortStatus;-><init>(IIIIIIIZI[IILandroid/hardware/usb/DisplayPortAltModeInfo;)V

    iput-object v14, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    .line 1653
    const/4 v1, 0x1

    .line 1665
    .end local v18    # "dispositionChanged":Z
    .local v1, "dispositionChanged":Z
    :goto_11c
    iget-object v2, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v2}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_135

    iget-wide v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    cmp-long v2, v5, v3

    if-nez v2, :cond_135

    .line 1666
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    .line 1667
    iput-wide v3, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    goto :goto_14e

    .line 1668
    :cond_135
    iget-object v2, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v2}, Landroid/hardware/usb/UsbPortStatus;->isConnected()Z

    move-result v2

    if-nez v2, :cond_14e

    iget-wide v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    cmp-long v2, v5, v3

    if-eqz v2, :cond_14e

    .line 1669
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    sub-long/2addr v5, v7

    iput-wide v5, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    .line 1670
    iput-wide v3, v0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    .line 1673
    :cond_14e
    :goto_14e
    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1695
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "port="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPort:Landroid/hardware/usb/UsbPort;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mUsbPortStatus:Landroid/hardware/usb/UsbPortStatus;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", canChangeMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeMode:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", canChangePowerRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangePowerRole:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", canChangeDataRole="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mCanChangeDataRole:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", connectedAtMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mConnectedAtMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastConnectDurationMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/usb/UsbPortManager$PortInfo;->mLastConnectDurationMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
