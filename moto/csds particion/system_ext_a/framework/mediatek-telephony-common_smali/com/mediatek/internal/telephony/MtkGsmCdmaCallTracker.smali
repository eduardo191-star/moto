.class public Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
.super Lcom/android/internal/telephony/GsmCdmaCallTracker;
.source "MtkGsmCdmaCallTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;,
        Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;
    }
.end annotation


# static fields
.field protected static final blacklist EVENT_CALL_ADDITIONAL_INFO:I = 0x3ee

.field protected static final blacklist EVENT_CDMA_CALL_ACCEPTED:I = 0x3ec

.field protected static final blacklist EVENT_DIAL_CALL_RESULT:I = 0x3ea

.field protected static final blacklist EVENT_ECONF_SRVCC_INDICATION:I = 0x3ed

.field protected static final blacklist EVENT_INCOMING_CALL_INDICATION:I = 0x3e8

.field protected static final blacklist EVENT_MTK_BASE:I = 0x3e8

.field protected static final blacklist EVENT_RADIO_OFF_OR_NOT_AVAILABLE:I = 0x3e9

.field private static final blacklist IGNORE_DUPLICATE_WAITING_CALL_INTERVAL_MILLISECONDS:I = 0x7d0

.field private static final blacklist MIN_CONNECTIONS_IN_CDMA_CONFERENCE:I = 0x2

.field private static final blacklist MT_CALL_RQ:I = 0x4

.field private static final blacklist PROP_LOG_TAG:Ljava/lang/String; = "GsmCdmaCallTkr"


# instance fields
.field private blacklist mEconfSrvccConnectionIds:[I

.field private blacklist mHasPendingCheckAndEnableData:Z

.field blacklist mHasPendingSwapRequest:Z

.field private blacklist mHasPendingUpdatePhoneType:Z

.field public blacklist mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

.field protected blacklist mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

.field private blacklist mImsConfParticipants:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/Connection;",
            ">;"
        }
    .end annotation
.end field

.field public blacklist mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

.field protected blacklist mNeedWaitImsEConfSrvcc:Z

.field private blacklist mPhoneType:I

.field blacklist mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

.field blacklist mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

