.class public Lcom/android/ims/ImsCall;
.super Ljava/lang/Object;
.source "ImsCall.java"

# interfaces
.implements Lcom/android/ims/internal/ICall;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/ims/ImsCall$Listener;,
        Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;
    }
.end annotation


# static fields
.field private static final blacklist CONF_DBG:Z = true

.field private static final blacklist DBG:Z

.field private static final blacklist FORCE_DEBUG:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "ImsCall"

.field private static final blacklist UPDATE_EXTEND_TO_CONFERENCE:I = 0x5

.field private static final blacklist UPDATE_HOLD:I = 0x1

.field private static final blacklist UPDATE_HOLD_MERGE:I = 0x2

.field protected static final blacklist UPDATE_MERGE:I = 0x4

.field protected static final blacklist UPDATE_NONE:I = 0x0

.field private static final blacklist UPDATE_RESUME:I = 0x3

.field private static final blacklist UPDATE_UNSPECIFIED:I = 0x6

.field public static final blacklist USSD_MODE_NOTIFY:I = 0x0

.field public static final blacklist USSD_MODE_REQUEST:I = 0x1

.field private static final blacklist VDBG:Z

.field private static final blacklist sUniqueIdGenerator:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private blacklist mAnswerWithRtt:Z

.field protected blacklist mCallProfile:Landroid/telephony/ims/ImsCallProfile;

.field private blacklist mCallSessionMergePending:Z

.field private blacklist mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/ims/internal/ConferenceParticipant;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mContext:Landroid/content/Context;

.field protected blacklist mHold:Z

.field protected blacklist mImsCallSessionListenerProxy:Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;

.field private blacklist mInCall:Z

.field protected blacklist mIsConferenceHost:Z

.field private blacklist mIsMerged:Z

.field private blacklist mLastReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

.field protected blacklist mListener:Lcom/android/ims/ImsCall$Listener;

.field protected blacklist mLockObj:Ljava/lang/Object;

.field private blacklist mMediaSession:Lcom/android/ims/internal/ImsStreamMediaSession;

.field protected blacklist mMergeHost:Lcom/android/ims/ImsCall;

.field protected blacklist mMergePeer:Lcom/android/ims/ImsCall;

.field private blacklist mMergeRequestedByConference:Z

.field private blacklist mMute:Z

.field private blacklist mOverrideReason:I

.field private blacklist mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

.field protected blacklist mSession:Landroid/telephony/ims/ImsCallSession;

.field private blacklist mSessionEndDuringMerge:Z

.field private blacklist mSessionEndDuringMergeReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

.field protected blacklist mTerminationRequestPending:Z

.field protected blacklist mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

.field public blacklist mUpdateRequest:I

.field private blacklist mWasVideoCall:Z

