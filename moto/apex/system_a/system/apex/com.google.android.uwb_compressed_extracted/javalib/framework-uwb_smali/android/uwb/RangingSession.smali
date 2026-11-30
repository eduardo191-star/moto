.class public final Landroid/uwb/RangingSession;
.super Ljava/lang/Object;
.source "RangingSession.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/uwb/RangingSession$Callback;,
        Landroid/uwb/RangingSession$State;
    }
.end annotation


# instance fields
.field private final blacklist mAdapter:Landroid/uwb/IUwbAdapter;

.field private final blacklist mCallback:Landroid/uwb/RangingSession$Callback;

.field private final blacklist mChipId:Ljava/lang/String;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private final blacklist mSessionHandle:Landroid/uwb/SessionHandle;

.field private blacklist mState:Landroid/uwb/RangingSession$State;

.field private final blacklist mTag:Ljava/lang/String;


# direct methods
.method public static synthetic blacklist $r8$lambda$-BrzevpwTNRBriZJJkTNp80AW5E(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onControleeRemoved$13(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$0A3jry5r8fljDMDsb9rgfm22_H8(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onHybridSessionControllerConfigurationFailed$35(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$0jbTphawtxdluUD-SwDVwziHga0(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onHybridSessionControleeConfigured$36(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$3lJ25owx4pM8Jiw_wyNnkxaMjI4(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/uwb/RangingSession;->lambda$onDataSendFailed$20(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$7YdyJzOpPr7T32DADeMXXUpRPVo(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onRangingRoundsUpdateDtTagStatus$33(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$AUQ0hZS7TKzsrV6F0GHy-2-3ekk(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingOpenFailed$2(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Bk23rxmTUxoDaGX91SvVNkVmtB8(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onLogicalLinkCreationFailed$26(Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$GTCL-wgcvcgqs5HEs3EhU5vRpeo(Landroid/uwb/RangingSession;)V
    .registers 1

    invoke-direct {p0}, Landroid/uwb/RangingSession;->lambda$close$0()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$HweItxmKjB6C9rizv09ZzyRZ2uI(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkConnectionRequest;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onRemoteLogicalLinkRequested$29(Landroid/uwb/LogicalLinkConnectionRequest;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$JhlY-42VQUq0RVN4E7OWhXiko-Y(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingStartFailed$4(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$JvNPCkmF58DZdZFNzq8YBPVrxu0(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onControleeRemoveFailed$14(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$K-eaclbFc3oe-tbxtOSLz9nyCrQ(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onHybridSessionControleeConfigurationFailed$37(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$MDsWXUCTMEhankk4A4LoByafxGU(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onServiceConnected$32(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$NzbyhcySOCQpfzRmoNsm0TTH3MA(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/uwb/RangingSession;->lambda$onDataReceiveFailed$22(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$P-8Mn09mOBx3G1JHvkmSRf0qpS8(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onControleeAdded$11(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$PREakJLzyfKSudXgjbiST-pEKFs(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onRangingReconfigured$5(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$QIkRmv0WpWbpOcU2lHWBH-_Pc6s(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingStopFailed$8(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$RlD1D43JzZWoXcuELUfkxvs_BLQ(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onDataSent$19(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Sl1XrRrr_tahrYG-cVBZnvb3xqY(Landroid/uwb/RangingSession;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onControleeRoleChanged$30(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$SyO139xiQf1JGiRlbTf2wL4lIGQ(Landroid/uwb/RangingSession;)V
    .registers 1

    invoke-direct {p0}, Landroid/uwb/RangingSession;->lambda$onRangingOpened$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$XNE3MDEh5Bk8jneO4DopkUNAKms(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onDataTransferPhaseConfigured$23(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$XoK1muDkQgqTwSjxV1Gg33llL3c(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onRangingStarted$3(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$YE6KKsJfogMK8-5DzXSKcZ5DXb8(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onServiceDiscovered$31(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$cP6ybG1R05-JG3w3UzTHSTxg8WQ(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onDataTransferPhaseConfigFailed$24(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$csY6VH1PBF2XLgBzvhEeGr-BysU(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onLogicalLinkCreated$25(Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ctbkATj0xmEwgPhWFXLLXQd-d3E(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingResumeFailed$18(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$fGeZjtlQKgoIo7wVc6Zwli_cp8E(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingStopped$7(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$hkvWVg43LQlHLJAW3doUwJffonI(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onHybridSessionControllerConfigured$34(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$jcREHxPry8Yxx7KQw7fg-YJC5lg(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onRangingPaused$15(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$nOXKISqcrZi6tZyqz09wL4NkBLw(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingClosed$9(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$oU4pvPLs8NgDkU-L9tAvQ3KQPh4(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingReconfigureFailed$6(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$pWhxTKkEqd4uvITtZ6vOMMDFCAk(Landroid/uwb/RangingSession;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onLogicalLinkClosed$27(II)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$qaZN_zDLWgT2c1WFr78U7pET01k(Landroid/uwb/RangingSession;Landroid/uwb/RangingReport;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onRangingResult$10(Landroid/uwb/RangingReport;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$sMCOW06qPkRazQEfzYytTLoAhOc(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onRangingPauseFailed$16(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$sZAyDDX9aaaaflMC1SaJQeE925g(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/uwb/RangingSession;->lambda$onDataReceived$21(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$tDX3rzfIHTV_m2zXRUcL36H0W30(Landroid/uwb/RangingSession;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onLogicalLinkClosureFailed$28(II)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$u0IOgonueR04tEPxPD6LmUMLRoA(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/RangingSession;->lambda$onRangingResumed$17(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$u4Gb2DdD8Y75tn8rpbC22Z9ZXFI(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/uwb/RangingSession;->lambda$onControleeAddFailed$12(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Landroid/uwb/IUwbAdapter;Landroid/uwb/SessionHandle;)V
    .registers 11
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/uwb/RangingSession$Callback;
    .param p3, "adapter"    # Landroid/uwb/IUwbAdapter;
    .param p4, "sessionHandle"    # Landroid/uwb/SessionHandle;

    .line 663
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Landroid/uwb/RangingSession$Callback;
    .end local p3    # "adapter":Landroid/uwb/IUwbAdapter;
    .end local p4    # "sessionHandle":Landroid/uwb/SessionHandle;
    .local v1, "executor":Ljava/util/concurrent/Executor;
    .local v2, "callback":Landroid/uwb/RangingSession$Callback;
    .local v3, "adapter":Landroid/uwb/IUwbAdapter;
    .local v4, "sessionHandle":Landroid/uwb/SessionHandle;
    invoke-direct/range {v0 .. v5}, Landroid/uwb/RangingSession;-><init>(Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Landroid/uwb/IUwbAdapter;Landroid/uwb/SessionHandle;Ljava/lang/String;)V

    .line 664
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Landroid/uwb/IUwbAdapter;Landroid/uwb/SessionHandle;Ljava/lang/String;)V
    .registers 8
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/uwb/RangingSession$Callback;
    .param p3, "adapter"    # Landroid/uwb/IUwbAdapter;
    .param p4, "sessionHandle"    # Landroid/uwb/SessionHandle;
    .param p5, "chipId"    # Ljava/lang/String;

    .line 670
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Uwb.RangingSession["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 89
    sget-object v0, Landroid/uwb/RangingSession$State;->INIT:Landroid/uwb/RangingSession$State;

    iput-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    .line 671
    sget-object v0, Landroid/uwb/RangingSession$State;->INIT:Landroid/uwb/RangingSession$State;

    iput-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    .line 672
    iput-object p1, p0, Landroid/uwb/RangingSession;->mExecutor:Ljava/util/concurrent/Executor;

    .line 673
    iput-object p2, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    .line 674
    iput-object p3, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    .line 675
    iput-object p4, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    .line 676
    iput-object p5, p0, Landroid/uwb/RangingSession;->mChipId:Ljava/lang/String;

    .line 677
    return-void
.end method

.method private blacklist executeCallback(Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .line 1759
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1761
    .local v0, "identity":J
    :try_start_4
    iget-object v2, p0, Landroid/uwb/RangingSession;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {v2, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_e

    .line 1763
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1764
    nop

    .line 1765
    return-void

    .line 1763
    :catchall_e
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1764
    throw v2
.end method

.method private synthetic blacklist lambda$close$0()V
    .registers 4

    .line 806
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    const/4 v2, 0x1

    invoke-interface {v0, v2, v1}, Landroid/uwb/RangingSession$Callback;->onClosed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onControleeAddFailed$12(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1400
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onControleeAddFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onControleeAdded$11(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1386
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onControleeAdded(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onControleeRemoveFailed$14(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1427
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onControleeRemoveFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onControleeRemoved$13(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1413
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onControleeRemoved(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onControleeRoleChanged$30(I)V
    .registers 3
    .param p1, "deviceRole"    # I

    .line 1651
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onControleeRoleChanged(I)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataReceiveFailed$22(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "reason"    # I
    .param p3, "params"    # Landroid/os/PersistableBundle;

    .line 1537
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2, p3}, Landroid/uwb/RangingSession$Callback;->onDataReceiveFailed(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataReceived$21(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 5
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "params"    # Landroid/os/PersistableBundle;
    .param p3, "data"    # [B

    .line 1523
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2, p3}, Landroid/uwb/RangingSession$Callback;->onDataReceived(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataSendFailed$20(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "reason"    # I
    .param p3, "params"    # Landroid/os/PersistableBundle;

    .line 1509
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2, p3}, Landroid/uwb/RangingSession$Callback;->onDataSendFailed(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataSent$19(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1495
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onDataSent(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataTransferPhaseConfigFailed$24(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1564
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onDataTransferPhaseConfigFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onDataTransferPhaseConfigured$23(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1550
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onDataTransferPhaseConfigured(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onHybridSessionControleeConfigurationFailed$37(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1751
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onHybridSessionControleeConfigurationFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onHybridSessionControleeConfigured$36(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1735
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onHybridSessionControleeConfigured(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onHybridSessionControllerConfigurationFailed$35(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1721
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onHybridSessionControllerConfigurationFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onHybridSessionControllerConfigured$34(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1705
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onHybridSessionControllerConfigured(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onLogicalLinkClosed$27(II)V
    .registers 4
    .param p1, "connectId"    # I
    .param p2, "reason"    # I

    .line 1608
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onLogicalLinkClosed(II)V

    return-void
.end method

.method private synthetic blacklist lambda$onLogicalLinkClosureFailed$28(II)V
    .registers 4
    .param p1, "connectId"    # I
    .param p2, "status"    # I

    .line 1623
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onLogicalLinkClosureFailed(II)V

    return-void
.end method

.method private synthetic blacklist lambda$onLogicalLinkCreated$25(Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 4
    .param p1, "params"    # Landroid/uwb/LogicalLinkCreationParams;
    .param p2, "connectId"    # I

    .line 1578
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onLogicalLinkCreated(Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void
.end method

.method private synthetic blacklist lambda$onLogicalLinkCreationFailed$26(Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 4
    .param p1, "params"    # Landroid/uwb/LogicalLinkCreationParams;
    .param p2, "status"    # I

    .line 1593
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onLogicalLinkCreationFailed(Landroid/uwb/LogicalLinkCreationParams;I)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingClosed$9(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 1360
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onClosed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingOpenFailed$2(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1266
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onOpenFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingOpened$1()V
    .registers 2

    .line 1251
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p0}, Landroid/uwb/RangingSession$Callback;->onOpened(Landroid/uwb/RangingSession;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingPauseFailed$16(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1454
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onPauseFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingPaused$15(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1440
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onPaused(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingReconfigureFailed$6(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1321
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onReconfigureFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingReconfigured$5(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1307
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onReconfigured(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingResult$10(Landroid/uwb/RangingReport;)V
    .registers 3
    .param p1, "report"    # Landroid/uwb/RangingReport;

    .line 1373
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onReportReceived(Landroid/uwb/RangingReport;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingResumeFailed$18(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1481
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onResumeFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingResumed$17(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1467
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onResumed(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingRoundsUpdateDtTagStatus$33(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1691
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onRangingRoundsUpdateDtTagStatus(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingStartFailed$4(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1294
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onStartFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingStarted$3(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 1280
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onStarted(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingStopFailed$8(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1350
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onStopFailed(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRangingStopped$7(ILandroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1336
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1, p2}, Landroid/uwb/RangingSession$Callback;->onStopped(ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onRemoteLogicalLinkRequested$29(Landroid/uwb/LogicalLinkConnectionRequest;)V
    .registers 3
    .param p1, "linkInfo"    # Landroid/uwb/LogicalLinkConnectionRequest;

    .line 1638
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onRemoteLogicalLinkRequested(Landroid/uwb/LogicalLinkConnectionRequest;)V

    return-void
.end method

.method private synthetic blacklist lambda$onServiceConnected$32(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1677
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onServiceConnected(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$onServiceDiscovered$31(Landroid/os/PersistableBundle;)V
    .registers 3
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1664
    iget-object v0, p0, Landroid/uwb/RangingSession;->mCallback:Landroid/uwb/RangingSession$Callback;

    invoke-interface {v0, p1}, Landroid/uwb/RangingSession$Callback;->onServiceDiscovered(Landroid/os/PersistableBundle;)V

    return-void
.end method


# virtual methods
.method public whitelist addControlee(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 833
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-eq v0, v1, :cond_13

    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_d

    goto :goto_13

    .line 834
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 837
    :cond_13
    :goto_13
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addControlee - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    :try_start_2d
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->addControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_34} :catch_36

    .line 842
    nop

    .line 843
    return-void

    .line 840
    :catch_36
    move-exception v0

    .line 841
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist test-api close()V
    .registers 4

    .line 805
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_11

    .line 806
    iget-object v0, p0, Landroid/uwb/RangingSession;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroid/uwb/RangingSession$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda29;-><init>(Landroid/uwb/RangingSession;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 808
    return-void

    .line 811
    :cond_11
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "close - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    :try_start_2b
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1}, Landroid/uwb/IUwbAdapter;->closeRanging(Landroid/uwb/SessionHandle;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_34

    .line 816
    nop

    .line 817
    return-void

    .line 814
    :catch_34
    move-exception v0

    .line 815
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist closeLogicalLink(I)V
    .registers 5
    .param p1, "connectId"    # I

    .line 1194
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1198
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "closeLogicalLink - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1200
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->closeLogicalLink(Landroid/uwb/SessionHandle;I)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 1203
    nop

    .line 1204
    return-void

    .line 1201
    :catch_29
    move-exception v0

    .line 1202
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1195
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ranging session is not open"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist createLogicalLink(Landroid/uwb/LogicalLinkCreationParams;)V
    .registers 5
    .param p1, "params"    # Landroid/uwb/LogicalLinkCreationParams;

    .line 1165
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1169
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createLogicalLink - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1171
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->createLogicalLink(Landroid/uwb/SessionHandle;Landroid/uwb/LogicalLinkCreationParams;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 1174
    nop

    .line 1175
    return-void

    .line 1172
    :catch_29
    move-exception v0

    .line 1173
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1166
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ranging session is not open"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getLogicalLinkCreationParams(I)Landroid/uwb/LogicalLinkConnectionParams;
    .registers 5
    .param p1, "connectId"    # I

    .line 1229
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1232
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLogicalLinkCreationParams - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1234
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->getLogicalLinkCreationParams(Landroid/uwb/SessionHandle;I)Landroid/uwb/LogicalLinkConnectionParams;

    move-result-object v0
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_28} :catch_29

    return-object v0

    .line 1235
    :catch_29
    move-exception v0

    .line 1236
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1230
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ranging session is not open"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist isOpen()Z
    .registers 3

    .line 683
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    if-eq v0, v1, :cond_f

    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method public blacklist onControleeAddFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1394
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1399
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1394
    if-nez v0, :cond_e

    .line 1395
    const-string v0, "onControleeAddFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1396
    return-void

    .line 1399
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onControleeAddFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1400
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda20;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1401
    return-void
.end method

.method public blacklist onControleeAdded(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1380
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1385
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1380
    if-nez v0, :cond_e

    .line 1381
    const-string v0, "onControleeAdded invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1382
    return-void

    .line 1385
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onControleeAdded - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1386
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda23;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1387
    return-void
.end method

.method public blacklist onControleeRemoveFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1421
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1426
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1421
    if-nez v0, :cond_e

    .line 1422
    const-string v0, "onControleeRemoveFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1423
    return-void

    .line 1426
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onControleeRemoveFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1427
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda3;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1428
    return-void
.end method

.method public blacklist onControleeRemoved(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1407
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1412
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1407
    if-nez v0, :cond_e

    .line 1408
    const-string v0, "onControleeRemoved invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1409
    return-void

    .line 1412
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onControleeRemoved - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda6;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1414
    return-void
.end method

.method public blacklist onControleeRoleChanged(I)V
    .registers 5
    .param p1, "deviceRole"    # I

    .line 1645
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1650
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1645
    if-nez v0, :cond_e

    .line 1646
    const-string v0, "onControleeRoleChanged invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1647
    return-void

    .line 1650
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onControleeRoleChanged - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1651
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda8;-><init>(Landroid/uwb/RangingSession;I)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1652
    return-void
.end method

.method public blacklist onDataReceiveFailed(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 7
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "reason"    # I
    .param p3, "params"    # Landroid/os/PersistableBundle;

    .line 1531
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1536
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1531
    if-nez v0, :cond_e

    .line 1532
    const-string v0, "onDataReceiveFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1533
    return-void

    .line 1536
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataReceiveFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1537
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda15;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1538
    return-void
.end method

.method public blacklist onDataReceived(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 7
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "params"    # Landroid/os/PersistableBundle;
    .param p3, "data"    # [B

    .line 1517
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1522
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1517
    if-nez v0, :cond_e

    .line 1518
    const-string v0, "onDataReceived invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1519
    return-void

    .line 1522
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataReceived - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1523
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda5;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1524
    return-void
.end method

.method public blacklist onDataSendFailed(Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    .registers 7
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "reason"    # I
    .param p3, "params"    # Landroid/os/PersistableBundle;

    .line 1503
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1508
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1503
    if-nez v0, :cond_e

    .line 1504
    const-string v0, "onDataSendFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1505
    return-void

    .line 1508
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataSendFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1509
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda16;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1510
    return-void
.end method

.method public blacklist onDataSent(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1489
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1494
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1489
    if-nez v0, :cond_e

    .line 1490
    const-string v0, "onDataSent invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    return-void

    .line 1494
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataSent - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1495
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda4;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1496
    return-void
.end method

.method public blacklist onDataTransferPhaseConfigFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1558
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1563
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1558
    if-nez v0, :cond_e

    .line 1559
    const-string v0, "onDataTransferPhaseConfigFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1560
    return-void

    .line 1563
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataTransferPhaseConfigFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1564
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda12;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1565
    return-void
.end method

.method public blacklist onDataTransferPhaseConfigured(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1544
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1549
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1544
    if-nez v0, :cond_e

    .line 1545
    const-string v0, "onDataTransferPhaseConfigured invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1546
    return-void

    .line 1549
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataTransferPhaseConfigured - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda11;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1551
    return-void
.end method

.method public blacklist onHybridSessionControleeConfigurationFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1743
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1749
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1743
    if-nez v0, :cond_e

    .line 1744
    const-string v0, "onHybridSessionControleeConfigurationFailed invoked for non-opensession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1746
    return-void

    .line 1749
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onHybridSessionControleeConfigurationFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1751
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda32;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1753
    return-void
.end method

.method public blacklist onHybridSessionControleeConfigured(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1729
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1734
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1729
    if-nez v0, :cond_e

    .line 1730
    const-string v0, "onHybridSessionControleeConfigured invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1731
    return-void

    .line 1734
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onHybridSessionControleeConfigured - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1735
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1736
    return-void
.end method

.method public blacklist onHybridSessionControllerConfigurationFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1713
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1719
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1713
    if-nez v0, :cond_e

    .line 1714
    const-string v0, "onHybridSessionControllerConfigurationFailed invoked for non-opensession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1716
    return-void

    .line 1719
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onHybridSessionControllerConfigurationFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1721
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda14;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1723
    return-void
.end method

.method public blacklist onHybridSessionControllerConfigured(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1699
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1704
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1699
    if-nez v0, :cond_e

    .line 1700
    const-string v0, "onHybridSessionControllerConfigured invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1701
    return-void

    .line 1704
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onHybridSessionControllerConfigured - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1705
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda22;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1706
    return-void
.end method

.method public blacklist onLogicalLinkClosed(II)V
    .registers 6
    .param p1, "connectId"    # I
    .param p2, "reason"    # I

    .line 1601
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1606
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1601
    if-nez v0, :cond_e

    .line 1602
    const-string v0, "onLogicalLinkClosed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1603
    return-void

    .line 1606
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLogicalLinkClosed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    invoke-static {}, Lcom/android/x/uwb/com/android/uwb/flags/Flags;->uwbFira3025q4()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1608
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda31;-><init>(Landroid/uwb/RangingSession;II)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1610
    :cond_34
    return-void
.end method

.method public blacklist onLogicalLinkClosureFailed(II)V
    .registers 6
    .param p1, "connectId"    # I
    .param p2, "status"    # I

    .line 1616
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1621
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1616
    if-nez v0, :cond_e

    .line 1617
    const-string v0, "onLogicalLinkClosureFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1618
    return-void

    .line 1621
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLogicalLinkClosureFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    invoke-static {}, Lcom/android/x/uwb/com/android/uwb/flags/Flags;->uwbFira3025q4()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1623
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda7;-><init>(Landroid/uwb/RangingSession;II)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1625
    :cond_34
    return-void
.end method

.method public blacklist onLogicalLinkCreated(Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 6
    .param p1, "params"    # Landroid/uwb/LogicalLinkCreationParams;
    .param p2, "connectId"    # I

    .line 1571
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1576
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1571
    if-nez v0, :cond_e

    .line 1572
    const-string v0, "onLogicalLinkCreated invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1573
    return-void

    .line 1576
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLogicalLinkCreated - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1577
    invoke-static {}, Lcom/android/x/uwb/com/android/uwb/flags/Flags;->uwbFira3025q4()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1578
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda17;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1580
    :cond_34
    return-void
.end method

.method public blacklist onLogicalLinkCreationFailed(Landroid/uwb/LogicalLinkCreationParams;I)V
    .registers 6
    .param p1, "params"    # Landroid/uwb/LogicalLinkCreationParams;
    .param p2, "status"    # I

    .line 1586
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1591
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1586
    if-nez v0, :cond_e

    .line 1587
    const-string v0, "onLogicalLinkCreationFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1588
    return-void

    .line 1591
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLogicalLinkCreationFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1592
    invoke-static {}, Lcom/android/x/uwb/com/android/uwb/flags/Flags;->uwbFira3025q4()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1593
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda30;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkCreationParams;I)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1595
    :cond_34
    return-void
.end method

.method public blacklist onRangingClosed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "parameters"    # Landroid/os/PersistableBundle;

    .line 1358
    sget-object v0, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    iput-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    .line 1359
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRangingClosed - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1360
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda1;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1361
    return-void
.end method

.method public blacklist onRangingOpenFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1259
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1264
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1259
    if-ne v0, v1, :cond_e

    .line 1260
    const-string v0, "onRangingOpenFailed invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1261
    return-void

    .line 1264
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingOpenFailed - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1265
    sget-object v0, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    iput-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    .line 1266
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda10;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1267
    return-void
.end method

.method public blacklist onRangingOpened()V
    .registers 4

    .line 1244
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1249
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1244
    if-ne v0, v1, :cond_e

    .line 1245
    const-string v0, "onRangingOpened invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1246
    return-void

    .line 1249
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingOpened - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1250
    sget-object v0, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    iput-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    .line 1251
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda25;-><init>(Landroid/uwb/RangingSession;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1252
    return-void
.end method

.method public blacklist onRangingPauseFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1448
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1453
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1448
    if-nez v0, :cond_e

    .line 1449
    const-string v0, "onRangingPauseFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1450
    return-void

    .line 1453
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRangingPauseFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1454
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda26;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1455
    return-void
.end method

.method public blacklist onRangingPaused(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1434
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1439
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1434
    if-nez v0, :cond_e

    .line 1435
    const-string v0, "onRangingPaused invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1436
    return-void

    .line 1439
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRangingPaused - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1440
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda34;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1441
    return-void
.end method

.method public blacklist onRangingReconfigureFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1315
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1320
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1315
    if-ne v0, v1, :cond_e

    .line 1316
    const-string v0, "onRangingReconfigureFailed invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1317
    return-void

    .line 1320
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingReconfigureFailed - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda2;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1322
    return-void
.end method

.method public blacklist onRangingReconfigured(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1301
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1306
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1301
    if-ne v0, v1, :cond_e

    .line 1302
    const-string v0, "onRangingReconfigured invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1303
    return-void

    .line 1306
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingReconfigured - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1307
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda37;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1308
    return-void
.end method

.method public blacklist onRangingResult(Landroid/uwb/RangingReport;)V
    .registers 5
    .param p1, "report"    # Landroid/uwb/RangingReport;

    .line 1367
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1372
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1367
    if-nez v0, :cond_e

    .line 1368
    const-string v0, "onRangingResult invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1369
    return-void

    .line 1372
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRangingResult - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1373
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda18;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/RangingReport;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1374
    return-void
.end method

.method public blacklist onRangingResumeFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1475
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1480
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1475
    if-nez v0, :cond_e

    .line 1476
    const-string v0, "onRangingResumeFailed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1477
    return-void

    .line 1480
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRangingResumeFailed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda28;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1482
    return-void
.end method

.method public blacklist onRangingResumed(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1461
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1466
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1461
    if-nez v0, :cond_e

    .line 1462
    const-string v0, "onRangingResumed invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1463
    return-void

    .line 1466
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRangingResumed - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1467
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda9;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1468
    return-void
.end method

.method public blacklist onRangingRoundsUpdateDtTagStatus(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1684
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1689
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1684
    if-nez v0, :cond_e

    .line 1685
    const-string v0, "onDlTDoARangingRoundsUpdateStatus invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1686
    return-void

    .line 1689
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDlTDoARangingRoundsUpdateStatus - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1690
    invoke-static {}, Lcom/android/x/uwb/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1691
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda35;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1693
    :cond_34
    return-void
.end method

.method public blacklist onRangingStartFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1288
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1293
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1288
    if-ne v0, v1, :cond_e

    .line 1289
    const-string v0, "onRangingStartFailed invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1290
    return-void

    .line 1293
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingStartFailed - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1294
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda13;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1295
    return-void
.end method

.method public blacklist onRangingStarted(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 1273
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1278
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1273
    if-ne v0, v1, :cond_e

    .line 1274
    const-string v0, "onRangingStarted invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1275
    return-void

    .line 1278
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingStarted - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1279
    sget-object v0, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    iput-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    .line 1280
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda33;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1281
    return-void
.end method

.method public blacklist onRangingStopFailed(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1344
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1349
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1344
    if-ne v0, v1, :cond_e

    .line 1345
    const-string v0, "onRangingStopFailed invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1346
    return-void

    .line 1349
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingStopFailed - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1350
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda27;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1351
    return-void
.end method

.method public blacklist onRangingStopped(ILandroid/os/PersistableBundle;)V
    .registers 6
    .param p1, "reason"    # I
    .param p2, "params"    # Landroid/os/PersistableBundle;

    .line 1329
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->CLOSED:Landroid/uwb/RangingSession$State;

    .line 1334
    iget-object v2, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1329
    if-ne v0, v1, :cond_e

    .line 1330
    const-string v0, "onRangingStopped invoked for a closed session"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1331
    return-void

    .line 1334
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRangingStopped - sessionHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1335
    sget-object v0, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    iput-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    .line 1336
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0, p1, p2}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda19;-><init>(Landroid/uwb/RangingSession;ILandroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1337
    return-void
.end method

.method public blacklist onRemoteLogicalLinkRequested(Landroid/uwb/LogicalLinkConnectionRequest;)V
    .registers 5
    .param p1, "linkInfo"    # Landroid/uwb/LogicalLinkConnectionRequest;

    .line 1631
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1636
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1631
    if-nez v0, :cond_e

    .line 1632
    const-string v0, "onRemoteLogicalLinkRequested invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1633
    return-void

    .line 1636
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRemoteLogicalLinkRequested - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1637
    invoke-static {}, Lcom/android/x/uwb/com/android/uwb/flags/Flags;->uwbFira3025q4()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1638
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda36;-><init>(Landroid/uwb/RangingSession;Landroid/uwb/LogicalLinkConnectionRequest;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1640
    :cond_34
    return-void
.end method

.method public blacklist onServiceConnected(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1671
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1676
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1671
    if-nez v0, :cond_e

    .line 1672
    const-string v0, "onServiceConnected invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1673
    return-void

    .line 1676
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceConnected - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1677
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda24;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1678
    return-void
.end method

.method public blacklist onServiceDiscovered(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1658
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    .line 1663
    iget-object v1, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    .line 1658
    if-nez v0, :cond_e

    .line 1659
    const-string v0, "onServiceDiscovered invoked for non-open session"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1660
    return-void

    .line 1663
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceDiscovered - sessionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1664
    new-instance v0, Landroid/uwb/RangingSession$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, p1}, Landroid/uwb/RangingSession$$ExternalSyntheticLambda21;-><init>(Landroid/uwb/RangingSession;Landroid/os/PersistableBundle;)V

    invoke-direct {p0, v0}, Landroid/uwb/RangingSession;->executeCallback(Ljava/lang/Runnable;)V

    .line 1665
    return-void
.end method

.method public whitelist pause(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 893
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_2f

    .line 897
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pause - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->pause(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 902
    nop

    .line 903
    return-void

    .line 900
    :catch_29
    move-exception v0

    .line 901
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 894
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public whitelist queryLogicalLinkMaxDataSizeBytes(I)I
    .registers 5
    .param p1, "connectId"    # I

    .line 1078
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1082
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "QueryLogicalLinkMaxDataSizeBytes using connectId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1084
    :try_start_1e
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->queryLogicalLinkMaxDataSizeBytes(Landroid/uwb/SessionHandle;I)I

    move-result v0
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_26} :catch_27

    return v0

    .line 1085
    :catch_27
    move-exception v0

    .line 1086
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1079
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ranging session is not open"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist queryMaxDataSizeBytes()I
    .registers 4

    .line 1054
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1058
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "QueryMaxDataSizeBytes - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1060
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1}, Landroid/uwb/IUwbAdapter;->queryMaxDataSizeBytes(Landroid/uwb/SessionHandle;)I

    move-result v0
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_28} :catch_29

    return v0

    .line 1061
    :catch_29
    move-exception v0

    .line 1062
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1055
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ranging session is not open"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist reconfigure(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 739
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-eq v0, v1, :cond_13

    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_d

    goto :goto_13

    .line 740
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 743
    :cond_13
    :goto_13
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reconfigure - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    :try_start_2d
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->reconfigureRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_34} :catch_36

    .line 748
    nop

    .line 749
    return-void

    .line 746
    :catch_36
    move-exception v0

    .line 747
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist removeControlee(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 859
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-eq v0, v1, :cond_13

    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_d

    goto :goto_13

    .line 860
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 863
    :cond_13
    :goto_13
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeControlee - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    :try_start_2d
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->removeControlee(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_34} :catch_36

    .line 868
    nop

    .line 869
    return-void

    .line 866
    :catch_36
    move-exception v0

    .line 867
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist resume(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 922
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_2f

    .line 926
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resume - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 928
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->resume(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 931
    nop

    .line 932
    return-void

    .line 929
    :catch_29
    move-exception v0

    .line 930
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 923
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public whitelist sendData(Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    .registers 7
    .param p1, "remoteDeviceAddress"    # Landroid/uwb/UwbAddress;
    .param p2, "params"    # Landroid/os/PersistableBundle;
    .param p3, "data"    # [B

    .line 980
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_2f

    .line 984
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendData - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1, p2, p3}, Landroid/uwb/IUwbAdapter;->sendData(Landroid/uwb/SessionHandle;Landroid/uwb/UwbAddress;Landroid/os/PersistableBundle;[B)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 989
    nop

    .line 990
    return-void

    .line 987
    :catch_29
    move-exception v0

    .line 988
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 981
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public whitelist setDataTransferPhaseConfig(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1009
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1013
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDataTransferPhaseConfig - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1015
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->setDataTransferPhaseConfig(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 1018
    nop

    .line 1019
    return-void

    .line 1016
    :catch_29
    move-exception v0

    .line 1017
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1010
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public whitelist setHybridSessionControleeConfiguration(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1136
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1140
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setHybridSessionControleeConfiguration - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1142
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->setHybridSessionControleeConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 1145
    nop

    .line 1146
    return-void

    .line 1143
    :catch_29
    move-exception v0

    .line 1144
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1137
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ranging session is not open"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setHybridSessionControllerConfiguration(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1107
    invoke-virtual {p0}, Landroid/uwb/RangingSession;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1111
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setHybridSessionControllerConfiguration - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->setHybridSessionControllerConfiguration(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 1116
    nop

    .line 1117
    return-void

    .line 1114
    :catch_29
    move-exception v0

    .line 1115
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1108
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Ranging session is not open"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist start(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 713
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_2f

    .line 717
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "start - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 722
    nop

    .line 723
    return-void

    .line 720
    :catch_29
    move-exception v0

    .line 721
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 714
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public whitelist stop()V
    .registers 4

    .line 772
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_2f

    .line 776
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stop - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    :try_start_20
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1}, Landroid/uwb/IUwbAdapter;->stopRanging(Landroid/uwb/SessionHandle;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_27} :catch_29

    .line 781
    nop

    .line 782
    return-void

    .line 779
    :catch_29
    move-exception v0

    .line 780
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 773
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public whitelist updatePose(Landroid/os/PersistableBundle;)V
    .registers 4
    .param p1, "parameters"    # Landroid/os/PersistableBundle;

    .line 1776
    :try_start_0
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->updatePose(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_9

    .line 1779
    nop

    .line 1780
    return-void

    .line 1777
    :catch_9
    move-exception v0

    .line 1778
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist updateRangingRoundsDtTag(Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "params"    # Landroid/os/PersistableBundle;

    .line 1032
    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->ACTIVE:Landroid/uwb/RangingSession$State;

    if-eq v0, v1, :cond_13

    iget-object v0, p0, Landroid/uwb/RangingSession;->mState:Landroid/uwb/RangingSession$State;

    sget-object v1, Landroid/uwb/RangingSession$State;->IDLE:Landroid/uwb/RangingSession$State;

    if-ne v0, v1, :cond_d

    goto :goto_13

    .line 1033
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 1036
    :cond_13
    :goto_13
    iget-object v0, p0, Landroid/uwb/RangingSession;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRangingRoundsUpdateDtTag - sessionHandle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1038
    :try_start_2d
    iget-object v0, p0, Landroid/uwb/RangingSession;->mAdapter:Landroid/uwb/IUwbAdapter;

    iget-object v1, p0, Landroid/uwb/RangingSession;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-interface {v0, v1, p1}, Landroid/uwb/IUwbAdapter;->updateRangingRoundsDtTag(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_34} :catch_36

    .line 1041
    nop

    .line 1042
    return-void

    .line 1039
    :catch_36
    move-exception v0

    .line 1040
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