.field blacklist mWaitPollAfterHangupPendingMO:Z


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 6
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 312
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/GsmCdmaCallTracker;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 94
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 123
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingSwapRequest:Z

    .line 124
    new-instance v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;-><init>(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    .line 125
    new-instance v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;-><init>(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    .line 129
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitPollAfterHangupPendingMO:Z

    .line 135
    iput v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhoneType:I

    .line 140
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingUpdatePhoneType:Z

    .line 144
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingCheckAndEnableData:Z

    .line 152
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mNeedWaitImsEConfSrvcc:Z

    .line 157
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    .line 158
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfParticipants:Ljava/util/ArrayList;

    .line 161
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    .line 314
    new-instance v1, Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/GsmCdmaCall;-><init>(Lcom/android/internal/telephony/GsmCdmaCallTracker;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 316
    new-instance v1, Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/GsmCdmaCall;-><init>(Lcom/android/internal/telephony/GsmCdmaCallTracker;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 317
    new-instance v1, Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/GsmCdmaCall;-><init>(Lcom/android/internal/telephony/GsmCdmaCallTracker;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 319
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 321
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x3e8

    invoke-virtual {v1, p0, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->setOnIncomingCallIndication(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 322
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x3ee

    invoke-virtual {v1, p0, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForCallAdditionalInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 324
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x3e9

    invoke-virtual {v1, p0, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForOffOrNotAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 327
    new-instance v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    invoke-virtual {p1}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;-><init>(Landroid/content/Context;Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    .line 331
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x3ed

    invoke-virtual {v1, p0, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForEconfSrvcc(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 332
    return-void
.end method

.method private blacklist handleCallAccepted()V
    .registers 5

    .line 567
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v0

    .line 568
    .local v0, "connections":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 569
    .local v1, "count":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCallAccepted, fgcall count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "GsmCdmaCallTkr"

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    const/4 v2, 0x1

    if-ne v1, v2, :cond_3c

    .line 571
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 572
    .local v2, "c":Lcom/android/internal/telephony/GsmCdmaConnection;
    instance-of v3, v2, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    if-eqz v3, :cond_3c

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    instance-of v3, v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    if-eqz v3, :cond_3c

    .line 574
    move-object v3, v2

    check-cast v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->onCdmaCallAccepted()Z

    .line 577
    .end local v2    # "c":Lcom/android/internal/telephony/GsmCdmaConnection;
    :cond_3c
    return-void
.end method

.method private blacklist noAnyCallFromModemExist(Landroid/os/AsyncResult;)Z
    .registers 4
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 501
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_9

    .line 502
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .local v0, "polledCalls":Ljava/util/List;
    goto :goto_e

    .line 506
    .end local v0    # "polledCalls":Ljava/util/List;
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 509
    .restart local v0    # "polledCalls":Ljava/util/List;
    :goto_e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_16

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    return v1
.end method

.method private declared-synchronized blacklist restoreConferenceParticipantAddress()Z
    .registers 11

    monitor-enter p0

    .line 650
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 651
    const-string v0, "GsmCdmaCallTkr"

    const-string v2, "SRVCC: restoreConferenceParticipantAddress():ignore because mEconfSrvccConnectionIds is empty"

    invoke-static {v0, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_9a

    .line 653
    monitor-exit p0

    return v1

    .line 656
    .end local p0    # "this":Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
    :cond_f
    const/4 v0, 0x0

    .line 659
    .local v0, "finishRestore":Z
    :try_start_10
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    aget v1, v2, v1

    .line 660
    .local v1, "numOfParticipants":I
    const/4 v2, 0x1

    .local v2, "index":I
    :goto_15
    if-gt v2, v1, :cond_98

    .line 662
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    aget v3, v3, v2

    .line 663
    .local v3, "participantCallId":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    add-int/lit8 v5, v3, -0x1

    aget-object v4, v4, v5

    .line 665
    .local v4, "participantConnection":Lcom/android/internal/telephony/GsmCdmaConnection;
    if-eqz v4, :cond_94

    .line 666
    const-string v5, "GsmCdmaCallTkr"

    const-string v6, "SRVCC: found conference connections!"

    invoke-static {v5, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    const/4 v5, 0x0

    .line 669
    .local v5, "hostConnection":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    iget-object v6, v4, Lcom/android/internal/telephony/GsmCdmaConnection;->mOrigConnection:Lcom/android/internal/telephony/Connection;

    instance-of v6, v6, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    if-eqz v6, :cond_7b

    .line 670
    iget-object v6, v4, Lcom/android/internal/telephony/GsmCdmaConnection;->mOrigConnection:Lcom/android/internal/telephony/Connection;

    check-cast v6, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    move-object v5, v6

    .line 677
    if-nez v5, :cond_51

    .line 678
    const-string v6, "GsmCdmaCallTkr"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SRVCC: no host, ignore connection: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    goto :goto_94

    .line 683
    :cond_51
    add-int/lit8 v6, v2, -0x1

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getConferenceParticipantAddress(I)Ljava/lang/String;

    move-result-object v6

    .line 684
    .local v6, "address":Ljava/lang/String;
    instance-of v7, v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    if-eqz v7, :cond_61

    .line 685
    move-object v7, v4

    check-cast v7, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    .line 686
    invoke-virtual {v7, v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->updateConferenceParticipantAddress(Ljava/lang/String;)V

    .line 688
    :cond_61
    const/4 v0, 0x1

    .line 690
    const-string v7, "GsmCdmaCallTkr"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SRVCC: restore Connection="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_94

    .line 672
    .end local v6    # "address":Ljava/lang/String;
    :cond_7b
    const-string v6, "GsmCdmaCallTkr"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SRVCC: host is abnormal, ignore connection: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_93
    .catchall {:try_start_10 .. :try_end_93} :catchall_9a

    .line 674
    nop

    .line 660
    .end local v3    # "participantCallId":I
    .end local v4    # "participantConnection":Lcom/android/internal/telephony/GsmCdmaConnection;
    .end local v5    # "hostConnection":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    :cond_94
    :goto_94
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_15

    .line 694
    .end local v2    # "index":I
    :cond_98
    monitor-exit p0

    return v0

    .line 649
    .end local v0    # "finishRestore":Z
    .end local v1    # "numOfParticipants":I
    :catchall_9a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private blacklist resumeBackgroundAfterDialFailed()V
    .registers 5

    .line 531
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 533
    .local v0, "connCopy":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/telephony/Connection;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .local v2, "s":I
    :goto_f
    if-ge v1, v2, :cond_1d

    .line 534
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    .line 536
    .local v3, "conn":Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->resumeHoldAfterDialFailed()V

    .line 533
    .end local v3    # "conn":Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 538
    .end local v1    # "i":I
    .end local v2    # "s":I
    :cond_1d
    return-void
.end method

.method private blacklist shouldNotifyWaitingCall(Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;)Z
    .registers 13
    .param p1, "cw"    # Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;

    .line 582
    iget-object v0, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->number:Ljava/lang/String;

    .line 583
    .local v0, "address":Ljava/lang/String;
    const-string v1, "shouldNotifyWaitingCall"

    const-string v2, "GsmCdmaCallTkr"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    const/4 v1, 0x1

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5f

    .line 585
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 586
    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaCall;->getLatestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 587
    .local v3, "lastRingConn":Lcom/android/internal/telephony/GsmCdmaConnection;
    const/4 v4, 0x0

    const-string v5, "handleCallWaitingInfo, skip duplicate waiting call!"

    if-eqz v3, :cond_38

    .line 588
    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaConnection;->getAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2d

    .line 589
    invoke-static {v2, v5}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    return v4

    .line 592
    :cond_2d
    const-string v6, "handleCallWaitingInfo, remove older waiting call!"

    invoke-static {v2, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    invoke-virtual {v3, v1}, Lcom/android/internal/telephony/GsmCdmaConnection;->onDisconnect(I)Z

    .line 594
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->clearDisconnected()V

    .line 598
    :cond_38
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 599
    invoke-virtual {v6}, Lcom/android/internal/telephony/GsmCdmaCall;->getLatestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v6

    check-cast v6, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 600
    .local v6, "lastActiveConn":Lcom/android/internal/telephony/GsmCdmaConnection;
    if-eqz v6, :cond_5f

    invoke-virtual {v6}, Lcom/android/internal/telephony/GsmCdmaConnection;->getAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5f

    .line 601
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6}, Lcom/android/internal/telephony/GsmCdmaConnection;->getConnectTime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x7d0

    cmp-long v7, v7, v9

    if-gez v7, :cond_5f

    .line 603
    invoke-static {v2, v5}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    return v4

    .line 607
    .end local v3    # "lastRingConn":Lcom/android/internal/telephony/GsmCdmaConnection;
    .end local v6    # "lastActiveConn":Lcom/android/internal/telephony/GsmCdmaConnection;
    :cond_5f
    return v1
.end method


# virtual methods
.method public blacklist checkForDialIssues(Z)V
    .registers 6
    .param p1, "isEmergencyCall"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 514
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->checkForDialIssues(Z)V

    .line 516
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHangupPendingMO:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitPollAfterHangupPendingMO:Z

    if-eqz v0, :cond_10

    goto :goto_11

    .line 525
    :cond_10
    return-void

    .line 517
    :cond_11
    :goto_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Check pendingMO operations before dial ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 518
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    const-string v2, "t,"

    const-string v3, "f,"

    if-eqz v1, :cond_26

    move-object v1, v2

    goto :goto_27

    :cond_26
    move-object v1, v3

    :goto_27
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 519
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHangupPendingMO:Z

    if-eqz v1, :cond_30

    goto :goto_31

    :cond_30
    move-object v2, v3

    :goto_31
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 520
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitPollAfterHangupPendingMO:Z

    if-eqz v1, :cond_3c

    const-string v1, "t"

    goto :goto_3e

    :cond_3c
    const-string v1, "f"

    :goto_3e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 517
    const-string v1, "GsmCdmaCallTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 522
    new-instance v0, Lcom/android/internal/telephony/CallStateException;

    const/4 v1, 0x3

    const-string v2, "A call is already dialing.."

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/CallStateException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method public blacklist getHandoverConnectionSize()I
    .registers 2

    .line 717
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHandoverConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method protected blacklist getHoConnection(Lcom/android/internal/telephony/DriverCall;)Lcom/android/internal/telephony/Connection;
    .registers 7
    .param p1, "dc"    # Lcom/android/internal/telephony/DriverCall;

    .line 613
    if-nez p1, :cond_4

    .line 614
    const/4 v0, 0x0

    return-object v0

    .line 621
    :cond_4
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    if-eqz v0, :cond_62

    if-eqz p1, :cond_62

    .line 622
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 623
    .local v0, "numOfParticipants":I
    const/4 v1, 0x1

    .local v1, "index":I
    :goto_10
    if-gt v1, v0, :cond_62

    .line 624
    iget v2, p1, Lcom/android/internal/telephony/DriverCall;->index:I

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    aget v3, v3, v1

    if-ne v2, v3, :cond_5f

    .line 625
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SRVCC: getHoConnection for call-id:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/android/internal/telephony/DriverCall;->index:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " in a conference is found!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "GsmCdmaCallTkr"

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    if-nez v2, :cond_44

    .line 628
    const-string v2, "SRVCC: but mImsConfHostConnection is null, try to find by callState"

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    goto :goto_62

    .line 633
    :cond_44
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SRVCC: ret= "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 634
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    return-object v2

    .line 623
    :cond_5f
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 639
    .end local v0    # "numOfParticipants":I
    .end local v1    # "index":I
    :cond_62
    :goto_62
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->getHoConnection(Lcom/android/internal/telephony/DriverCall;)Lcom/android/internal/telephony/Connection;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist handleCallWaitingInfo(Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;)V
    .registers 7
    .param p1, "cw"    # Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;

    .line 544
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->shouldNotifyWaitingCall(Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 545
    return-void

    .line 553
    :cond_7
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_3b

    .line 554
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/Connection;

    .line 555
    .local v2, "c":Lcom/android/internal/telephony/Connection;
    iget-object v3, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->number:Ljava/lang/String;

    if-eqz v3, :cond_3a

    iget-object v3, p1, Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;->number:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 556
    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/Connection;->onDisconnect(I)Z

    .line 557
    goto :goto_3b

    .line 559
    .end local v2    # "c":Lcom/android/internal/telephony/Connection;
    :cond_3a
    goto :goto_1a

    .line 562
    :cond_3b
    :goto_3b
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->handleCallWaitingInfo(Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;)V

    .line 563
    return-void
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 398
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->LogerMessage(I)V

    .line 401
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "GsmCdmaCallTkr"

    packed-switch v0, :pswitch_data_82

    .line 454
    :pswitch_e
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->handleMessage(Landroid/os/Message;)V

    goto :goto_80

    .line 407
    :pswitch_12
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->handleCallAdditionalInfo(Landroid/os/AsyncResult;)V

    .line 408
    goto :goto_80

    .line 442
    :pswitch_1c
    const-string v0, "Receives EVENT_ECONF_SRVCC_INDICATION"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 443
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hasParsingCEPCapability()Z

    move-result v0

    if-nez v0, :cond_80

    .line 444
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 445
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    .line 448
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mNeedWaitImsEConfSrvcc:Z

    .line 449
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->pollCallsWhenSafe()V

    goto :goto_80

    .line 433
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_38
    const-string v0, "Receives EVENT_CDMA_CALL_ACCEPTED"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 435
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_80

    .line 436
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->handleCallAccepted()V

    goto :goto_80

    .line 424
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_49
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 425
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    iget-object v2, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v2, :cond_56

    .line 426
    const-string v2, "dial call failed!!"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    :cond_56
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->operationComplete()V

    .line 429
    goto :goto_80

    .line 412
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_5a
    const-string v0, "Receives EVENT_RADIO_OFF_OR_NOT_AVAILABLE"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingCallInEcm:Z

    if-nez v0, :cond_80

    .line 417
    new-instance v0, Landroid/os/AsyncResult;

    new-instance v1, Lcom/android/internal/telephony/CommandException;

    sget-object v2, Lcom/android/internal/telephony/CommandException$Error;->RADIO_NOT_AVAILABLE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->handlePollCalls(Landroid/os/AsyncResult;)V

    .line 419
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mLastRelevantPoll:Landroid/os/Message;

    goto :goto_80

    .line 404
    :pswitch_76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->CallIndicationProcess(Landroid/os/AsyncResult;)V

    .line 405
    nop

    .line 456
    :cond_80
    :goto_80
    return-void

    nop

    :pswitch_data_82
    .packed-switch 0x3e8
        :pswitch_76
        :pswitch_5a
        :pswitch_49
        :pswitch_e
        :pswitch_38
        :pswitch_1c
        :pswitch_12
    .end packed-switch
.end method

.method public blacklist hangupAll()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 465
    const-string v0, "GsmCdmaCallTkr"

    const-string v1, "hangupAll"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->obtainCompleteMessage()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->hangupAll(Landroid/os/Message;)V

    .line 468
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->isIdle()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 469
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->onHangupLocal()V

    .line 471
    :cond_1d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->isIdle()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 472
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->onHangupLocal()V

    .line 474
    :cond_2a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->isIdle()Z

    move-result v0

    if-nez v0, :cond_37

    .line 475
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->onHangupLocal()V

    .line 477
    :cond_37
    return-void
.end method

.method blacklist hasParsingCEPCapability()Z
    .registers 5

    .line 698
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 700
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v1

    .line 701
    .local v1, "mccmnc":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hasParsingCEPCapability - mccmnc = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 706
    const-string v2, "25099"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    const-string v2, "732103"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    .line 707
    const-string v2, "732111"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    const-string v2, "24001"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    const-string v2, "22605"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    goto :goto_59

    .line 712
    :cond_57
    const/4 v2, 0x1

    return v2

    .line 708
    :cond_59
    :goto_59
    const-string v2, "hasParsingCEPCapability - return false"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 709
    const/4 v2, 0x0

    return v2
.end method

.method protected blacklist needDialPendingCallInEcm()Z
    .registers 2

    .line 1324
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist onAfterHandlePollCalls(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 1293
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1294
    .local v0, "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->noAnyCallFromModemExist(Landroid/os/AsyncResult;)Z

    move-result v1

    .line 1295
    .local v1, "bNoCallExists":Z
    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingUpdatePhoneType:Z

    if-eqz v3, :cond_1b

    .line 1297
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingUpdatePhoneType:Z

    .line 1298
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updatePhoneType(Z)V

    .line 1299
    const-string v3, "GsmCdmaCallTracker"

    const-string v4, "[EVENT_POLL_CALLS_RESULT]bNoCallExists"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1305
    :cond_1b
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingCheckAndEnableData:Z

    if-eqz v3, :cond_26

    .line 1306
    if-eqz v1, :cond_24

    .line 1307
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->checkAndEnableDataCallAfterEmergencyCallDropped()V

    .line 1309
    :cond_24
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingCheckAndEnableData:Z

    .line 1314
    :cond_26
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->isHoldDone()Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 1315
    const-string v2, "GsmCdmaCallTkr"

    const-string v3, "Switch ends, and poll call done, then resume hangup"

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1316
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->-$$Nest$mresumeHangupAfterHold(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;)Z

    .line 1319
    :cond_3a
    return-void
.end method

.method protected blacklist onAfterNotifyHandoverStateChanged(I)V
    .registers 5
    .param p1, "index"    # I

    .line 1139
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    aget-object v0, v0, p1

    const-string v1, "android.telecom.event.CALL_REMOTELY_UNHELD"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/GsmCdmaConnection;->onConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1142
    return-void
.end method

.method protected blacklist onBeforeDisconnectPendingHandOverConnection()V
    .registers 7

    .line 965
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    if-eqz v0, :cond_75

    .line 966
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    .line 967
    .local v0, "hostConn":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfParticipants:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    const-string v3, "GsmCdmaCallTkr"

    if-lt v1, v2, :cond_21

    .line 971
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->restoreConferenceParticipantAddress()Z

    .line 973
    const-string v1, "SRVCC: notify new participant connections"

    invoke-static {v3, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 974
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfParticipants:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->notifyConferenceConnectionsConfigured(Ljava/util/ArrayList;)V

    goto :goto_6b

    .line 975
    :cond_21
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfParticipants:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_66

    .line 977
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfParticipants:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 982
    .local v1, "participant":Lcom/android/internal/telephony/GsmCdmaConnection;
    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getConferenceParticipantAddress(I)Ljava/lang/String;

    move-result-object v2

    .line 983
    .local v2, "address":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SRVCC: restore participant connection with address: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 985
    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 983
    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    instance-of v4, v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    if-eqz v4, :cond_5b

    .line 987
    move-object v4, v1

    check-cast v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    .line 988
    invoke-virtual {v4, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->updateConferenceParticipantAddress(Ljava/lang/String;)V

    .line 991
    :cond_5b
    const-string v4, "SRVCC: only one connection, consider it as a normal call SRVCC"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 993
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyHandoverStateChanged(Lcom/android/internal/telephony/Connection;)V

    .line 994
    .end local v1    # "participant":Lcom/android/internal/telephony/GsmCdmaConnection;
    .end local v2    # "address":Ljava/lang/String;
    goto :goto_6b

    .line 995
    :cond_66
    const-string v1, "SRVCC: abnormal case, no participant connections."

    invoke-static {v3, v1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    :goto_6b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfParticipants:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 998
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    .line 999
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mEconfSrvccConnectionIds:[I

    .line 1001
    .end local v0    # "hostConn":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    :cond_75
    return-void
.end method

.method protected blacklist onBeforeHandlePollCalls(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 1275
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1276
    .local v0, "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->noAnyCallFromModemExist(Landroid/os/AsyncResult;)Z

    move-result v1

    .line 1277
    .local v1, "bNoCallExists":Z
    if-nez v1, :cond_1b

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingUpdatePhoneType:Z

    if-eqz v2, :cond_1b

    .line 1280
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingUpdatePhoneType:Z

    .line 1281
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updatePhoneType(Z)V

    .line 1282
    const-string v2, "GsmCdmaCallTracker"

    const-string v3, "[EVENT_POLL_CALLS_RESULT]!bNoCallExists"

    invoke-static {v2, v3}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1285
    :cond_1b
    return-void
.end method

.method protected blacklist onBeforeNotifyHandoverStateChanged()V
    .registers 3

    .line 1147
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mIsInEmergencyCall:Z

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isEcmCanceledForEmergency()Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1148
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isInEcm()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1149
    const-string v0, "GsmCdmaCallTracker"

    const-string v1, "Ecm timer has been canceled in IMS, so set setEcmCanceledForEmergency(true) directly"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1151
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->setEcmCanceledForEmergency(Z)V

    .line 1154
    :cond_21
    return-void
.end method

.method protected blacklist onBeforeNotifyNewRing(Ljava/util/List;)V
    .registers 7
    .param p1, "polledCalls"    # Ljava/util/List;

    .line 1033
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_86

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    array-length v0, v0

    if-nez v0, :cond_86

    .line 1035
    const-string v0, "check whether fgCall or ringCall have mConnections"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 1037
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_86

    .line 1042
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1043
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "n":I
    :goto_1f
    const-string v2, " to droppedDuringPoll"

    if-ge v1, v0, :cond_4f

    .line 1045
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "adding fgCall cn "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 1047
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v2, v2, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 1048
    .local v2, "cn":Lcom/android/internal/telephony/GsmCdmaConnection;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mDroppedDuringPoll:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1043
    .end local v2    # "cn":Lcom/android/internal/telephony/GsmCdmaConnection;
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    .line 1051
    .end local v1    # "n":I
    :cond_4f
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v1, v1, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1054
    const/4 v1, 0x0

    .restart local v1    # "n":I
    :goto_58
    if-ge v1, v0, :cond_86

    .line 1056
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "adding rgCall cn "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 1058
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v3, v3, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 1059
    .local v3, "cn":Lcom/android/internal/telephony/GsmCdmaConnection;
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mDroppedDuringPoll:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1054
    .end local v3    # "cn":Lcom/android/internal/telephony/GsmCdmaConnection;
    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    .line 1064
    .end local v0    # "count":I
    .end local v1    # "n":I
    :cond_86
    return-void
.end method

.method protected blacklist onCallStateIdle(Lcom/android/internal/telephony/Phone;)V
    .registers 4
    .param p1, "imsPhone"    # Lcom/android/internal/telephony/Phone;

    .line 816
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mState:Lcom/android/internal/telephony/PhoneConstants$State;

    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-ne v0, v1, :cond_b

    if-eqz p1, :cond_b

    .line 817
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->callEndCleanupHandOverCallIfAny()V

    .line 819
    :cond_b
    return-void
.end method

.method protected blacklist onCallStateOffhook()V
    .registers 5

    .line 802
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mState:Lcom/android/internal/telephony/PhoneConstants$State;

    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-ne v0, v1, :cond_1b

    .line 803
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 804
    .local v0, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 805
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkRIL;->getMtkRadioExIndication()Lcom/mediatek/internal/telephony/MtkRadioExIndication;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRadioExIndication;->callAdditionalInfoInd(IILjava/util/ArrayList;)V

    .line 808
    .end local v0    # "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :cond_1b
    return-void
.end method

.method protected blacklist onCdmaMoMtCallConflict(Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)V
    .registers 6
    .param p1, "dc"    # Lcom/android/internal/telephony/DriverCall;
    .param p2, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p3, "index"    # I

    .line 1083
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {p0, v1, p1, p2, p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->onCreateGsmCdmaConnection(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)Lcom/android/internal/telephony/GsmCdmaConnection;

    move-result-object v1

    aput-object v1, v0, p3

    .line 1085
    return-void
.end method

.method protected blacklist onCheckHoConnection(Lcom/android/internal/telephony/Connection;I)Z
    .registers 5
    .param p1, "conn"    # Lcom/android/internal/telephony/Connection;
    .param p2, "index"    # I

    .line 1159
    instance-of v0, p1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    if-eqz v0, :cond_34

    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    .line 1160
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->isMultipartyBeforeHandover()Z

    move-result v0

    if-eqz v0, :cond_34

    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    .line 1161
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->isConfHostBeforeHandover()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1162
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hasParsingCEPCapability()Z

    move-result v0

    if-nez v0, :cond_34

    .line 1163
    const-string v0, "GsmCdmaCallTracker"

    const-string v1, "SRVCC: goes to conference case."

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1164
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    aget-object v0, v0, p2

    iput-object p1, v0, Lcom/android/internal/telephony/GsmCdmaConnection;->mOrigConnection:Lcom/android/internal/telephony/Connection;

    .line 1165
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfParticipants:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1166
    const/4 v0, 0x1

    return v0

    .line 1168
    :cond_34
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist onCheckIfDisablePollCallAfterReset()Z
    .registers 4

    .line 853
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 854
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_1a

    if-eqz v0, :cond_11

    .line 855
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getHandoverConnection()Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_11

    goto :goto_1a

    .line 858
    :cond_11
    const-string v1, "GsmCdmaCallTracker"

    const-string v2, "not trigger pollCall since imsCall exists"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    const/4 v1, 0x1

    return v1

    .line 856
    :cond_1a
    :goto_1a
    const/4 v1, 0x0

    return v1
.end method

.method protected blacklist onCheckIfIgnoreInternalClearDisconnected()Z
    .registers 2

    .line 957
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingSwapRequest:Z

    return v0
.end method

.method protected blacklist onCheckIfSendDisconnected()Z
    .registers 2

    .line 845
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist onCreateGsmCdmaConnection(Landroid/content/Context;Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;)Lcom/android/internal/telephony/GsmCdmaConnection;
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cw"    # Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;
    .param p3, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p4, "parent"    # Lcom/android/internal/telephony/GsmCdmaCall;

    .line 731
    new-instance v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;)V

    return-object v0
.end method

.method protected blacklist onCreateGsmCdmaConnection(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)Lcom/android/internal/telephony/GsmCdmaConnection;
    .registers 6
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "dc"    # Lcom/android/internal/telephony/DriverCall;
    .param p3, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p4, "index"    # I

    .line 737
    new-instance v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)V

    return-object v0
.end method

.method protected blacklist onCreateGsmCdmaConnection(Lcom/android/internal/telephony/GsmCdmaPhone;Ljava/lang/String;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;)Lcom/android/internal/telephony/GsmCdmaConnection;
    .registers 13
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "dialString"    # Ljava/lang/String;
    .param p3, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p4, "parent"    # Lcom/android/internal/telephony/GsmCdmaCall;
    .param p5, "dialArgs"    # Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;

    .line 724
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 725
    new-instance v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Ljava/lang/String;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;)V

    return-object v0
.end method

.method protected blacklist onCreateGsmCdmaConnectionForMismatch(Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)V
    .registers 7
    .param p1, "dc"    # Lcom/android/internal/telephony/DriverCall;
    .param p2, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p3, "index"    # I

    .line 1091
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/GsmCdmaConnection;->compareTo(Lcom/android/internal/telephony/DriverCall;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1093
    const-string v0, "GsmCdmaCallTkr"

    const-string v1, "ringing disc not updated yet & replaced by pendingMo"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1095
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    aput-object v1, v0, p3

    .line 1096
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    iput p3, v0, Lcom/android/internal/telephony/GsmCdmaConnection;->mIndex:I

    .line 1097
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/GsmCdmaConnection;->update(Lcom/android/internal/telephony/DriverCall;)Z

    .line 1098
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    goto :goto_31

    .line 1100
    :cond_26
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    new-instance v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-direct {v1, v2, p1, p0, p3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)V

    aput-object v1, v0, p3

    .line 1103
    :goto_31
    return-void
.end method

.method protected blacklist onDoHandupPendingMoException()V
    .registers 2

    .line 1183
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 1184
    return-void
.end method

.method protected blacklist onDoHangupPendingMo()V
    .registers 3

    .line 1174
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isEcmCanceledForEmergency()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1175
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleTimerInEmergencyCallbackMode(I)V

    .line 1178
    :cond_14
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 1179
    return-void
.end method

.method protected blacklist onGetCallListDone(Ljava/util/List;)Z
    .registers 4
    .param p1, "polledCalls"    # Ljava/util/List;

    .line 942
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 943
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->setGwsdCall(Z)V

    .line 945
    :cond_c
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mNeedWaitImsEConfSrvcc:Z

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hasParsingCEPCapability()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 948
    const-string v0, "GsmCdmaCallTkr"

    const-string v1, "SRVCC: +ECONFSRVCC is still not arrival, skip this poll call."

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    const/4 v0, 0x1

    return v0

    .line 952
    :cond_1f
    return v1
.end method

.method protected blacklist onGsmConnectionDropped(Lcom/android/internal/telephony/GsmCdmaConnection;I)V
    .registers 6
    .param p1, "conn"    # Lcom/android/internal/telephony/GsmCdmaConnection;
    .param p2, "index"    # I

    .line 1109
    invoke-virtual {p1}, Lcom/android/internal/telephony/GsmCdmaConnection;->getCall()Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    .line 1110
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v2, :cond_1b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 1111
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->isIdle()Z

    move-result v0

    if-nez v0, :cond_35

    .line 1112
    :cond_1b
    invoke-virtual {p1}, Lcom/android/internal/telephony/GsmCdmaConnection;->getCall()Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    if-ne v0, v1, :cond_45

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    .line 1113
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v2, :cond_45

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 1114
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->isIdle()Z

    move-result v0

    if-eqz v0, :cond_45

    :cond_35
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 1115
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/Call$State;->WAITING:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v1, :cond_45

    .line 1116
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    sget-object v1, Lcom/android/internal/telephony/Call$State;->INCOMING:Lcom/android/internal/telephony/Call$State;

    iput-object v1, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mState:Lcom/android/internal/telephony/Call$State;

    .line 1121
    :cond_45
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isEcmCanceledForEmergency()Z

    move-result v0

    if-eqz v0, :cond_53

    .line 1122
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleTimerInEmergencyCallbackMode(I)V

    .line 1127
    :cond_53
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mConnections:[Lcom/android/internal/telephony/GsmCdmaConnection;

    const/4 v1, 0x0

    aput-object v1, v0, p2

    .line 1130
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->CallIndicationEnd()V

    .line 1132
    return-void
.end method

.method protected blacklist onGsmDial(Ljava/lang/String;ZLandroid/telephony/emergency/EmergencyNumber;ZILcom/android/internal/telephony/UUSInfo;)V
    .registers 25
    .param p1, "address"    # Ljava/lang/String;
    .param p2, "isEmergencyCall"    # Z
    .param p3, "emergencyNumberInfo"    # Landroid/telephony/emergency/EmergencyNumber;
    .param p4, "hasKnownUserIntentEmergency"    # Z
    .param p5, "clirMode"    # I
    .param p6, "uusInfo"    # Lcom/android/internal/telephony/UUSInfo;

    .line 759
    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    monitor-enter v2

    .line 760
    :try_start_5
    iget-object v0, v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->isWaitToRedial()Z

    move-result v0

    if-nez v0, :cond_23

    .line 761
    iget-object v3, v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 765
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->obtainCompleteMessage()Landroid/os/Message;

    move-result-object v10

    .line 761
    move-object/from16 v4, p1

    move/from16 v5, p2

    move-object/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-object/from16 v9, p6

    invoke-interface/range {v3 .. v10}, Lcom/android/internal/telephony/CommandsInterface;->dial(Ljava/lang/String;ZLandroid/telephony/emergency/EmergencyNumber;ZILcom/android/internal/telephony/UUSInfo;Landroid/os/Message;)V

    goto :goto_34

    .line 767
    :cond_23
    iget-object v11, v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    move-object/from16 v12, p1

    move/from16 v13, p2

    move-object/from16 v14, p3

    move/from16 v15, p4

    move/from16 v16, p5

    move-object/from16 v17, p6

    invoke-virtual/range {v11 .. v17}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->setToRedial(Ljava/lang/String;ZLandroid/telephony/emergency/EmergencyNumber;ZILcom/android/internal/telephony/UUSInfo;)V

    .line 774
    :goto_34
    monitor-exit v2

    .line 776
    return-void

    .line 774
    :catchall_36
    move-exception v0

    monitor-exit v2
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_36

    throw v0
.end method

.method protected blacklist onGsmDialBeforeHoldActiveCall()V
    .registers 2

    .line 743
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->setToRedial()V

    .line 745
    return-void
.end method

.method protected blacklist onGsmDialInvalidNumber()V
    .registers 2

    .line 750
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->resetToRedial()V

    .line 752
    return-void
.end method

.method protected blacklist onHandleDroppedConnectionDuringPoll(Ljava/lang/Throwable;I)Z
    .registers 4
    .param p1, "e"    # Ljava/lang/Throwable;
    .param p2, "i"    # I

    .line 1005
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->isCommandExceptionRadioNotAvailable(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1006
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mDroppedDuringPoll:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1007
    const/4 v0, 0x1

    return v0

    .line 1009
    :cond_d
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onHandleDroppedConnectionDuringPoll(Ljava/lang/Throwable;I)Z

    move-result v0

    return v0
.end method

.method protected blacklist onHandlePollCallsStart()V
    .registers 2

    .line 935
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitPollAfterHangupPendingMO:Z

    if-eqz v0, :cond_8

    .line 936
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 938
    :cond_8
    return-void
.end method

.method protected blacklist onHangupBackground(Lcom/android/internal/telephony/GsmCdmaCall;)V
    .registers 3
    .param p1, "call"    # Lcom/android/internal/telephony/GsmCdmaCall;

    .line 924
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->isWaitToHangup()Z

    move-result v0

    if-nez v0, :cond_c

    .line 925
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onHangupBackground(Lcom/android/internal/telephony/GsmCdmaCall;)V

    goto :goto_11

    .line 927
    :cond_c
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->setToHangup(Lcom/android/internal/telephony/GsmCdmaCall;)V

    .line 930
    :goto_11
    return-void
.end method

.method protected blacklist onHangupForegroundActiveCall(Lcom/android/internal/telephony/GsmCdmaCall;)V
    .registers 8
    .param p1, "call"    # Lcom/android/internal/telephony/GsmCdmaCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 894
    const-string v0, "(foregnd) hangup active"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 896
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 897
    invoke-virtual {p1}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 898
    .local v0, "cn":Lcom/android/internal/telephony/GsmCdmaConnection;
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaConnection;->getAddress()Ljava/lang/String;

    move-result-object v2

    .line 900
    .local v2, "address":Ljava/lang/String;
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 901
    invoke-virtual {v3, v2}, Landroid/telephony/TelephonyManager;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v3

    .line 902
    .local v3, "isEmergencyCall":Z
    if-eqz v3, :cond_39

    .line 903
    const-string v4, "GsmCdmaCallTkr"

    const-string v5, "(foregnd) hangup active ECC call by connection index"

    invoke-static {v4, v5}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 905
    invoke-virtual {p1}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/GsmCdmaConnection;

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hangup(Lcom/android/internal/telephony/GsmCdmaConnection;)V

    goto :goto_4a

    .line 909
    :cond_39
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->isWaitToHangup()Z

    move-result v1

    if-nez v1, :cond_45

    .line 910
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hangupForegroundResumeBackground()V

    goto :goto_4a

    .line 912
    :cond_45
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v1, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->setToHangup(Lcom/android/internal/telephony/GsmCdmaCall;)V

    .line 916
    .end local v0    # "cn":Lcom/android/internal/telephony/GsmCdmaConnection;
    .end local v2    # "address":Ljava/lang/String;
    .end local v3    # "isEmergencyCall":Z
    :goto_4a
    goto :goto_4e

    .line 917
    :cond_4b
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onHangupForegroundActiveCall(Lcom/android/internal/telephony/GsmCdmaCall;)V

    .line 919
    :goto_4e
    return-void
.end method

.method protected blacklist onHangupGsmForegroundWithRingCall(Lcom/android/internal/telephony/GsmCdmaCall;)V
    .registers 2
    .param p1, "call"    # Lcom/android/internal/telephony/GsmCdmaCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 886
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->onHangupForegroundActiveCall(Lcom/android/internal/telephony/GsmCdmaCall;)V

    .line 887
    return-void
.end method

.method protected blacklist onHangupPendingMo()V
    .registers 2

    .line 837
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 838
    return-void
.end method

.method protected blacklist onHangupRingCall(Lcom/android/internal/telephony/GsmCdmaCall;)V
    .registers 7
    .param p1, "call"    # Lcom/android/internal/telephony/GsmCdmaCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 867
    invoke-virtual {p1}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 868
    .local v0, "conn":Lcom/android/internal/telephony/GsmCdmaConnection;
    instance-of v1, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    if-eqz v1, :cond_2e

    move-object v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    .line 869
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getRejectWithCause()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2e

    .line 870
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaConnection;->getGsmCdmaIndex()I

    move-result v2

    move-object v3, v0

    check-cast v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;

    .line 871
    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getRejectWithCause()I

    move-result v3

    .line 872
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->obtainCompleteMessage()Landroid/os/Message;

    move-result-object v4

    .line 870
    invoke-virtual {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->hangupConnectionWithCause(IILandroid/os/Message;)V

    goto :goto_31

    .line 874
    :cond_2e
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onHangupRingCall(Lcom/android/internal/telephony/GsmCdmaCall;)V

    .line 877
    :goto_31
    return-void
.end method

.method protected blacklist onPendingMoDroppedDuringPoll()V
    .registers 3

    .line 1068
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 1070
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingCallInEcm:Z

    if-eqz v1, :cond_a

    .line 1071
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingCallInEcm:Z

    .line 1074
    :cond_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->isEcmCanceledForEmergency()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1075
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->handleTimerInEmergencyCallbackMode(I)V

    .line 1078
    :cond_17
    return-void
.end method

.method protected blacklist onPostHandleGsmSwitchFail(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 1244
    const/16 v0, 0x8

    iget v1, p1, Landroid/os/Message;->what:I

    if-eq v0, v1, :cond_7

    .line 1245
    return-void

    .line 1248
    :cond_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1249
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->isWaitToHangup()Z

    move-result v1

    if-eqz v1, :cond_53

    .line 1250
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const-string v2, "GsmCdmaCallTkr"

    if-nez v1, :cond_49

    .line 1251
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->-$$Nest$fgetmCall(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;)Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v1

    if-eqz v1, :cond_49

    .line 1252
    const-string v1, "Switch ends, found waiting hangup. switch fg/bg call."

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1254
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->-$$Nest$fgetmCall(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;)Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v1

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    if-ne v1, v3, :cond_38

    .line 1255
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->setToHangup(Lcom/android/internal/telephony/GsmCdmaCall;)V

    goto :goto_49

    .line 1256
    :cond_38
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->-$$Nest$fgetmCall(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;)Lcom/android/internal/telephony/GsmCdmaCall;

    move-result-object v1

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    if-ne v1, v3, :cond_49

    .line 1257
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v1, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->setToHangup(Lcom/android/internal/telephony/GsmCdmaCall;)V

    .line 1261
    :cond_49
    :goto_49
    const-string v1, "Switch ends, wait for poll call done to hangup"

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1262
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->setHoldDone()V

    .line 1265
    :cond_53
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingSwapRequest:Z

    .line 1267
    return-void
.end method

.method protected blacklist onPreHandleGsmSwitchFail(Landroid/os/Message;)Z
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 1188
    const/16 v0, 0x8

    iget v1, p1, Landroid/os/Message;->what:I

    if-eq v0, v1, :cond_b

    .line 1189
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onPreHandleGsmSwitchFail(Landroid/os/Message;)Z

    move-result v0

    return v0

    .line 1191
    :cond_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 1192
    .local v0, "ar":Landroid/os/AsyncResult;
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v1, :cond_98

    .line 1194
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->isWaitToRedial()Z

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-eqz v1, :cond_42

    .line 1197
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    if-eqz v1, :cond_35

    .line 1198
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    iput v2, v1, Lcom/android/internal/telephony/GsmCdmaConnection;->mCause:I

    .line 1199
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/GsmCdmaConnection;->onDisconnect(I)Z

    .line 1200
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPendingMO:Lcom/android/internal/telephony/GsmCdmaConnection;

    .line 1201
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHangupPendingMO:Z

    .line 1202
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(Z)V

    .line 1203
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updatePhoneState()V

    .line 1206
    :cond_35
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->resumeBackgroundAfterDialFailed()V

    .line 1207
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyPreciseCallStateChanged()V

    .line 1208
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->resetToRedial()V

    .line 1213
    :cond_42
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    sget-object v4, Lcom/android/internal/telephony/Call$State;->INCOMING:Lcom/android/internal/telephony/Call$State;

    if-eq v1, v4, :cond_75

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 1214
    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    sget-object v4, Lcom/android/internal/telephony/Call$State;->WAITING:Lcom/android/internal/telephony/Call$State;

    if-ne v1, v4, :cond_c9

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 1215
    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x1

    if-ne v1, v4, :cond_c9

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 1216
    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->getDisconnectCause()I

    move-result v1

    if-ne v1, v2, :cond_c9

    .line 1218
    :cond_75
    const-string v1, "GsmCdmaCallTkr"

    const-string v2, "Answer the call again, because fg call is disconnected in Modem"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1220
    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->setMute(Z)V

    .line 1221
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->getVoiceCallSessionStats()Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 1222
    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaCall;->getConnections()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->onRilAcceptCall(Ljava/util/List;)V

    .line 1223
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->obtainCompleteMessage()Landroid/os/Message;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->acceptCall(Landroid/os/Message;)V

    .line 1225
    return v3

    .line 1230
    :cond_98
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    monitor-enter v1

    .line 1231
    :try_start_9b
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->isWaitToRedial()Z

    move-result v2

    if-eqz v2, :cond_c8

    .line 1232
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToRedialRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->-$$Nest$mresumeDialAfterHold(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;)Z

    move-result v2

    .line 1233
    .local v2, "isResumeDial":Z
    const-string v3, "GsmCdmaCallTkr"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Switch success, then resume dial. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1234
    if-eqz v2, :cond_bb

    const-string v5, "(t)"

    goto :goto_bd

    :cond_bb
    const-string v5, "(f)"

    :goto_bd
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1233
    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1236
    .end local v2    # "isResumeDial":Z
    :cond_c8
    monitor-exit v1
    :try_end_c9
    .catchall {:try_start_9b .. :try_end_c9} :catchall_ce

    .line 1239
    :cond_c9
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onPreHandleGsmSwitchFail(Landroid/os/Message;)Z

    move-result v1

    return v1

    .line 1236
    :catchall_ce
    move-exception v2

    :try_start_cf
    monitor-exit v1
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_ce

    throw v2
.end method

.method protected blacklist onSetHasAnyCallDisconnected(Ljava/lang/Throwable;Lcom/android/internal/telephony/GsmCdmaConnection;Z)Z
    .registers 5
    .param p1, "e"    # Ljava/lang/Throwable;
    .param p2, "conn"    # Lcom/android/internal/telephony/GsmCdmaConnection;
    .param p3, "hasAnyCallDisconnected"    # Z

    .line 1015
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->isCommandExceptionRadioNotAvailable(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1016
    const/16 v0, 0xe

    invoke-virtual {p2, v0}, Lcom/android/internal/telephony/GsmCdmaConnection;->onDisconnect(I)Z

    move-result v0

    or-int/2addr p3, v0

    .line 1017
    return p3

    .line 1019
    :cond_e
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onSetHasAnyCallDisconnected(Ljava/lang/Throwable;Lcom/android/internal/telephony/GsmCdmaConnection;Z)Z

    move-result v0

    return v0
.end method

.method protected blacklist onSetWasDisconnected(Ljava/lang/Throwable;Z)Z
    .registers 4
    .param p1, "e"    # Ljava/lang/Throwable;
    .param p2, "wasDisconnected"    # Z

    .line 1024
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->isCommandExceptionRadioNotAvailable(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1025
    const/4 v0, 0x1

    return v0

    .line 1027
    :cond_8
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->onSetWasDisconnected(Ljava/lang/Throwable;Z)Z

    move-result v0

    return v0
.end method

.method protected blacklist onSrvccStarted()V
    .registers 4

    .line 782
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hasParsingCEPCapability()Z

    move-result v0

    if-nez v0, :cond_33

    .line 783
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHandoverConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection;

    .line 784
    .local v1, "conn":Lcom/android/internal/telephony/Connection;
    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->isMultiparty()Z

    move-result v2

    if-eqz v2, :cond_32

    instance-of v2, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    if-eqz v2, :cond_32

    .line 785
    invoke-virtual {v1}, Lcom/android/internal/telephony/Connection;->isConferenceHost()Z

    move-result v2

    if-eqz v2, :cond_32

    .line 786
    const-string v2, "srvcc: mNeedWaitImsEConfSrvcc set True"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->log(Ljava/lang/String;)V

    .line 787
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mNeedWaitImsEConfSrvcc:Z

    .line 788
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mImsConfHostConnection:Lcom/android/internal/telephony/Connection;

    .line 790
    .end local v1    # "conn":Lcom/android/internal/telephony/Connection;
    :cond_32
    goto :goto_c

    .line 792
    :cond_33
    return-void
.end method

.method protected blacklist onSwitchWaitingOrHoldingAndActive()V
    .registers 3

    .line 826
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingSwapRequest:Z

    if-nez v0, :cond_17

    .line 827
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitForHoldToHangupRequest:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->setToHangup()V

    .line 828
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 829
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->obtainCompleteMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 828
    invoke-interface {v0, v1}, Lcom/android/internal/telephony/CommandsInterface;->switchWaitingOrHoldingAndActive(Landroid/os/Message;)V

    .line 830
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingSwapRequest:Z

    .line 833
    :cond_17
    return-void
.end method

.method protected blacklist reset()V
    .registers 3

    .line 389
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->setGwsdCall(Z)V

    .line 390
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->reset()V

    .line 391
    return-void
.end method

.method public blacklist updatePhoneType()V
    .registers 4

    .line 340
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mState:Lcom/android/internal/telephony/PhoneConstants$State;

    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v0, v1, :cond_27

    .line 341
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingUpdatePhoneType:Z

    .line 342
    const-string v1, "GsmCdmaCallTracker"

    const-string v2, "[updatePhoneType]mHasPendingUpdatePhoneType = true"

    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    iget v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhoneType:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 345
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHasPendingCheckAndEnableData:Z

    .line 347
    :cond_1f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mLastRelevantPoll:Landroid/os/Message;

    if-nez v0, :cond_26

    .line 348
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->pollCallsWhenSafe()V

    .line 350
    :cond_26
    return-void

    .line 353
    :cond_27
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->updatePhoneType()V

    .line 354
    return-void
.end method

.method protected blacklist updatePhoneType(Z)V
    .registers 6
    .param p1, "duringInit"    # Z

    .line 360
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhoneType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 361
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_e

    .line 362
    return-void

    .line 365
    :cond_e
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->updatePhoneType(Z)V

    .line 368
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 369
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    if-nez v0, :cond_23

    .line 370
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 372
    :cond_23
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForLineControlInfo(Landroid/os/Handler;)V

    .line 374
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhoneType:I

    goto :goto_45

    .line 376
    :cond_2c
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    if-nez v0, :cond_36

    .line 377
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 379
    :cond_36
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForLineControlInfo(Landroid/os/Handler;)V

    .line 380
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mMtkCi:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0x3ec

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForLineControlInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 382
    iput v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mPhoneType:I

    .line 385
    :goto_45
    return-void
.end method

.method blacklist updateWaitPollAfterAbortPendingMO(Z)V
    .registers 3
    .param p1, "newValue"    # Z

    .line 482
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->updateWaitPollAfterAbortPendingMO(ZZ)V

    .line 483
    return-void
.end method

.method blacklist updateWaitPollAfterAbortPendingMO(ZZ)V
    .registers 7
    .param p1, "newValue"    # Z
    .param p2, "forceUpdate"    # Z

    .line 486
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitPollAfterHangupPendingMO:Z

    if-ne v0, p1, :cond_6

    if-eqz p2, :cond_44

    .line 487
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set mWaitPollAfterHangupPendingMO "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 488
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitPollAfterHangupPendingMO:Z

    const-string v2, "t"

    const-string v3, "f"

    if-eqz v1, :cond_1b

    move-object v1, v2

    goto :goto_1c

    :cond_1b
    move-object v1, v3

    :goto_1c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 489
    if-eqz p1, :cond_29

    goto :goto_2a

    :cond_29
    move-object v2, v3

    :goto_2a
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 490
    if-eqz p2, :cond_33

    const-string v1, " (forceUpdate)"

    goto :goto_35

    :cond_33
    const-string v1, ""

    :goto_35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 487
    const-string v1, "GsmCdmaCallTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mWaitPollAfterHangupPendingMO:Z

    .line 493
    :cond_44
    return-void
.end method