.field public final blacklist uniqueId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmOverrideReason(Lcom/android/ims/ImsCall;)I
    .registers 1

    iget p0, p0, Lcom/android/ims/ImsCall;->mOverrideReason:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLastReasonInfo(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/android/ims/ImsCall;->mLastReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmProposedCallProfile(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 2

    iput-object p1, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$misTransientConferenceSession(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsCallSession;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->isTransientConferenceSession(Landroid/telephony/ims/ImsCallSession;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mmergeInternal(Lcom/android/ims/ImsCall;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/ims/ImsCall;->mergeInternal()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mprocessCallTerminated(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->processCallTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetCallSessionMergePending(Lcom/android/ims/ImsCall;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetVDBG()Z
    .registers 1

    sget-boolean v0, Lcom/android/ims/ImsCall;->VDBG:Z

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 84
    const/4 v0, 0x3

    const-string v1, "ImsCall"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/ims/ImsCall;->DBG:Z

    .line 85
    const/4 v0, 0x2

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/ims/ImsCall;->VDBG:Z

    .line 671
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/android/ims/ImsCall;->sUniqueIdGenerator:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "profile"    # Landroid/telephony/ims/ImsCallProfile;

    .line 704
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 575
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    .line 579
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    .line 583
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 585
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mMute:Z

    .line 587
    iput v0, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 589
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    .line 592
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 594
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 598
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mMergeRequestedByConference:Z

    .line 600
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    .line 603
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 607
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 608
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mLastReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 611
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mMediaSession:Lcom/android/ims/internal/ImsStreamMediaSession;

    .line 615
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    .line 621
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMerge:Z

    .line 625
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMergeReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 629
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mIsMerged:Z

    .line 635
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mCallSessionMergePending:Z

    .line 644
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mTerminationRequestPending:Z

    .line 657
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mIsConferenceHost:Z

    .line 666
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mWasVideoCall:Z

    .line 690
    iput v0, p0, Lcom/android/ims/ImsCall;->mOverrideReason:I

    .line 696
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mAnswerWithRtt:Z

    .line 705
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mContext:Landroid/content/Context;

    .line 706
    invoke-virtual {p0, p2}, Lcom/android/ims/ImsCall;->setCallProfile(Landroid/telephony/ims/ImsCallProfile;)V

    .line 707
    sget-object v0, Lcom/android/ims/ImsCall;->sUniqueIdGenerator:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iput v0, p0, Lcom/android/ims/ImsCall;->uniqueId:I

    .line 708
    return-void
.end method

.method private blacklist appendImsCallInfoToString(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 3894
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3895
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3896
    const-string v1, " ImsCall="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3897
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 3898
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private blacklist clear(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 3
    .param p1, "lastReasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;

    .line 1912
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    .line 1913
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 1914
    iput v0, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1915
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mLastReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 1916
    return-void
.end method

.method private blacklist clearMergeInfo()V
    .registers 4

    .line 3652
    const-string v0, "clearMergeInfo :: clearing all merge info"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 3656
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_17

    .line 3657
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    iput-object v1, v0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 3658
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    iput v2, v0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 3659
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    iput-boolean v2, v0, Lcom/android/ims/ImsCall;->mCallSessionMergePending:Z

    .line 3661
    :cond_17
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-eqz v0, :cond_27

    .line 3662
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    iput-object v1, v0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 3663
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    iput v2, v0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 3664
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    iput-boolean v2, v0, Lcom/android/ims/ImsCall;->mCallSessionMergePending:Z

    .line 3666
    :cond_27
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 3667
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 3668
    iput v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 3669
    iput-boolean v2, p0, Lcom/android/ims/ImsCall;->mCallSessionMergePending:Z

    .line 3670
    return-void
.end method

.method private blacklist clearSessionTerminationFlags()V
    .registers 2

    .line 2445
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMerge:Z

    .line 2446
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMergeReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 2447
    return-void
.end method

.method private blacklist createHoldMediaProfile()Landroid/telephony/ims/ImsStreamMediaProfile;
    .registers 4

    .line 1960
    new-instance v0, Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-direct {v0}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>()V

    .line 1962
    .local v0, "mediaProfile":Landroid/telephony/ims/ImsStreamMediaProfile;
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-nez v1, :cond_a

    .line 1963
    return-object v0

    .line 1966
    :cond_a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iget v1, v1, Landroid/telephony/ims/ImsStreamMediaProfile;->mAudioQuality:I

    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mAudioQuality:I

    .line 1967
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iget v1, v1, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoQuality:I

    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoQuality:I

    .line 1968
    const/4 v1, 0x2

    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mAudioDirection:I

    .line 1970
    iget v2, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoQuality:I

    if-eqz v2, :cond_23

    .line 1971
    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoDirection:I

    .line 1974
    :cond_23
    return-object v0
.end method

.method private blacklist createResumeMediaProfile()Landroid/telephony/ims/ImsStreamMediaProfile;
    .registers 4

    .line 1978
    new-instance v0, Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-direct {v0}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>()V

    .line 1980
    .local v0, "mediaProfile":Landroid/telephony/ims/ImsStreamMediaProfile;
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-nez v1, :cond_a

    .line 1981
    return-object v0

    .line 1984
    :cond_a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iget v1, v1, Landroid/telephony/ims/ImsStreamMediaProfile;->mAudioQuality:I

    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mAudioQuality:I

    .line 1985
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iget v1, v1, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoQuality:I

    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoQuality:I

    .line 1986
    const/4 v1, 0x3

    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mAudioDirection:I

    .line 1988
    iget v2, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoQuality:I

    if-eqz v2, :cond_23

    .line 1989
    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoDirection:I

    .line 1992
    :cond_23
    return-object v0
.end method

.method private blacklist enforceConversationMode()V
    .registers 2

    .line 1996
    iget-boolean v0, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    if-eqz v0, :cond_9

    .line 1997
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 1998
    iput v0, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 2000
    :cond_9
    return-void
.end method

.method private blacklist isMerging()Z
    .registers 2

    .line 3706
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public static blacklist isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z
    .registers 2
    .param p0, "session"    # Landroid/telephony/ims/ImsCallSession;

    .line 765
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/telephony/ims/ImsCallSession;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private blacklist isTransientConferenceSession(Landroid/telephony/ims/ImsCallSession;)Z
    .registers 3
    .param p1, "session"    # Landroid/telephony/ims/ImsCallSession;

    .line 2152
    if-eqz p1, :cond_c

    iget-object v0, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eq p1, v0, :cond_c

    iget-object v0, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    if-ne p1, v0, :cond_c

    .line 2153
    const/4 v0, 0x1

    return v0

    .line 2155
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist isUpdatePending(Lcom/android/ims/ImsCall;)Z
    .registers 4
    .param p1, "imsCall"    # Lcom/android/ims/ImsCall;

    .line 1507
    if-eqz p1, :cond_24

    iget v0, p1, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    if-eqz v0, :cond_24

    .line 1508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "merge :: update is in progress; request="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1509
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->updateRequestToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1508
    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1510
    const/4 v0, 0x1

    return v0

    .line 1512
    :cond_24
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist logv(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 4013
    const-string v0, "ImsCall"

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->appendImsCallInfoToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4014
    return-void
.end method

.method private blacklist markCallAsMerged(Z)V
    .registers 6
    .param p1, "playDisconnectTone"    # Z

    .line 2167
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-static {v0}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 2170
    const-string v0, "markCallAsMerged"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2171
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2172
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMerge:Z

    .line 2174
    const/4 v0, 0x0

    .line 2175
    .local v0, "reasonCode":I
    if-eqz p1, :cond_1b

    .line 2176
    const/16 v0, 0x1fe

    .line 2177
    const-string v1, "Call ended by network"

    .local v1, "reasonInfo":Ljava/lang/String;
    goto :goto_1f

    .line 2179
    .end local v1    # "reasonInfo":Ljava/lang/String;
    :cond_1b
    const/16 v0, 0x6c

    .line 2180
    const-string v1, "Call ended during conference merge process."

    .line 2182
    .restart local v1    # "reasonInfo":Ljava/lang/String;
    :goto_1f
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    iput-object v2, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMergeReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 2185
    .end local v0    # "reasonCode":I
    .end local v1    # "reasonInfo":Ljava/lang/String;
    :cond_27
    return-void
.end method

.method private blacklist merge()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1522
    const-string v0, "merge :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1524
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1527
    :try_start_8
    invoke-direct {p0, p0}, Lcom/android/ims/ImsCall;->isUpdatePending(Lcom/android/ims/ImsCall;)Z

    move-result v1

    const/16 v2, 0x66

    const/4 v3, 0x0

    if-eqz v1, :cond_2e

    .line 1528
    invoke-direct {p0, v3}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1529
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {v1, v3}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1530
    :cond_1d
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    invoke-direct {v1, v3}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1531
    :cond_26
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v3, "Call update is in progress"

    invoke-direct {v1, v3, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 1537
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :cond_2e
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {p0, v1}, Lcom/android/ims/ImsCall;->isUpdatePending(Lcom/android/ims/ImsCall;)Z

    move-result v1

    if-nez v1, :cond_b4

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    invoke-direct {p0, v1}, Lcom/android/ims/ImsCall;->isUpdatePending(Lcom/android/ims/ImsCall;)Z

    move-result v1

    if-eqz v1, :cond_40

    goto/16 :goto_b4

    .line 1545
    :cond_40
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_a5

    .line 1553
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mHold:Z

    if-nez v1, :cond_68

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x11102ae

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_58

    goto :goto_68

    .line 1580
    :cond_58
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-direct {p0}, Lcom/android/ims/ImsCall;->createHoldMediaProfile()Landroid/telephony/ims/ImsStreamMediaProfile;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsCallSession;->hold(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 1581
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 1582
    const/4 v1, 0x2

    iput v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    goto :goto_a3

    .line 1556
    :cond_68
    :goto_68
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    const/4 v2, 0x4

    if-eqz v1, :cond_82

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-virtual {v1}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v1

    if-nez v1, :cond_82

    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v1

    if-nez v1, :cond_82

    .line 1564
    iput v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1565
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    iput v2, v1, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    goto :goto_9e

    .line 1566
    :cond_82
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    if-eqz v1, :cond_9b

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    invoke-virtual {v1}, Lcom/android/ims/ImsCall;->isMultiparty()Z

    move-result v1

    if-nez v1, :cond_9b

    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultiparty()Z

    move-result v1

    if-nez v1, :cond_9b

    .line 1567
    iput v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1568
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    iput v2, v1, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    goto :goto_9e

    .line 1571
    :cond_9b
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->setPendingUpdateMerge()V

    .line 1575
    :goto_9e
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->merge()V

    .line 1584
    :goto_a3
    monitor-exit v0

    .line 1585
    return-void

    .line 1546
    :cond_a5
    const-string v1, "merge :: no call session"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1547
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 1538
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :cond_b4
    :goto_b4
    invoke-direct {p0, v3}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1539
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-eqz v1, :cond_c0

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {v1, v3}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1540
    :cond_c0
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    if-eqz v1, :cond_c9

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    invoke-direct {v1, v3}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1541
    :cond_c9
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v3, "Peer or host call update is in progress"

    invoke-direct {v1, v3, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 1584
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :catchall_d1
    move-exception v1

    monitor-exit v0
    :try_end_d3
    .catchall {:try_start_8 .. :try_end_d3} :catchall_d1

    throw v1
.end method

.method private blacklist mergeInternal()V
    .registers 2

    .line 2004
    const-string v0, "mergeInternal :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2007
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0}, Landroid/telephony/ims/ImsCallSession;->merge()V

    .line 2008
    const/4 v0, 0x4

    iput v0, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 2009
    return-void
.end method

.method private blacklist notifyConferenceSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 5
    .param p1, "reasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;

    .line 2012
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    .line 2013
    .local v0, "listener":Lcom/android/ims/ImsCall$Listener;
    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->clear(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 2015
    if-eqz v0, :cond_11

    .line 2017
    :try_start_7
    invoke-virtual {v0, p0, p1}, Lcom/android/ims/ImsCall$Listener;->onCallTerminated(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    .line 2020
    goto :goto_11

    .line 2018
    :catchall_b
    move-exception v1

    .line 2019
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "notifyConferenceSessionTerminated :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2022
    .end local v1    # "t":Ljava/lang/Throwable;
    :cond_11
    :goto_11
    return-void
.end method

.method private blacklist notifyConferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V
    .registers 4
    .param p1, "state"    # Landroid/telephony/ims/ImsConferenceState;

    .line 2025
    if-eqz p1, :cond_29

    iget-object v0, p1, Landroid/telephony/ims/ImsConferenceState;->mParticipants:Ljava/util/HashMap;

    if-nez v0, :cond_7

    goto :goto_29

    .line 2031
    :cond_7
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 2032
    invoke-static {p1}, Lcom/android/ims/ImsCall;->parseConferenceState(Landroid/telephony/ims/ImsConferenceState;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 2035
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    if-eqz v0, :cond_28

    .line 2037
    :try_start_1a
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0, v1}, Lcom/android/ims/ImsCall$Listener;->onConferenceParticipantsStateChanged(Lcom/android/ims/ImsCall;Ljava/util/List;)V
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_22

    .line 2040
    goto :goto_28

    .line 2038
    :catchall_22
    move-exception v0

    .line 2039
    .local v0, "t":Ljava/lang/Throwable;
    const-string v1, "notifyConferenceStateUpdated :: "

    invoke-virtual {p0, v1, v0}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2042
    .end local v0    # "t":Ljava/lang/Throwable;
    :cond_28
    :goto_28
    return-void

    .line 2026
    :cond_29
    :goto_29
    return-void
.end method

.method private blacklist notifySessionTerminatedDuringMerge()V
    .registers 6

    .line 2417
    const/4 v0, 0x0

    .line 2418
    .local v0, "notifyFailure":Z
    const/4 v1, 0x0

    .line 2420
    .local v1, "notifyFailureReasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    monitor-enter p0

    .line 2421
    :try_start_3
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    .line 2422
    .local v2, "listener":Lcom/android/ims/ImsCall$Listener;
    iget-boolean v3, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMerge:Z

    if-eqz v3, :cond_12

    .line 2427
    const-string v3, "notifySessionTerminatedDuringMerge ::reporting terminate during merge"

    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2429
    const/4 v0, 0x1

    .line 2430
    iget-object v3, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMergeReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    move-object v1, v3

    .line 2432
    :cond_12
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->clearSessionTerminationFlags()V

    .line 2433
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_25

    .line 2435
    if-eqz v2, :cond_24

    if-eqz v0, :cond_24

    .line 2437
    :try_start_1a
    invoke-direct {p0, v1}, Lcom/android/ims/ImsCall;->processCallTerminated(Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    .line 2440
    goto :goto_24

    .line 2438
    :catchall_1e
    move-exception v3

    .line 2439
    .local v3, "t":Ljava/lang/Throwable;
    const-string v4, "notifySessionTerminatedDuringMerge :: "

    invoke-virtual {p0, v4, v3}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2442
    .end local v3    # "t":Ljava/lang/Throwable;
    :cond_24
    :goto_24
    return-void

    .line 2433
    .end local v2    # "listener":Lcom/android/ims/ImsCall$Listener;
    :catchall_25
    move-exception v2

    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw v2
.end method

.method public static blacklist parseConferenceState(Landroid/telephony/ims/ImsConferenceState;)Ljava/util/List;
    .registers 23
    .param p0, "state"    # Landroid/telephony/ims/ImsConferenceState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/telephony/ims/ImsConferenceState;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/ims/internal/ConferenceParticipant;",
            ">;"
        }
    .end annotation

    .line 2045
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/telephony/ims/ImsConferenceState;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    .line 2047
    .local v1, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Landroid/os/Bundle;>;>;"
    if-nez v1, :cond_f

    .line 2048
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 2051
    :cond_f
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2052
    .local v2, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Ljava/lang/String;Landroid/os/Bundle;>;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 2053
    .local v3, "conferenceParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/android/ims/internal/ConferenceParticipant;>;"
    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_cf

    .line 2054
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 2056
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Landroid/os/Bundle;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 2057
    .local v5, "key":Ljava/lang/String;
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Bundle;

    .line 2058
    .local v6, "confInfo":Landroid/os/Bundle;
    const-string v7, "status"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2059
    .local v7, "status":Ljava/lang/String;
    const-string v8, "user"

    invoke-virtual {v6, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2060
    .local v8, "user":Ljava/lang/String;
    const-string v9, "display-text"

    invoke-virtual {v6, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2061
    .local v9, "displayName":Ljava/lang/String;
    const-string v10, "endpoint"

    invoke-virtual {v6, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2064
    .local v10, "endpoint":Ljava/lang/String;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "notifyConferenceStateUpdated :: key="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "ImsCall"

    invoke-static {v12, v5}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ", status="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ", user="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 2066
    invoke-static {v12, v8}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ", displayName= "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 2067
    invoke-static {v12, v9}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ", endpoint="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 2068
    invoke-static {v12, v10}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2064
    invoke-static {v12, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2071
    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v16

    .line 2072
    .local v16, "handle":Landroid/net/Uri;
    if-nez v10, :cond_a7

    .line 2073
    const-string v10, ""

    move-object/from16 v17, v10

    goto :goto_a9

    .line 2072
    :cond_a7
    move-object/from16 v17, v10

    .line 2075
    .end local v10    # "endpoint":Ljava/lang/String;
    .local v17, "endpoint":Ljava/lang/String;
    :goto_a9
    invoke-static/range {v17 .. v17}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v18

    .line 2076
    .local v18, "endpointUri":Landroid/net/Uri;
    invoke-static {v7}, Landroid/telephony/ims/ImsConferenceState;->getConnectionStateForStatus(Ljava/lang/String;)I

    move-result v15

    .line 2078
    .local v15, "connectionState":I
    const/4 v10, 0x6

    if-eq v15, v10, :cond_cb

    .line 2079
    new-instance v19, Lcom/android/ims/internal/ConferenceParticipant;

    const/16 v20, -0x1

    move-object/from16 v10, v19

    move-object/from16 v11, v16

    move-object v12, v9

    move-object/from16 v13, v18

    move v14, v15

    move/from16 v21, v15

    .end local v15    # "connectionState":I
    .local v21, "connectionState":I
    move/from16 v15, v20

    invoke-direct/range {v10 .. v15}, Lcom/android/ims/internal/ConferenceParticipant;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;II)V

    .line 2081
    .local v10, "conferenceParticipant":Lcom/android/ims/internal/ConferenceParticipant;
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_cd

    .line 2078
    .end local v10    # "conferenceParticipant":Lcom/android/ims/internal/ConferenceParticipant;
    .end local v21    # "connectionState":I
    .restart local v15    # "connectionState":I
    :cond_cb
    move/from16 v21, v15

    .line 2083
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Landroid/os/Bundle;>;"
    .end local v5    # "key":Ljava/lang/String;
    .end local v6    # "confInfo":Landroid/os/Bundle;
    .end local v7    # "status":Ljava/lang/String;
    .end local v8    # "user":Ljava/lang/String;
    .end local v9    # "displayName":Ljava/lang/String;
    .end local v15    # "connectionState":I
    .end local v16    # "handle":Landroid/net/Uri;
    .end local v17    # "endpoint":Ljava/lang/String;
    .end local v18    # "endpointUri":Landroid/net/Uri;
    :goto_cd
    goto/16 :goto_1c

    .line 2084
    :cond_cf
    return-object v3
.end method

.method private blacklist processCallTerminated(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 5
    .param p1, "reasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;

    .line 2097
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "processCallTerminated :: reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " userInitiated = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mTerminationRequestPending:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2100
    const/4 v0, 0x0

    .line 2101
    .local v0, "listener":Lcom/android/ims/ImsCall$Listener;
    monitor-enter p0

    .line 2106
    :try_start_24
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isCallSessionMergePending()Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mTerminationRequestPending:Z

    if-nez v1, :cond_3a

    .line 2114
    const-string v1, "processCallTerminated :: burying termination during ongoing merge."

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2116
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMerge:Z

    .line 2117
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMergeReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 2118
    monitor-exit p0

    return-void

    .line 2122
    :cond_3a
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v1

    if-eqz v1, :cond_45

    .line 2123
    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->notifyConferenceSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 2124
    monitor-exit p0

    return-void

    .line 2126
    :cond_45
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    move-object v0, v1

    .line 2127
    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->clear(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 2129
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_24 .. :try_end_4c} :catchall_59

    .line 2131
    if-eqz v0, :cond_58

    .line 2133
    :try_start_4e
    invoke-virtual {v0, p0, p1}, Lcom/android/ims/ImsCall$Listener;->onCallTerminated(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    .line 2136
    goto :goto_58

    .line 2134
    :catchall_52
    move-exception v1

    .line 2135
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "processCallTerminated :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2138
    .end local v1    # "t":Ljava/lang/Throwable;
    :cond_58
    :goto_58
    return-void

    .line 2129
    :catchall_59
    move-exception v1

    :try_start_5a
    monitor-exit p0
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_59

    throw v1
.end method

.method private blacklist setCallSessionMergePending(Z)V
    .registers 2
    .param p1, "callSessionMergePending"    # Z

    .line 3743
    iput-boolean p1, p0, Lcom/android/ims/ImsCall;->mCallSessionMergePending:Z

    .line 3744
    return-void
.end method

.method private blacklist setMergePeer(Lcom/android/ims/ImsCall;)V
    .registers 3
    .param p1, "mergePeer"    # Lcom/android/ims/ImsCall;

    .line 3679
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 3680
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 3682
    iput-object p0, p1, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 3683
    iput-object v0, p1, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 3684
    return-void
.end method

.method private blacklist shouldProcessConferenceResult()Z
    .registers 6

    .line 3761
    const/4 v0, 0x0

    .line 3763
    .local v0, "areMergeTriggersDone":Z
    monitor-enter p0

    .line 3767
    :try_start_2
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMergeHost()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_16

    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMergePeer()Z

    move-result v1

    if-nez v1, :cond_16

    .line 3769
    const-string v1, "shouldProcessConferenceResult :: no merge in progress"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 3771
    monitor-exit p0

    return v2

    .line 3777
    :cond_16
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMergeHost()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_5a

    .line 3779
    const-string v1, "shouldProcessConferenceResult :: We are a merge host"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 3780
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "shouldProcessConferenceResult :: Here is the merge peer="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 3782
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isCallSessionMergePending()Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 3783
    invoke-virtual {v1}, Lcom/android/ims/ImsCall;->isCallSessionMergePending()Z

    move-result v1

    if-nez v1, :cond_4a

    move v2, v3

    goto :goto_4b

    :cond_4a
    nop

    :goto_4b
    move v0, v2

    .line 3784
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultiparty()Z

    move-result v1

    if-nez v1, :cond_ad

    .line 3786
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    invoke-static {v1}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v1

    and-int/2addr v0, v1

    goto :goto_ad

    .line 3788
    :cond_5a
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMergePeer()Z

    move-result v1

    if-eqz v1, :cond_a8

    .line 3790
    const-string v1, "shouldProcessConferenceResult :: We are a merge peer"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 3791
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "shouldProcessConferenceResult :: Here is the merge host="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 3793
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isCallSessionMergePending()Z

    move-result v1

    if-nez v1, :cond_8d

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 3794
    invoke-virtual {v1}, Lcom/android/ims/ImsCall;->isCallSessionMergePending()Z

    move-result v1

    if-nez v1, :cond_8d

    move v2, v3

    goto :goto_8e

    :cond_8d
    nop

    :goto_8e
    move v0, v2

    .line 3795
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    invoke-virtual {v1}, Lcom/android/ims/ImsCall;->isMultiparty()Z

    move-result v1

    if-nez v1, :cond_a1

    .line 3797
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    iget-object v1, v1, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    invoke-static {v1}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v1

    and-int/2addr v0, v1

    goto :goto_ad

    .line 3809
    :cond_a1
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isCallSessionMergePending()Z

    move-result v1

    xor-int/2addr v1, v3

    move v0, v1

    goto :goto_ad

    .line 3813
    :cond_a8
    const-string v1, "shouldProcessConferenceResult : merge in progress but call is neither host nor peer."

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 3817
    :cond_ad
    :goto_ad
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shouldProcessConferenceResult :: returning:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3818
    if-eqz v0, :cond_bd

    const-string v2, "true"

    goto :goto_bf

    :cond_bd
    const-string v2, "false"

    :goto_bf
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3817
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 3820
    monitor-exit p0

    .line 3821
    return v0

    .line 3820
    :catchall_cc
    move-exception v1

    monitor-exit p0
    :try_end_ce
    .catchall {:try_start_2 .. :try_end_ce} :catchall_cc

    throw v1
.end method

.method private blacklist throwImsException(Ljava/lang/Throwable;I)V
    .registers 5
    .param p1, "t"    # Ljava/lang/Throwable;
    .param p2, "code"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 3881
    instance-of v0, p1, Lcom/android/ims/ImsException;

    if-eqz v0, :cond_8

    .line 3882
    move-object v0, p1

    check-cast v0, Lcom/android/ims/ImsException;

    throw v0

    .line 3884
    :cond_8
    new-instance v0, Lcom/android/ims/ImsException;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v0
.end method

.method private blacklist trackVideoStateHistory(Landroid/telephony/ims/ImsCallProfile;)V
    .registers 3
    .param p1, "profile"    # Landroid/telephony/ims/ImsCallProfile;

    .line 3907
    iget-boolean v0, p0, Lcom/android/ims/ImsCall;->mWasVideoCall:Z

    if-nez v0, :cond_f

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Landroid/telephony/ims/ImsCallProfile;->isVideoCall()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mWasVideoCall:Z

    .line 3908
    return-void
.end method

.method private blacklist updateCallProfile()V
    .registers 3

    .line 2404
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 2405
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_10

    .line 2406
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->setCallProfile(Landroid/telephony/ims/ImsCallProfile;)V

    .line 2408
    :cond_10
    monitor-exit v0

    .line 2409
    return-void

    .line 2408
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private static blacklist updateCallProfile(Lcom/android/ims/ImsCall;)V
    .registers 1
    .param p0, "call"    # Lcom/android/ims/ImsCall;

    .line 2398
    if-eqz p0, :cond_5

    .line 2399
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->updateCallProfile()V

    .line 2401
    :cond_5
    return-void
.end method


# virtual methods
.method public blacklist accept(I)V
    .registers 3
    .param p1, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1231
    new-instance v0, Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-direct {v0}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/android/ims/ImsCall;->accept(ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 1232
    return-void
.end method

.method public blacklist accept(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 8
    .param p1, "callType"    # I
    .param p2, "profile"    # Landroid/telephony/ims/ImsStreamMediaProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "accept :: callType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", profile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1245
    iget-boolean v0, p0, Lcom/android/ims/ImsCall;->mAnswerWithRtt:Z

    if-eqz v0, :cond_2c

    .line 1246
    const/4 v0, 0x1

    iput v0, p2, Landroid/telephony/ims/ImsStreamMediaProfile;->mRttMode:I

    .line 1247
    const-string v0, "accept :: changing media profile RTT mode to full"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1250
    :cond_2c
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1251
    :try_start_2f
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_31
    .catchall {:try_start_2f .. :try_end_31} :catchall_7c

    if-eqz v1, :cond_72

    .line 1257
    const/4 v1, 0x0

    :try_start_34
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v2, p1, p2}, Landroid/telephony/ims/ImsCallSession;->accept(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_64

    .line 1261
    nop

    .line 1263
    :try_start_3a
    iget-boolean v2, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    if-eqz v2, :cond_57

    iget-object v2, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-eqz v2, :cond_57

    .line 1264
    sget-boolean v2, Lcom/android/ims/ImsCall;->DBG:Z

    if-eqz v2, :cond_4b

    .line 1265
    const-string v2, "accept :: call profile will be updated"

    invoke-virtual {p0, v2}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1268
    :cond_4b
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iput-object v2, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 1269
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-direct {p0, v2}, Lcom/android/ims/ImsCall;->trackVideoStateHistory(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1270
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 1274
    :cond_57
    iget-boolean v2, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    if-eqz v2, :cond_62

    iget v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    const/4 v3, 0x6

    if-ne v2, v3, :cond_62

    .line 1275
    iput v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1277
    :cond_62
    monitor-exit v0

    .line 1278
    return-void

    .line 1258
    :catchall_64
    move-exception v2

    .line 1259
    .local v2, "t":Ljava/lang/Throwable;
    const-string v3, "accept :: "

    invoke-virtual {p0, v3, v2}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1260
    new-instance v3, Lcom/android/ims/ImsException;

    const-string v4, "accept()"

    invoke-direct {v3, v4, v2, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "callType":I
    .end local p2    # "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    throw v3

    .line 1252
    .end local v2    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "callType":I
    .restart local p2    # "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    :cond_72
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call to answer"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "callType":I
    .end local p2    # "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    throw v1

    .line 1277
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "callType":I
    .restart local p2    # "profile":Landroid/telephony/ims/ImsStreamMediaProfile;
    :catchall_7c
    move-exception v1

    monitor-exit v0
    :try_end_7e
    .catchall {:try_start_3a .. :try_end_7e} :catchall_7c

    throw v1
.end method

.method public blacklist attachSession(Landroid/telephony/ims/ImsCallSession;)V
    .registers 6
    .param p1, "session"    # Landroid/telephony/ims/ImsCallSession;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "attachSession :: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1159
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1160
    :try_start_19
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_1b
    .catchall {:try_start_19 .. :try_end_1b} :catchall_37

    .line 1163
    :try_start_1b
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->createCallSessionListener()Landroid/telephony/ims/ImsCallSession$Listener;

    move-result-object v2

    iget-object v3, p0, Lcom/android/ims/ImsCall;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/telephony/ims/ImsCallSession;->setListener(Landroid/telephony/ims/ImsCallSession$Listener;Ljava/util/concurrent/Executor;)V
    :try_end_2a
    .catchall {:try_start_1b .. :try_end_2a} :catchall_2b

    .line 1167
    goto :goto_35

    .line 1164
    :catchall_2b
    move-exception v1

    .line 1165
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_2c
    const-string v2, "attachSession :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1166
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/android/ims/ImsCall;->throwImsException(Ljava/lang/Throwable;I)V

    .line 1168
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_35
    monitor-exit v0

    .line 1169
    return-void

    .line 1168
    :catchall_37
    move-exception v1

    monitor-exit v0
    :try_end_39
    .catchall {:try_start_2c .. :try_end_39} :catchall_37

    throw v1
.end method

.method public blacklist callSessionNotifyAnbr(III)V
    .registers 6
    .param p1, "mediaType"    # I
    .param p2, "direction"    # I
    .param p3, "bitsPerSecond"    # I

    .line 922
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 923
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_d

    .line 924
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1, p2, p3}, Landroid/telephony/ims/ImsCallSession;->callSessionNotifyAnbr(III)V

    goto :goto_12

    .line 926
    :cond_d
    const-string v1, "callSessionNotifyAnbr : session - null"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 928
    :goto_12
    monitor-exit v0

    .line 929
    return-void

    .line 928
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method protected blacklist checkIfConferenceMerge(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 2
    .param p1, "reasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;

    .line 4039
    return-void
.end method

.method public blacklist checkIfRemoteUserIsSame(Ljava/lang/String;)Z
    .registers 5
    .param p1, "userId"    # Ljava/lang/String;

    .line 738
    if-nez p1, :cond_4

    .line 739
    const/4 v0, 0x0

    return v0

    .line 742
    :cond_4
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v1, "remote_uri"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist close()V
    .registers 4

    .line 715
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 716
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    .line 717
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->close()V

    .line 718
    iput-object v2, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    goto :goto_15

    .line 720
    :cond_10
    const-string v1, "close :: Cannot close Null call session!"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 723
    :goto_15
    iput-object v2, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 724
    iput-object v2, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 725
    iput-object v2, p0, Lcom/android/ims/ImsCall;->mLastReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 726
    iput-object v2, p0, Lcom/android/ims/ImsCall;->mMediaSession:Lcom/android/ims/internal/ImsStreamMediaSession;

    .line 727
    monitor-exit v0

    .line 728
    return-void

    .line 727
    :catchall_1f
    move-exception v1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method public blacklist conferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V
    .registers 5
    .param p1, "state"    # Landroid/telephony/ims/ImsConferenceState;

    .line 3605
    monitor-enter p0

    .line 3606
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->notifyConferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V

    .line 3607
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    .line 3608
    .local v0, "listener":Lcom/android/ims/ImsCall$Listener;
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_14

    .line 3610
    if-eqz v0, :cond_13

    .line 3612
    :try_start_9
    invoke-virtual {v0, p0, p1}, Lcom/android/ims/ImsCall$Listener;->onCallConferenceStateUpdated(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsConferenceState;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    .line 3615
    goto :goto_13

    .line 3613
    :catchall_d
    move-exception v1

    .line 3614
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "callSessionConferenceStateUpdated :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3617
    .end local v1    # "t":Ljava/lang/Throwable;
    :cond_13
    :goto_13
    return-void

    .line 3608
    .end local v0    # "listener":Lcom/android/ims/ImsCall$Listener;
    :catchall_14
    move-exception v0

    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v0
.end method

.method public blacklist consultativeTransfer(Lcom/android/ims/ImsCall;)V
    .registers 7
    .param p1, "transferToImsCall"    # Lcom/android/ims/ImsCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "consultativeTransfer :: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", other call="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1371
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1372
    :try_start_25
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_27
    .catchall {:try_start_25 .. :try_end_27} :catchall_4e

    if-eqz v1, :cond_44

    .line 1378
    :try_start_29
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {p1}, Lcom/android/ims/ImsCall;->getSession()Landroid/telephony/ims/ImsCallSession;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsCallSession;->transfer(Landroid/telephony/ims/ImsCallSession;)V
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_35

    .line 1382
    nop

    .line 1383
    :try_start_33
    monitor-exit v0

    .line 1384
    return-void

    .line 1379
    :catchall_35
    move-exception v1

    .line 1380
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "consultativeTransfer :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1381
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "consultativeTransfer()"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "transferToImsCall":Lcom/android/ims/ImsCall;
    throw v2

    .line 1373
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "transferToImsCall":Lcom/android/ims/ImsCall;
    :cond_44
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call to transfer"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "transferToImsCall":Lcom/android/ims/ImsCall;
    throw v1

    .line 1383
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "transferToImsCall":Lcom/android/ims/ImsCall;
    :catchall_4e
    move-exception v1

    monitor-exit v0
    :try_end_50
    .catchall {:try_start_33 .. :try_end_50} :catchall_4e

    throw v1
.end method

.method protected blacklist copyCallProfileIfNecessary(Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 3
    .param p1, "profile"    # Landroid/telephony/ims/ImsStreamMediaProfile;

    .line 4035
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v0, v0, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v0, p1}, Landroid/telephony/ims/ImsStreamMediaProfile;->copyFrom(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 4036
    return-void
.end method

.method protected blacklist createCallSessionListener()Landroid/telephony/ims/ImsCallSession$Listener;
    .registers 2

    .line 1922
    new-instance v0, Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;

    invoke-direct {v0, p0}, Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;-><init>(Lcom/android/ims/ImsCall;)V

    iput-object v0, p0, Lcom/android/ims/ImsCall;->mImsCallSessionListenerProxy:Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;

    .line 1923
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mImsCallSessionListenerProxy:Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;

    return-object v0
.end method

.method protected blacklist createNewCall(Landroid/telephony/ims/ImsCallSession;Landroid/telephony/ims/ImsCallProfile;)Lcom/android/ims/ImsCall;
    .registers 5
    .param p1, "session"    # Landroid/telephony/ims/ImsCallSession;
    .param p2, "profile"    # Landroid/telephony/ims/ImsCallProfile;

    .line 1943
    new-instance v0, Lcom/android/ims/ImsCall;

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p2}, Lcom/android/ims/ImsCall;-><init>(Landroid/content/Context;Landroid/telephony/ims/ImsCallProfile;)V

    .line 1946
    .local v0, "call":Lcom/android/ims/ImsCall;
    :try_start_7
    invoke-virtual {v0, p1}, Lcom/android/ims/ImsCall;->attachSession(Landroid/telephony/ims/ImsCallSession;)V
    :try_end_a
    .catch Lcom/android/ims/ImsException; {:try_start_7 .. :try_end_a} :catch_b

    .line 1952
    goto :goto_11

    .line 1947
    :catch_b
    move-exception v1

    .line 1948
    .local v1, "e":Lcom/android/ims/ImsException;
    nop

    .line 1949
    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->close()V

    .line 1950
    const/4 v0, 0x0

    .line 1956
    .end local v1    # "e":Lcom/android/ims/ImsException;
    :goto_11
    return-object v0
.end method

.method public greylist-max-r deflect(Ljava/lang/String;)V
    .registers 7
    .param p1, "number"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deflect :: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ImsCall"

    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1290
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1291
    :try_start_2b
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_2d
    .catchall {:try_start_2b .. :try_end_2d} :catchall_50

    if-eqz v1, :cond_46

    .line 1297
    :try_start_2f
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->deflect(Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_2f .. :try_end_34} :catchall_37

    .line 1301
    nop

    .line 1302
    :try_start_35
    monitor-exit v0

    .line 1303
    return-void

    .line 1298
    :catchall_37
    move-exception v1

    .line 1299
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "deflect :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1300
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "deflect()"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "number":Ljava/lang/String;
    throw v2

    .line 1292
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "number":Ljava/lang/String;
    :cond_46
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call to deflect"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "number":Ljava/lang/String;
    throw v1

    .line 1302
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "number":Ljava/lang/String;
    :catchall_50
    move-exception v1

    monitor-exit v0
    :try_end_52
    .catchall {:try_start_35 .. :try_end_52} :catchall_50

    throw v1
.end method

.method public blacklist equalsTo(Lcom/android/ims/internal/ICall;)Z
    .registers 4
    .param p1, "call"    # Lcom/android/ims/internal/ICall;

    .line 753
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 754
    return v0

    .line 757
    :cond_4
    instance-of v1, p1, Lcom/android/ims/ImsCall;

    if-eqz v1, :cond_d

    .line 758
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 761
    :cond_d
    return v0
.end method

.method public blacklist extendToConference([Ljava/lang/String;)V
    .registers 6
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1669
    const-string v0, "extendToConference ::"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1671
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isOnHold()Z

    move-result v0

    const/16 v1, 0x66

    if-eqz v0, :cond_1e

    .line 1672
    sget-boolean v0, Lcom/android/ims/ImsCall;->DBG:Z

    if-eqz v0, :cond_16

    .line 1673
    const-string v0, "extendToConference :: call is on hold"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1675
    :cond_16
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v2, "Not in a call to extend a call to conference"

    invoke-direct {v0, v2, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v0

    .line 1679
    :cond_1e
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1680
    :try_start_21
    iget v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    if-nez v2, :cond_42

    .line 1689
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_33

    .line 1695
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->extendToConference([Ljava/lang/String;)V

    .line 1696
    const/4 v1, 0x5

    iput v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1697
    monitor-exit v0

    .line 1698
    return-void

    .line 1690
    :cond_33
    const-string v1, "extendToConference :: "

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1691
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "participants":[Ljava/lang/String;
    throw v1

    .line 1682
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "participants":[Ljava/lang/String;
    :cond_42
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "extendToConference :: update is in progress; request="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1683
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->updateRequestToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1682
    invoke-virtual {p0, v2}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1685
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Call update is in progress"

    invoke-direct {v2, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "participants":[Ljava/lang/String;
    throw v2

    .line 1697
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "participants":[Ljava/lang/String;
    :catchall_66
    move-exception v1

    monitor-exit v0
    :try_end_68
    .catchall {:try_start_21 .. :try_end_68} :catchall_66

    throw v1
.end method

.method public blacklist getCallExtra(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 934
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 936
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_28

    if-eqz v1, :cond_1e

    .line 942
    :try_start_7
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v0

    return-object v1

    .line 943
    :catchall_f
    move-exception v1

    .line 944
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "getCallExtra :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 945
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getCallExtra()"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "name":Ljava/lang/String;
    throw v2

    .line 937
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "name":Ljava/lang/String;
    :cond_1e
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "name":Ljava/lang/String;
    throw v1

    .line 947
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_d .. :try_end_2a} :catchall_28

    throw v1
.end method

.method public blacklist getCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .registers 3

    .line 774
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 775
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    monitor-exit v0

    return-object v1

    .line 776
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist getCallSession()Landroid/telephony/ims/ImsCallSession;
    .registers 3

    .line 893
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 894
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    monitor-exit v0

    return-object v1

    .line 895
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist getConferenceParticipants()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/ims/internal/ConferenceParticipant;",
            ">;"
        }
    .end annotation

    .line 857
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 858
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getConferenceParticipants :: mConferenceParticipants"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 860
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-nez v1, :cond_22

    .line 861
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 863
    :cond_22
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 864
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    monitor-exit v0

    return-object v1

    .line 866
    :cond_32
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 867
    :catchall_3b
    move-exception v1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3b

    throw v1
.end method

.method public blacklist getImsCallSessionListenerProxy()Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;
    .registers 2

    .line 1931
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mImsCallSessionListenerProxy:Lcom/android/ims/ImsCall$ImsCallSessionListenerProxy;

    return-object v0
.end method

.method public blacklist getLastReasonInfo()Landroid/telephony/ims/ImsReasonInfo;
    .registers 3

    .line 956
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 957
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mLastReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    monitor-exit v0

    return-object v1

    .line 958
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist getListener()Lcom/android/ims/ImsCall$Listener;
    .registers 2

    .line 1939
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method public blacklist getLocalCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 799
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 800
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_28

    if-eqz v1, :cond_1e

    .line 806
    :try_start_7
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->getLocalCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v0

    return-object v1

    .line 807
    :catchall_f
    move-exception v1

    .line 808
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "getLocalCallProfile :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 809
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getLocalCallProfile()"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v2

    .line 801
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :cond_1e
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 811
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_d .. :try_end_2a} :catchall_28

    throw v1
.end method

.method public blacklist getMediaSession()Lcom/android/ims/internal/ImsStreamMediaSession;
    .registers 3

    .line 906
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 907
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMediaSession:Lcom/android/ims/internal/ImsStreamMediaSession;

    monitor-exit v0

    return-object v1

    .line 908
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist getNetworkType()I
    .registers 6

    .line 3951
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 3952
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 3953
    monitor-exit v0

    return v2

    .line 3955
    :cond_a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v3, "android.telephony.ims.extra.CALL_NETWORK_TYPE"

    invoke-virtual {v1, v3, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraInt(Ljava/lang/String;I)I

    move-result v1

    .line 3957
    .local v1, "networkType":I
    if-nez v1, :cond_37

    .line 3959
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v3, "CallRadioTech"

    invoke-virtual {v2, v3}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3960
    .local v2, "oldRatType":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 3961
    iget-object v3, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v4, "callRadioTech"

    invoke-virtual {v3, v4}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_39

    move-object v2, v3

    .line 3964
    :cond_2b
    :try_start_2b
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 3965
    .local v3, "oldRatTypeConverted":I
    invoke-static {v3}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v4
    :try_end_33
    .catch Ljava/lang/NumberFormatException; {:try_start_2b .. :try_end_33} :catch_35
    .catchall {:try_start_2b .. :try_end_33} :catchall_39

    move v1, v4

    .line 3968
    .end local v3    # "oldRatTypeConverted":I
    goto :goto_37

    .line 3966
    :catch_35
    move-exception v3

    .line 3967
    .local v3, "e":Ljava/lang/NumberFormatException;
    const/4 v1, 0x0

    .line 3970
    .end local v2    # "oldRatType":Ljava/lang/String;
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_37
    :goto_37
    :try_start_37
    monitor-exit v0

    return v1

    .line 3971
    .end local v1    # "networkType":I
    :catchall_39
    move-exception v1

    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_39

    throw v1
.end method

.method public blacklist getProposedCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .registers 3

    .line 841
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 842
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isInCall()Z

    move-result v1

    if-nez v1, :cond_c

    .line 843
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 846
    :cond_c
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    monitor-exit v0

    return-object v1

    .line 847
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public blacklist getRemoteCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 820
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 821
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_28

    if-eqz v1, :cond_1e

    .line 827
    :try_start_7
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->getRemoteCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v1
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v0

    return-object v1

    .line 828
    :catchall_f
    move-exception v1

    .line 829
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "getRemoteCallProfile :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 830
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getRemoteCallProfile()"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v2

    .line 822
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :cond_1e
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 832
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_d .. :try_end_2a} :catchall_28

    throw v1
.end method

.method public blacklist getSession()Landroid/telephony/ims/ImsCallSession;
    .registers 3

    .line 2214
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 2215
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    monitor-exit v0

    return-object v1

    .line 2216
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist getState()I
    .registers 3

    .line 877
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 878
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-nez v1, :cond_a

    .line 879
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 882
    :cond_a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->getState()I

    move-result v1

    monitor-exit v0

    return v1

    .line 883
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public blacklist hasPendingUpdate()Z
    .registers 3

    .line 967
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 968
    :try_start_3
    iget v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    monitor-exit v0

    return v1

    .line 969
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public blacklist hold()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1439
    const-string v0, "hold :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1441
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isOnHold()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1442
    sget-boolean v0, Lcom/android/ims/ImsCall;->DBG:Z

    if-eqz v0, :cond_14

    .line 1443
    const-string v0, "hold :: call is already on hold"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1445
    :cond_14
    return-void

    .line 1448
    :cond_15
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1449
    :try_start_18
    iget v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    if-nez v1, :cond_3a

    .line 1456
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_30

    .line 1463
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 1464
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-direct {p0}, Lcom/android/ims/ImsCall;->createHoldMediaProfile()Landroid/telephony/ims/ImsStreamMediaProfile;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/telephony/ims/ImsCallSession;->hold(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 1465
    iput v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1466
    monitor-exit v0

    .line 1467
    return-void

    .line 1457
    :cond_30
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 1450
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :cond_3a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hold :: update is in progress; request="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1451
    invoke-virtual {p0, v2}, Lcom/android/ims/ImsCall;->updateRequestToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1450
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1452
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "Call update is in progress"

    const/16 v3, 0x66

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 1466
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :catchall_60
    move-exception v1

    monitor-exit v0
    :try_end_62
    .catchall {:try_start_18 .. :try_end_62} :catchall_60

    throw v1
.end method

.method public blacklist inviteParticipants([Ljava/lang/String;)V
    .registers 6
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1705
    const-string v0, "inviteParticipants ::"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1707
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1708
    :try_start_8
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_13

    .line 1714
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->inviteParticipants([Ljava/lang/String;)V

    .line 1715
    monitor-exit v0

    .line 1716
    return-void

    .line 1709
    :cond_13
    const-string v1, "inviteParticipants :: "

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1710
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "participants":[Ljava/lang/String;
    throw v1

    .line 1715
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "participants":[Ljava/lang/String;
    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_22

    throw v1
.end method

.method public blacklist isCallSessionMergePending()Z
    .registers 2

    .line 3733
    iget-boolean v0, p0, Lcom/android/ims/ImsCall;->mCallSessionMergePending:Z

    return v0
.end method

.method public blacklist isConferenceHost()Z
    .registers 3

    .line 1041
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1042
    :try_start_3
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultiparty()Z

    move-result v1

    if-eqz v1, :cond_f

    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mIsConferenceHost:Z

    if-eqz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    monitor-exit v0

    return v1

    .line 1043
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public blacklist isCrossSimCall()Z
    .registers 5

    .line 3982
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 3983
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 3984
    monitor-exit v0

    return v2

    .line 3986
    :cond_a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v3, "android.telephony.ims.extra.IS_CROSS_SIM_CALL"

    invoke-virtual {v1, v3, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 3989
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public blacklist isInCall()Z
    .registers 3

    .line 989
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 990
    :try_start_3
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    monitor-exit v0

    return v1

    .line 991
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method protected blacklist isMergeHost()Z
    .registers 2

    .line 3715
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method protected blacklist isMergePeer()Z
    .registers 2

    .line 3724
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist isMergeRequestedByConf()Z
    .registers 3

    .line 2193
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 2194
    :try_start_3
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mMergeRequestedByConference:Z

    monitor-exit v0

    return v1

    .line 2195
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist isMerged()Z
    .registers 2

    .line 1060
    iget-boolean v0, p0, Lcom/android/ims/ImsCall;->mIsMerged:Z

    return v0
.end method

.method public greylist-max-r isMultiparty()Z
    .registers 3

    .line 1023
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1024
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-nez v1, :cond_a

    .line 1025
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 1028
    :cond_a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->isMultiparty()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 1029
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public blacklist isMultipartyEx()Z
    .registers 2

    .line 4055
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultiparty()Z

    move-result v0

    return v0
.end method

.method public blacklist isMuted()Z
    .registers 3

    .line 1000
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1001
    :try_start_3
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mMute:Z

    monitor-exit v0

    return v1

    .line 1002
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist isOnHold()Z
    .registers 3

    .line 1011
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1012
    :try_start_3
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mHold:Z

    monitor-exit v0

    return v1

    .line 1013
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist isPendingHold()Z
    .registers 4

    .line 978
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 979
    :try_start_3
    iget v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_9

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    monitor-exit v0

    return v2

    .line 980
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public blacklist isVideoCall()Z
    .registers 3

    .line 3922
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 3923
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallProfile;->isVideoCall()Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x1

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    monitor-exit v0

    return v1

    .line 3924
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public blacklist isWifiCall()Z
    .registers 5

    .line 3938
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 3939
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 3940
    monitor-exit v0

    return v2

    .line 3942
    :cond_a
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->getNetworkType()I

    move-result v1

    const/16 v3, 0x12

    if-ne v1, v3, :cond_13

    const/4 v2, 0x1

    :cond_13
    monitor-exit v0

    return v2

    .line 3943
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v1
.end method

.method protected blacklist logd(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 4005
    const-string v0, "ImsCall"

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->appendImsCallInfoToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4006
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 4021
    const-string v0, "ImsCall"

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->appendImsCallInfoToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4022
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 4030
    const-string v0, "ImsCall"

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->appendImsCallInfoToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 4031
    return-void
.end method

.method protected blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 3997
    const-string v0, "ImsCall"

    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->appendImsCallInfoToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3998
    return-void
.end method

.method public blacklist merge(Lcom/android/ims/ImsCall;)V
    .registers 5
    .param p1, "bgCall"    # Lcom/android/ims/ImsCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1595
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "merge(1) :: bgImsCall="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1597
    if-eqz p1, :cond_51

    .line 1602
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1604
    const/4 v1, 0x1

    :try_start_1c
    invoke-direct {p0, v1}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1605
    invoke-direct {p1, v1}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 1607
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-virtual {p1}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v2

    if-eqz v2, :cond_34

    :cond_2e
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v2

    if-eqz v2, :cond_38

    .line 1613
    :cond_34
    invoke-direct {p0, p1}, Lcom/android/ims/ImsCall;->setMergePeer(Lcom/android/ims/ImsCall;)V

    goto :goto_3b

    .line 1616
    :cond_38
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsCall;->setMergeHost(Lcom/android/ims/ImsCall;)V

    .line 1618
    :goto_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_1c .. :try_end_3c} :catchall_4e

    .line 1620
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v0

    if-eqz v0, :cond_45

    .line 1621
    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mMergeRequestedByConference:Z

    goto :goto_4a

    .line 1623
    :cond_45
    const-string v0, "merge : mMergeRequestedByConference not set"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1625
    :goto_4a
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->merge()V

    .line 1626
    return-void

    .line 1618
    :catchall_4e
    move-exception v1

    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    throw v1

    .line 1598
    :cond_51
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v1, "No background call"

    const/16 v2, 0x65

    invoke-direct {v0, v1, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public blacklist processMergeComplete()V
    .registers 8

    .line 2226
    const-string v0, "processMergeComplete :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2230
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMergeHost()Z

    move-result v0

    if-nez v0, :cond_11

    .line 2231
    const-string v0, "processMergeComplete :: We are not the merge host!"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 2232
    return-void

    .line 2236
    :cond_11
    const/4 v0, 0x0

    .line 2241
    .local v0, "swapRequired":Z
    monitor-enter p0

    .line 2242
    :try_start_13
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultipartyEx()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2f

    .line 2243
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2246
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mMergeRequestedByConference:Z

    if-nez v1, :cond_25

    .line 2249
    iput-boolean v3, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 2250
    const/4 v0, 0x1

    .line 2252
    :cond_25
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {v1, v3}, Lcom/android/ims/ImsCall;->markCallAsMerged(Z)V

    .line 2253
    move-object v1, p0

    .line 2254
    .local v1, "finalHostCall":Lcom/android/ims/ImsCall;
    iget-object v3, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .local v3, "finalPeerCall":Lcom/android/ims/ImsCall;
    goto/16 :goto_ea

    .line 2261
    .end local v1    # "finalHostCall":Lcom/android/ims/ImsCall;
    .end local v3    # "finalPeerCall":Lcom/android/ims/ImsCall;
    :cond_2f
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    if-nez v1, :cond_3a

    .line 2262
    const-string v1, "processMergeComplete :: No transient session!"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 2263
    monitor-exit p0

    return-void

    .line 2265
    :cond_3a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-nez v1, :cond_45

    .line 2266
    const-string v1, "processMergeComplete :: No merge peer!"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 2267
    monitor-exit p0

    return-void

    .line 2272
    :cond_45
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    .line 2273
    .local v1, "transientConferenceSession":Landroid/telephony/ims/ImsCallSession;
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    .line 2277
    invoke-virtual {v1, v4, v4}, Landroid/telephony/ims/ImsCallSession;->setListener(Landroid/telephony/ims/ImsCallSession$Listener;Ljava/util/concurrent/Executor;)V

    .line 2287
    iget-object v4, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-static {v4}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v4

    if-eqz v4, :cond_8c

    iget-object v4, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-virtual {v4}, Lcom/android/ims/ImsCall;->getCallSession()Landroid/telephony/ims/ImsCallSession;

    move-result-object v4

    invoke-static {v4}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v4

    if-nez v4, :cond_8c

    .line 2296
    iget-object v4, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    iput-boolean v3, v4, Lcom/android/ims/ImsCall;->mHold:Z

    .line 2297
    iput-boolean v2, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 2298
    iget-object v4, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v4, :cond_79

    iget-object v4, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_79

    .line 2299
    iget-object v4, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    iget-object v5, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object v5, v4, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 2308
    :cond_79
    iget-object v4, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 2309
    .local v4, "finalHostCall":Lcom/android/ims/ImsCall;
    move-object v5, p0

    .line 2310
    .local v5, "finalPeerCall":Lcom/android/ims/ImsCall;
    const/4 v0, 0x1

    .line 2311
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2312
    iget-object v6, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-virtual {v6, v3}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2314
    const-string v3, "processMergeComplete :: transient will transfer to merge peer"

    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    move-object v3, v5

    goto :goto_ca

    .line 2316
    .end local v4    # "finalHostCall":Lcom/android/ims/ImsCall;
    .end local v5    # "finalPeerCall":Lcom/android/ims/ImsCall;
    :cond_8c
    iget-object v4, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-static {v4}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v4

    if-nez v4, :cond_b3

    iget-object v4, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 2317
    invoke-virtual {v4}, Lcom/android/ims/ImsCall;->getCallSession()Landroid/telephony/ims/ImsCallSession;

    move-result-object v4

    invoke-static {v4}, Lcom/android/ims/ImsCall;->isSessionAlive(Landroid/telephony/ims/ImsCallSession;)Z

    move-result v4

    if-eqz v4, :cond_b3

    .line 2322
    move-object v4, p0

    .line 2323
    .restart local v4    # "finalHostCall":Lcom/android/ims/ImsCall;
    iget-object v5, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 2324
    .restart local v5    # "finalPeerCall":Lcom/android/ims/ImsCall;
    const/4 v0, 0x0

    .line 2325
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2326
    iget-object v6, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-virtual {v6, v3}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2328
    const-string v3, "processMergeComplete :: transient will stay with the merge host"

    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    move-object v3, v5

    goto :goto_ca

    .line 2335
    .end local v4    # "finalHostCall":Lcom/android/ims/ImsCall;
    .end local v5    # "finalPeerCall":Lcom/android/ims/ImsCall;
    :cond_b3
    move-object v4, p0

    .line 2336
    .restart local v4    # "finalHostCall":Lcom/android/ims/ImsCall;
    iget-object v5, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 2337
    .restart local v5    # "finalPeerCall":Lcom/android/ims/ImsCall;
    iget-object v6, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {v6, v3}, Lcom/android/ims/ImsCall;->markCallAsMerged(Z)V

    .line 2338
    const/4 v0, 0x0

    .line 2339
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2340
    iget-object v3, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-virtual {v3, v2}, Lcom/android/ims/ImsCall;->setIsMerged(Z)V

    .line 2342
    const-string v3, "processMergeComplete :: transient will stay with us (I\'m the host)."

    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    move-object v3, v5

    .line 2347
    .end local v5    # "finalPeerCall":Lcom/android/ims/ImsCall;
    .restart local v3    # "finalPeerCall":Lcom/android/ims/ImsCall;
    :goto_ca
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "processMergeComplete :: call="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is the final host"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2352
    invoke-virtual {v4, v1}, Lcom/android/ims/ImsCall;->setTransientSessionAsPrimary(Landroid/telephony/ims/ImsCallSession;)V

    move-object v1, v4

    .line 2355
    .end local v4    # "finalHostCall":Lcom/android/ims/ImsCall;
    .local v1, "finalHostCall":Lcom/android/ims/ImsCall;
    :goto_ea
    iget-object v4, v1, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    .line 2357
    .local v4, "listener":Lcom/android/ims/ImsCall$Listener;
    invoke-static {v3}, Lcom/android/ims/ImsCall;->updateCallProfile(Lcom/android/ims/ImsCall;)V

    .line 2358
    invoke-static {v1}, Lcom/android/ims/ImsCall;->updateCallProfile(Lcom/android/ims/ImsCall;)V

    .line 2361
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->clearMergeInfo()V

    .line 2365
    invoke-direct {v3}, Lcom/android/ims/ImsCall;->notifySessionTerminatedDuringMerge()V

    .line 2368
    invoke-direct {v1}, Lcom/android/ims/ImsCall;->clearSessionTerminationFlags()V

    .line 2374
    iput-boolean v2, v1, Lcom/android/ims/ImsCall;->mIsConferenceHost:Z

    .line 2375
    monitor-exit p0
    :try_end_fe
    .catchall {:try_start_13 .. :try_end_fe} :catchall_123

    .line 2376
    if-eqz v4, :cond_122

    .line 2381
    :try_start_100
    invoke-virtual {v4, v1, v3, v0}, Lcom/android/ims/ImsCall$Listener;->onCallMerged(Lcom/android/ims/ImsCall;Lcom/android/ims/ImsCall;Z)V
    :try_end_103
    .catchall {:try_start_100 .. :try_end_103} :catchall_104

    .line 2384
    goto :goto_10a

    .line 2382
    :catchall_104
    move-exception v2

    .line 2383
    .local v2, "t":Ljava/lang/Throwable;
    const-string v5, "processMergeComplete :: "

    invoke-virtual {p0, v5, v2}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2385
    .end local v2    # "t":Ljava/lang/Throwable;
    :goto_10a
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v2, :cond_122

    iget-object v2, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_122

    .line 2387
    :try_start_116
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mConferenceParticipants:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4, v1, v2}, Lcom/android/ims/ImsCall$Listener;->onConferenceParticipantsStateChanged(Lcom/android/ims/ImsCall;Ljava/util/List;)V
    :try_end_11b
    .catchall {:try_start_116 .. :try_end_11b} :catchall_11c

    .line 2391
    goto :goto_122

    .line 2389
    :catchall_11c
    move-exception v2

    .line 2390
    .restart local v2    # "t":Ljava/lang/Throwable;
    const-string v5, "processMergeComplete :: "

    invoke-virtual {p0, v5, v2}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2394
    .end local v2    # "t":Ljava/lang/Throwable;
    :cond_122
    :goto_122
    return-void

    .line 2375
    .end local v1    # "finalHostCall":Lcom/android/ims/ImsCall;
    .end local v3    # "finalPeerCall":Lcom/android/ims/ImsCall;
    .end local v4    # "listener":Lcom/android/ims/ImsCall$Listener;
    :catchall_123
    move-exception v1

    :try_start_124
    monitor-exit p0
    :try_end_125
    .catchall {:try_start_124 .. :try_end_125} :catchall_123

    throw v1
.end method

.method protected blacklist processMergeFailed(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 6
    .param p1, "reasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;

    .line 2459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "processMergeFailed :: reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 2462
    monitor-enter p0

    .line 2465
    :try_start_17
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMergeHost()Z

    move-result v0

    if-nez v0, :cond_24

    .line 2466
    const-string v0, "processMergeFailed :: We are not the merge host!"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 2467
    monitor-exit p0

    return-void

    .line 2471
    :cond_24
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v0, :cond_30

    .line 2472
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/telephony/ims/ImsCallSession;->setListener(Landroid/telephony/ims/ImsCallSession$Listener;Ljava/util/concurrent/Executor;)V

    .line 2473
    iput-object v1, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    .line 2476
    :cond_30
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    .line 2480
    .local v0, "listener":Lcom/android/ims/ImsCall$Listener;
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/android/ims/ImsCall;->markCallAsMerged(Z)V

    .line 2481
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 2482
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->notifySessionTerminatedDuringMerge()V

    .line 2485
    iget-object v3, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    if-eqz v3, :cond_51

    .line 2486
    iget-object v3, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {v3, v1}, Lcom/android/ims/ImsCall;->markCallAsMerged(Z)V

    .line 2487
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {v1, v2}, Lcom/android/ims/ImsCall;->setCallSessionMergePending(Z)V

    .line 2488
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    invoke-direct {v1}, Lcom/android/ims/ImsCall;->notifySessionTerminatedDuringMerge()V

    goto :goto_56

    .line 2490
    :cond_51
    const-string v1, "processMergeFailed :: No merge peer!"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 2494
    :goto_56
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->clearMergeInfo()V

    .line 2495
    monitor-exit p0
    :try_end_5a
    .catchall {:try_start_17 .. :try_end_5a} :catchall_67

    .line 2496
    if-eqz v0, :cond_66

    .line 2498
    :try_start_5c
    invoke-virtual {v0, p0, p1}, Lcom/android/ims/ImsCall$Listener;->onCallMergeFailed(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsReasonInfo;)V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    .line 2501
    goto :goto_66

    .line 2499
    :catchall_60
    move-exception v1

    .line 2500
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "processMergeFailed :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2504
    .end local v1    # "t":Ljava/lang/Throwable;
    :cond_66
    :goto_66
    return-void

    .line 2495
    .end local v0    # "listener":Lcom/android/ims/ImsCall$Listener;
    :catchall_67
    move-exception v0

    :try_start_68
    monitor-exit p0
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw v0
.end method

.method public greylist-max-r reject(I)V
    .registers 5
    .param p1, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reject :: reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1316
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1317
    :try_start_19
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_22

    .line 1318
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->reject(I)V

    .line 1321
    :cond_22
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    if-eqz v1, :cond_36

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-eqz v1, :cond_36

    .line 1322
    sget-boolean v1, Lcom/android/ims/ImsCall;->DBG:Z

    if-eqz v1, :cond_33

    .line 1323
    const-string v1, "reject :: call profile is not updated; destroy it..."

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1326
    :cond_33
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/ims/ImsCall;->mProposedCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 1330
    :cond_36
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    if-eqz v1, :cond_42

    iget v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_42

    .line 1331
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1333
    :cond_42
    monitor-exit v0

    .line 1334
    return-void

    .line 1333
    :catchall_44
    move-exception v1

    monitor-exit v0
    :try_end_46
    .catchall {:try_start_19 .. :try_end_46} :catchall_44

    throw v1
.end method

.method public blacklist removeParticipants([Ljava/lang/String;)V
    .registers 6
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1723
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeParticipants :: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1724
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1725
    :try_start_1b
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_26

    .line 1731
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->removeParticipants([Ljava/lang/String;)V

    .line 1733
    monitor-exit v0

    .line 1734
    return-void

    .line 1726
    :cond_26
    const-string v1, "removeParticipants :: "

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1727
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "participants":[Ljava/lang/String;
    throw v1

    .line 1733
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "participants":[Ljava/lang/String;
    :catchall_35
    move-exception v1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_1b .. :try_end_37} :catchall_35

    throw v1
.end method

.method protected blacklist resetConferenceMergingFlag()V
    .registers 1

    .line 4049
    return-void
.end method

.method public blacklist resetIsMergeRequestedByConf(Z)V
    .registers 4
    .param p1, "value"    # Z

    .line 2203
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 2204
    :try_start_3
    iput-boolean p1, p0, Lcom/android/ims/ImsCall;->mMergeRequestedByConference:Z

    .line 2205
    monitor-exit v0

    .line 2206
    return-void

    .line 2205
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist resume()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1476
    const-string v0, "resume :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1478
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isOnHold()Z

    move-result v0

    if-nez v0, :cond_15

    .line 1479
    sget-boolean v0, Lcom/android/ims/ImsCall;->DBG:Z

    if-eqz v0, :cond_14

    .line 1480
    const-string v0, "resume :: call is not being held"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1482
    :cond_14
    return-void

    .line 1485
    :cond_15
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1486
    :try_start_18
    iget v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    if-nez v1, :cond_3d

    .line 1493
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_2e

    .line 1501
    const/4 v1, 0x3

    iput v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1502
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-direct {p0}, Lcom/android/ims/ImsCall;->createResumeMediaProfile()Landroid/telephony/ims/ImsStreamMediaProfile;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsCallSession;->resume(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 1503
    monitor-exit v0

    .line 1504
    return-void

    .line 1494
    :cond_2e
    const-string v1, "resume :: "

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1495
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 1487
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :cond_3d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resume :: update is in progress; request="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1488
    invoke-virtual {p0, v2}, Lcom/android/ims/ImsCall;->updateRequestToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1487
    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1489
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "Call update is in progress"

    const/16 v3, 0x66

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    throw v1

    .line 1503
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    :catchall_63
    move-exception v1

    monitor-exit v0
    :try_end_65
    .catchall {:try_start_18 .. :try_end_65} :catchall_63

    throw v1
.end method

.method public blacklist sendDtmf(CLandroid/os/Message;)V
    .registers 5
    .param p1, "c"    # C
    .param p2, "result"    # Landroid/os/Message;

    .line 1745
    const-string v0, "sendDtmf :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1747
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1748
    :try_start_8
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_11

    .line 1749
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1, p2}, Landroid/telephony/ims/ImsCallSession;->sendDtmf(CLandroid/os/Message;)V

    .line 1751
    :cond_11
    monitor-exit v0

    .line 1752
    return-void

    .line 1751
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public blacklist sendRtpHeaderExtensions(Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/telephony/ims/RtpHeaderExtension;",
            ">;)V"
        }
    .end annotation

    .line 1898
    .local p1, "rtpHeaderExtensions":Ljava/util/Set;, "Ljava/util/Set<Landroid/telephony/ims/RtpHeaderExtension;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendRtpHeaderExtensions; extensionsSent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1899
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1900
    :try_start_1d
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-nez v1, :cond_26

    .line 1901
    const-string v1, "sendRtpHeaderExtensions::no session"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1903
    :cond_26
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->sendRtpHeaderExtensions(Ljava/util/Set;)V

    .line 1904
    monitor-exit v0

    .line 1905
    return-void

    .line 1904
    :catchall_2d
    move-exception v1

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1d .. :try_end_2f} :catchall_2d

    throw v1
.end method

.method public blacklist sendRttMessage(Ljava/lang/String;)V
    .registers 4
    .param p1, "rttMessage"    # Ljava/lang/String;

    .line 1804
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1805
    :try_start_3
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-nez v1, :cond_e

    .line 1806
    const-string v1, "sendRttMessage::no session, ignoring"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1807
    monitor-exit v0

    return-void

    .line 1809
    :cond_e
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-eqz v1, :cond_31

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    if-nez v1, :cond_19

    goto :goto_31

    .line 1813
    :cond_19
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->isRttCall()Z

    move-result v1

    if-nez v1, :cond_2a

    .line 1814
    const-string v1, "sendRttMessage::Not an rtt call, ignoring"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1815
    monitor-exit v0

    return-void

    .line 1817
    :cond_2a
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->sendRttMessage(Ljava/lang/String;)V

    .line 1818
    monitor-exit v0

    .line 1819
    return-void

    .line 1810
    :cond_31
    :goto_31
    const-string v1, "sendRttMessage:: no valid call profile, ignoring"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1811
    monitor-exit v0

    return-void

    .line 1818
    :catchall_38
    move-exception v1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_38

    throw v1
.end method

.method public blacklist sendRttModifyRequest(Z)V
    .registers 7
    .param p1, "rttOn"    # Z

    .line 1826
    const-string v0, "sendRttModifyRequest"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1828
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1829
    :try_start_8
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-nez v1, :cond_13

    .line 1830
    const-string v1, "sendRttModifyRequest::no session, ignoring"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1831
    monitor-exit v0

    return-void

    .line 1833
    :cond_13
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-eqz v1, :cond_67

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    if-nez v1, :cond_1e

    goto :goto_67

    .line 1837
    :cond_1e
    if-eqz p1, :cond_31

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->isRttCall()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 1838
    const-string v1, "sendRttModifyRequest::Already RTT call, ignoring request to turn on."

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1839
    monitor-exit v0

    return-void

    .line 1840
    :cond_31
    if-nez p1, :cond_44

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->isRttCall()Z

    move-result v1

    if-nez v1, :cond_44

    .line 1841
    const-string v1, "sendRttModifyRequest::Not RTT call, ignoring request to turn off."

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1842
    monitor-exit v0

    return-void

    .line 1845
    :cond_44
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 1846
    .local v1, "p":Landroid/os/Parcel;
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/telephony/ims/ImsCallProfile;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1847
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 1848
    new-instance v2, Landroid/telephony/ims/ImsCallProfile;

    invoke-direct {v2, v1}, Landroid/telephony/ims/ImsCallProfile;-><init>(Landroid/os/Parcel;)V

    .line 1849
    .local v2, "requestedProfile":Landroid/telephony/ims/ImsCallProfile;
    iget-object v4, v2, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    if-eqz p1, :cond_5c

    .line 1850
    const/4 v3, 0x1

    goto :goto_5d

    .line 1851
    :cond_5c
    nop

    .line 1849
    :goto_5d
    invoke-virtual {v4, v3}, Landroid/telephony/ims/ImsStreamMediaProfile;->setRttMode(I)V

    .line 1853
    iget-object v3, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v3, v2}, Landroid/telephony/ims/ImsCallSession;->sendRttModifyRequest(Landroid/telephony/ims/ImsCallProfile;)V

    .line 1854
    .end local v1    # "p":Landroid/os/Parcel;
    .end local v2    # "requestedProfile":Landroid/telephony/ims/ImsCallProfile;
    monitor-exit v0

    .line 1855
    return-void

    .line 1834
    :cond_67
    :goto_67
    const-string v1, "sendRttModifyRequest:: no valid call profile, ignoring"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1835
    monitor-exit v0

    return-void

    .line 1854
    :catchall_6e
    move-exception v1

    monitor-exit v0
    :try_end_70
    .catchall {:try_start_8 .. :try_end_70} :catchall_6e

    throw v1
.end method

.method public blacklist sendRttModifyResponse(Z)V
    .registers 4
    .param p1, "status"    # Z

    .line 1864
    const-string v0, "sendRttModifyResponse"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1866
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1867
    :try_start_8
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-nez v1, :cond_13

    .line 1868
    const-string v1, "sendRttModifyResponse::no session"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1869
    monitor-exit v0

    return-void

    .line 1871
    :cond_13
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    if-eqz v1, :cond_36

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    if-nez v1, :cond_1e

    goto :goto_36

    .line 1875
    :cond_1e
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsStreamMediaProfile;->isRttCall()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 1876
    const-string v1, "sendRttModifyResponse::Already RTT call, ignoring."

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1877
    monitor-exit v0

    return-void

    .line 1879
    :cond_2f
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->sendRttModifyResponse(Z)V

    .line 1880
    monitor-exit v0

    .line 1881
    return-void

    .line 1872
    :cond_36
    :goto_36
    const-string v1, "sendRttModifyResponse:: no valid call profile, ignoring"

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1873
    monitor-exit v0

    return-void

    .line 1880
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_8 .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method public blacklist sendUssd(Ljava/lang/String;)V
    .registers 6
    .param p1, "ussdMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1790
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendUssd :: ussdMessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1792
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1793
    :try_start_19
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_24

    .line 1799
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->sendUssd(Ljava/lang/String;)V

    .line 1800
    monitor-exit v0

    .line 1801
    return-void

    .line 1794
    :cond_24
    const-string v1, "sendUssd :: "

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1795
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "ussdMessage":Ljava/lang/String;
    throw v1

    .line 1800
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "ussdMessage":Ljava/lang/String;
    :catchall_33
    move-exception v1

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_19 .. :try_end_35} :catchall_33

    throw v1
.end method

.method public blacklist setAnswerWithRtt()V
    .registers 2

    .line 1908
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/ims/ImsCall;->mAnswerWithRtt:Z

    .line 1909
    return-void
.end method

.method public blacklist setCallProfile(Landroid/telephony/ims/ImsCallProfile;)V
    .registers 4
    .param p1, "profile"    # Landroid/telephony/ims/ImsCallProfile;

    .line 787
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 788
    :try_start_3
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 789
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-direct {p0, v1}, Lcom/android/ims/ImsCall;->trackVideoStateHistory(Landroid/telephony/ims/ImsCallProfile;)V

    .line 790
    monitor-exit v0

    .line 791
    return-void

    .line 790
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public blacklist setIsMerged(Z)V
    .registers 2
    .param p1, "isMerged"    # Z

    .line 1053
    iput-boolean p1, p0, Lcom/android/ims/ImsCall;->mIsMerged:Z

    .line 1054
    return-void
.end method

.method public blacklist setListener(Lcom/android/ims/ImsCall$Listener;)V
    .registers 3
    .param p1, "listener"    # Lcom/android/ims/ImsCall$Listener;

    .line 1071
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/ims/ImsCall;->setListener(Lcom/android/ims/ImsCall$Listener;Z)V

    .line 1072
    return-void
.end method

.method public blacklist setListener(Lcom/android/ims/ImsCall$Listener;Z)V
    .registers 9
    .param p1, "listener"    # Lcom/android/ims/ImsCall$Listener;
    .param p2, "callbackImmediately"    # Z

    .line 1089
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1090
    :try_start_3
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mListener:Lcom/android/ims/ImsCall$Listener;

    .line 1092
    if-eqz p1, :cond_3d

    if-nez p2, :cond_a

    goto :goto_3d

    .line 1096
    :cond_a
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    .line 1097
    .local v1, "inCall":Z
    iget-boolean v2, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 1098
    .local v2, "onHold":Z
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->getState()I

    move-result v3

    .line 1099
    .local v3, "state":I
    iget-object v4, p0, Lcom/android/ims/ImsCall;->mLastReasonInfo:Landroid/telephony/ims/ImsReasonInfo;

    .line 1100
    .local v4, "lastReasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_3f

    .line 1103
    if-eqz v4, :cond_1d

    .line 1104
    :try_start_17
    invoke-virtual {p1, p0, v4}, Lcom/android/ims/ImsCall$Listener;->onCallError(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsReasonInfo;)V

    goto :goto_3b

    .line 1124
    :catchall_1b
    move-exception v0

    goto :goto_35

    .line 1105
    :cond_1d
    if-eqz v1, :cond_29

    .line 1106
    if-eqz v2, :cond_25

    .line 1107
    invoke-virtual {p1, p0}, Lcom/android/ims/ImsCall$Listener;->onCallHeld(Lcom/android/ims/ImsCall;)V

    goto :goto_3b

    .line 1109
    :cond_25
    invoke-virtual {p1, p0}, Lcom/android/ims/ImsCall$Listener;->onCallStarted(Lcom/android/ims/ImsCall;)V

    goto :goto_3b

    .line 1112
    :cond_29
    sparse-switch v3, :sswitch_data_42

    goto :goto_3b

    .line 1117
    :sswitch_2d
    invoke-virtual {p1, p0, v4}, Lcom/android/ims/ImsCall$Listener;->onCallTerminated(Lcom/android/ims/ImsCall;Landroid/telephony/ims/ImsReasonInfo;)V

    .line 1118
    goto :goto_3b

    .line 1114
    :sswitch_31
    invoke-virtual {p1, p0}, Lcom/android/ims/ImsCall$Listener;->onCallProgressing(Lcom/android/ims/ImsCall;)V
    :try_end_34
    .catchall {:try_start_17 .. :try_end_34} :catchall_1b

    .line 1115
    goto :goto_3b

    .line 1125
    .local v0, "t":Ljava/lang/Throwable;
    :goto_35
    const-string v5, "setListener() :: "

    invoke-virtual {p0, v5, v0}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3c

    .line 1126
    .end local v0    # "t":Ljava/lang/Throwable;
    :goto_3b
    nop

    .line 1127
    :goto_3c
    return-void

    .line 1093
    .end local v1    # "inCall":Z
    .end local v2    # "onHold":Z
    .end local v3    # "state":I
    .end local v4    # "lastReasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    :cond_3d
    :goto_3d
    :try_start_3d
    monitor-exit v0

    return-void

    .line 1100
    :catchall_3f
    move-exception v1

    monitor-exit v0
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_3f

    throw v1

    :sswitch_data_42
    .sparse-switch
        0x3 -> :sswitch_31
        0x8 -> :sswitch_2d
    .end sparse-switch
.end method

.method public blacklist setMergeHost(Lcom/android/ims/ImsCall;)V
    .registers 3
    .param p1, "mergeHost"    # Lcom/android/ims/ImsCall;

    .line 3693
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 3694
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 3696
    iput-object v0, p1, Lcom/android/ims/ImsCall;->mMergeHost:Lcom/android/ims/ImsCall;

    .line 3697
    iput-object p0, p1, Lcom/android/ims/ImsCall;->mMergePeer:Lcom/android/ims/ImsCall;

    .line 3698
    return-void
.end method

.method public blacklist setMute(Z)V
    .registers 5
    .param p1, "muted"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1135
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1136
    :try_start_3
    iget-boolean v1, p0, Lcom/android/ims/ImsCall;->mMute:Z

    if-eq v1, p1, :cond_36

    .line 1137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setMute :: turning mute "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p1, :cond_17

    const-string v2, "on"

    goto :goto_19

    :cond_17
    const-string v2, "off"

    :goto_19
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1138
    iput-boolean p1, p0, Lcom/android/ims/ImsCall;->mMute:Z
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_38

    .line 1141
    :try_start_26
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->setMute(Z)V
    :try_end_2b
    .catchall {:try_start_26 .. :try_end_2b} :catchall_2c

    .line 1145
    goto :goto_36

    .line 1142
    :catchall_2c
    move-exception v1

    .line 1143
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_2d
    const-string v2, "setMute :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1144
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/android/ims/ImsCall;->throwImsException(Ljava/lang/Throwable;I)V

    .line 1147
    .end local v1    # "t":Ljava/lang/Throwable;
    :cond_36
    :goto_36
    monitor-exit v0

    .line 1148
    return-void

    .line 1147
    :catchall_38
    move-exception v1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_2d .. :try_end_3a} :catchall_38

    throw v1
.end method

.method protected blacklist setPendingUpdateMerge()V
    .registers 1

    .line 4052
    return-void
.end method

.method protected blacklist setTransientSessionAsPrimary(Landroid/telephony/ims/ImsCallSession;)V
    .registers 5
    .param p1, "transientSession"    # Landroid/telephony/ims/ImsCallSession;

    .line 2159
    monitor-enter p0

    .line 2160
    :try_start_1
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/telephony/ims/ImsCallSession;->setListener(Landroid/telephony/ims/ImsCallSession$Listener;Ljava/util/concurrent/Executor;)V

    .line 2161
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    .line 2162
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->createCallSessionListener()Landroid/telephony/ims/ImsCallSession$Listener;

    move-result-object v1

    iget-object v2, p0, Lcom/android/ims/ImsCall;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/telephony/ims/ImsCallSession;->setListener(Landroid/telephony/ims/ImsCallSession$Listener;Ljava/util/concurrent/Executor;)V

    .line 2163
    monitor-exit p0

    .line 2164
    return-void

    .line 2163
    :catchall_1a
    move-exception v0

    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1a

    throw v0
.end method

.method protected blacklist shouldSkipResetMergePending()Z
    .registers 2

    .line 4045
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist start(Landroid/telephony/ims/ImsCallSession;Ljava/lang/String;)V
    .registers 8
    .param p1, "session"    # Landroid/telephony/ims/ImsCallSession;
    .param p2, "callee"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start(1) :: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1183
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1184
    :try_start_19
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_1b
    .catchall {:try_start_19 .. :try_end_1b} :catchall_3f

    .line 1187
    :try_start_1b
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->createCallSessionListener()Landroid/telephony/ims/ImsCallSession$Listener;

    move-result-object v1

    iget-object v2, p0, Lcom/android/ims/ImsCall;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/telephony/ims/ImsCallSession;->setListener(Landroid/telephony/ims/ImsCallSession$Listener;Ljava/util/concurrent/Executor;)V

    .line 1188
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {p1, p2, v1}, Landroid/telephony/ims/ImsCallSession;->start(Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    :try_end_2d
    .catchall {:try_start_1b .. :try_end_2d} :catchall_30

    .line 1192
    nop

    .line 1193
    :try_start_2e
    monitor-exit v0

    .line 1194
    return-void

    .line 1189
    :catchall_30
    move-exception v1

    .line 1190
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "start(1) :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1191
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "start(1)"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "session":Landroid/telephony/ims/ImsCallSession;
    .end local p2    # "callee":Ljava/lang/String;
    throw v2

    .line 1193
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "session":Landroid/telephony/ims/ImsCallSession;
    .restart local p2    # "callee":Ljava/lang/String;
    :catchall_3f
    move-exception v1

    monitor-exit v0
    :try_end_41
    .catchall {:try_start_2e .. :try_end_41} :catchall_3f

    throw v1
.end method

.method public blacklist start(Landroid/telephony/ims/ImsCallSession;[Ljava/lang/String;)V
    .registers 8
    .param p1, "session"    # Landroid/telephony/ims/ImsCallSession;
    .param p2, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start(n) :: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1208
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1209
    :try_start_19
    iput-object p1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    .line 1210
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mIsConferenceHost:Z
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_42

    .line 1213
    :try_start_1e
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->createCallSessionListener()Landroid/telephony/ims/ImsCallSession$Listener;

    move-result-object v1

    iget-object v2, p0, Lcom/android/ims/ImsCall;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/telephony/ims/ImsCallSession;->setListener(Landroid/telephony/ims/ImsCallSession$Listener;Ljava/util/concurrent/Executor;)V

    .line 1214
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {p1, p2, v1}, Landroid/telephony/ims/ImsCallSession;->start([Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    :try_end_30
    .catchall {:try_start_1e .. :try_end_30} :catchall_33

    .line 1218
    nop

    .line 1219
    :try_start_31
    monitor-exit v0

    .line 1220
    return-void

    .line 1215
    :catchall_33
    move-exception v1

    .line 1216
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "start(n) :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1217
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "start(n)"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "session":Landroid/telephony/ims/ImsCallSession;
    .end local p2    # "participants":[Ljava/lang/String;
    throw v2

    .line 1219
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "session":Landroid/telephony/ims/ImsCallSession;
    .restart local p2    # "participants":[Ljava/lang/String;
    :catchall_42
    move-exception v1

    monitor-exit v0
    :try_end_44
    .catchall {:try_start_31 .. :try_end_44} :catchall_42

    throw v1
.end method

.method public blacklist startDtmf(C)V
    .registers 4
    .param p1, "c"    # C

    .line 1762
    const-string v0, "startDtmf :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1764
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1765
    :try_start_8
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_11

    .line 1766
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->startDtmf(C)V

    .line 1768
    :cond_11
    monitor-exit v0

    .line 1769
    return-void

    .line 1768
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public blacklist stopDtmf()V
    .registers 3

    .line 1775
    const-string v0, "stopDtmf :: "

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1777
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1778
    :try_start_8
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_11

    .line 1779
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->stopDtmf()V

    .line 1781
    :cond_11
    monitor-exit v0

    .line 1782
    return-void

    .line 1781
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_13

    throw v1
.end method

.method public greylist-max-r terminate(I)V
    .registers 4
    .param p1, "reason"    # I

    .line 1399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "terminate :: reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1401
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1402
    const/4 v1, 0x0

    :try_start_1a
    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mHold:Z

    .line 1403
    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mInCall:Z

    .line 1404
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/ims/ImsCall;->mTerminationRequestPending:Z

    .line 1406
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_2a

    .line 1426
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1}, Landroid/telephony/ims/ImsCallSession;->terminate(I)V

    .line 1428
    :cond_2a
    monitor-exit v0

    .line 1429
    return-void

    .line 1428
    :catchall_2c
    move-exception v1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1a .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method public blacklist terminate(II)V
    .registers 5
    .param p1, "reason"    # I
    .param p2, "overrideReason"    # I

    .line 1387
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "terminate :: reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ; overrideReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1388
    iput p2, p0, Lcom/android/ims/ImsCall;->mOverrideReason:I

    .line 1389
    invoke-virtual {p0, p1}, Lcom/android/ims/ImsCall;->terminate(I)V

    .line 1390
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 7

    .line 3832
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3833
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "[ImsCall objId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3834
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3835
    const-string v1, " onHold:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3836
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isOnHold()Z

    move-result v1

    const-string v2, "Y"

    const-string v3, "N"

    if-eqz v1, :cond_22

    move-object v1, v2

    goto :goto_23

    :cond_22
    move-object v1, v3

    :goto_23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3837
    const-string v1, " mute:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3838
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMuted()Z

    move-result v1

    if-eqz v1, :cond_33

    move-object v1, v2

    goto :goto_34

    :cond_33
    move-object v1, v3

    :goto_34
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3839
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 3840
    .local v1, "imsCallProfile":Landroid/telephony/ims/ImsCallProfile;
    if-eqz v1, :cond_5d

    .line 3841
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " mCallProfile:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3842
    const-string v4, " networkType:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3843
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->getNetworkType()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3845
    :cond_5d
    const-string v4, " updateRequest:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3846
    iget v4, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    invoke-virtual {p0, v4}, Lcom/android/ims/ImsCall;->updateRequestToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3847
    const-string v4, " merging:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3848
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->isMerging()Z

    move-result v4

    if-eqz v4, :cond_78

    move-object v4, v2

    goto :goto_79

    :cond_78
    move-object v4, v3

    :goto_79
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3849
    invoke-direct {p0}, Lcom/android/ims/ImsCall;->isMerging()Z

    move-result v4

    if-eqz v4, :cond_93

    .line 3850
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMergePeer()Z

    move-result v4

    if-eqz v4, :cond_8e

    .line 3851
    const-string v4, "P"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_93

    .line 3853
    :cond_8e
    const-string v4, "H"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3856
    :cond_93
    :goto_93
    const-string v4, " merge action pending:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3857
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isCallSessionMergePending()Z

    move-result v4

    if-eqz v4, :cond_a0

    move-object v4, v2

    goto :goto_a1

    :cond_a0
    move-object v4, v3

    :goto_a1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3858
    const-string v4, " merged:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3859
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMerged()Z

    move-result v4

    if-eqz v4, :cond_b1

    move-object v4, v2

    goto :goto_b2

    :cond_b1
    move-object v4, v3

    :goto_b2
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3860
    const-string v4, " multiParty:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3861
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isMultiparty()Z

    move-result v4

    if-eqz v4, :cond_c2

    move-object v4, v2

    goto :goto_c3

    :cond_c2
    move-object v4, v3

    :goto_c3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3862
    const-string v4, " confHost:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3863
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isConferenceHost()Z

    move-result v4

    if-eqz v4, :cond_d3

    move-object v4, v2

    goto :goto_d4

    :cond_d3
    move-object v4, v3

    :goto_d4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3864
    const-string v4, " buried term:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3865
    iget-boolean v4, p0, Lcom/android/ims/ImsCall;->mSessionEndDuringMerge:Z

    if-eqz v4, :cond_e2

    move-object v4, v2

    goto :goto_e3

    :cond_e2
    move-object v4, v3

    :goto_e3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3866
    const-string v4, " isVideo: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3867
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isVideoCall()Z

    move-result v4

    if-eqz v4, :cond_f3

    move-object v4, v2

    goto :goto_f4

    :cond_f3
    move-object v4, v3

    :goto_f4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3868
    const-string v4, " wasVideo: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3869
    iget-boolean v4, p0, Lcom/android/ims/ImsCall;->mWasVideoCall:Z

    if-eqz v4, :cond_102

    move-object v4, v2

    goto :goto_103

    :cond_102
    move-object v4, v3

    :goto_103
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3870
    const-string v4, " isWifi: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3871
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isWifiCall()Z

    move-result v4

    if-eqz v4, :cond_112

    goto :goto_113

    :cond_112
    move-object v2, v3

    :goto_113
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3872
    const-string v2, " session:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3873
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 3874
    const-string v2, " transientSession:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3875
    iget-object v2, p0, Lcom/android/ims/ImsCall;->mTransientConferenceSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 3876
    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3877
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public blacklist transfer(Ljava/lang/String;Z)V
    .registers 8
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "isConfirmationRequired"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "transfer :: session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ImsCall"

    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isConfirmationRequired="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1347
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1348
    :try_start_35
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;
    :try_end_37
    .catchall {:try_start_35 .. :try_end_37} :catchall_5a

    if-eqz v1, :cond_50

    .line 1354
    :try_start_39
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1, p2}, Landroid/telephony/ims/ImsCallSession;->transfer(Ljava/lang/String;Z)V
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_41

    .line 1358
    nop

    .line 1359
    :try_start_3f
    monitor-exit v0

    .line 1360
    return-void

    .line 1355
    :catchall_41
    move-exception v1

    .line 1356
    .local v1, "t":Ljava/lang/Throwable;
    const-string v2, "transfer :: "

    invoke-virtual {p0, v2, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1357
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "transfer()"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "number":Ljava/lang/String;
    .end local p2    # "isConfirmationRequired":Z
    throw v2

    .line 1349
    .end local v1    # "t":Ljava/lang/Throwable;
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "number":Ljava/lang/String;
    .restart local p2    # "isConfirmationRequired":Z
    :cond_50
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call to transfer"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "number":Ljava/lang/String;
    .end local p2    # "isConfirmationRequired":Z
    throw v1

    .line 1359
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "number":Ljava/lang/String;
    .restart local p2    # "isConfirmationRequired":Z
    :catchall_5a
    move-exception v1

    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_3f .. :try_end_5c} :catchall_5a

    throw v1
.end method

.method public blacklist update(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .registers 7
    .param p1, "callType"    # I
    .param p2, "mediaProfile"    # Landroid/telephony/ims/ImsStreamMediaProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1632
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update :: callType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mediaProfile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1634
    invoke-virtual {p0}, Lcom/android/ims/ImsCall;->isOnHold()Z

    move-result v0

    const/16 v1, 0x66

    if-eqz v0, :cond_39

    .line 1635
    sget-boolean v0, Lcom/android/ims/ImsCall;->DBG:Z

    if-eqz v0, :cond_31

    .line 1636
    const-string v0, "update :: call is on hold"

    invoke-virtual {p0, v0}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1638
    :cond_31
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v2, "Not in a call to update call"

    invoke-direct {v0, v2, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v0

    .line 1642
    :cond_39
    iget-object v0, p0, Lcom/android/ims/ImsCall;->mLockObj:Ljava/lang/Object;

    monitor-enter v0

    .line 1643
    :try_start_3c
    iget v2, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    if-eqz v2, :cond_68

    .line 1644
    sget-boolean v2, Lcom/android/ims/ImsCall;->DBG:Z

    if-eqz v2, :cond_60

    .line 1645
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "update :: update is in progress; request="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1646
    invoke-virtual {p0, v3}, Lcom/android/ims/ImsCall;->updateRequestToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1645
    invoke-virtual {p0, v2}, Lcom/android/ims/ImsCall;->logi(Ljava/lang/String;)V

    .line 1648
    :cond_60
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Call update is in progress"

    invoke-direct {v2, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "callType":I
    .end local p2    # "mediaProfile":Landroid/telephony/ims/ImsStreamMediaProfile;
    throw v2

    .line 1652
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "callType":I
    .restart local p2    # "mediaProfile":Landroid/telephony/ims/ImsStreamMediaProfile;
    :cond_68
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    if-eqz v1, :cond_76

    .line 1658
    iget-object v1, p0, Lcom/android/ims/ImsCall;->mSession:Landroid/telephony/ims/ImsCallSession;

    invoke-virtual {v1, p1, p2}, Landroid/telephony/ims/ImsCallSession;->update(ILandroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 1659
    const/4 v1, 0x6

    iput v1, p0, Lcom/android/ims/ImsCall;->mUpdateRequest:I

    .line 1660
    monitor-exit v0

    .line 1661
    return-void

    .line 1653
    :cond_76
    const-string v1, "update :: "

    invoke-virtual {p0, v1}, Lcom/android/ims/ImsCall;->loge(Ljava/lang/String;)V

    .line 1654
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "No call session"

    const/16 v3, 0x94

    invoke-direct {v1, v2, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/android/ims/ImsCall;
    .end local p1    # "callType":I
    .end local p2    # "mediaProfile":Landroid/telephony/ims/ImsStreamMediaProfile;
    throw v1

    .line 1660
    .restart local p0    # "this":Lcom/android/ims/ImsCall;
    .restart local p1    # "callType":I
    .restart local p2    # "mediaProfile":Landroid/telephony/ims/ImsStreamMediaProfile;
    :catchall_85
    move-exception v1

    monitor-exit v0
    :try_end_87
    .catchall {:try_start_3c .. :try_end_87} :catchall_85

    throw v1
.end method

.method protected blacklist updateHoldStateIfNecessary(Z)V
    .registers 2
    .param p1, "hold"    # Z

    .line 4042
    return-void
.end method

.method protected blacklist updateRequestToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "updateRequest"    # I

    .line 3626
    packed-switch p1, :pswitch_data_1c

    .line 3642
    const-string v0, "UNKNOWN"

    return-object v0

    .line 3640
    :pswitch_6
    const-string v0, "UNSPECIFIED"

    return-object v0

    .line 3638
    :pswitch_9
    const-string v0, "EXTEND_TO_CONFERENCE"

    return-object v0

    .line 3636
    :pswitch_c
    const-string v0, "MERGE"

    return-object v0

    .line 3634
    :pswitch_f
    const-string v0, "RESUME"

    return-object v0

    .line 3632
    :pswitch_12
    const-string v0, "HOLD_MERGE"

    return-object v0

    .line 3630
    :pswitch_15
    const-string v0, "HOLD"

    return-object v0

    .line 3628
    :pswitch_18
    const-string v0, "NONE"

    return-object v0

    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public blacklist wasVideoCall()Z
    .registers 2

    .line 3915
    iget-boolean v0, p0, Lcom/android/ims/ImsCall;->mWasVideoCall:Z

    return v0
.end method
