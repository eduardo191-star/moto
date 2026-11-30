.class public abstract Lcom/android/server/uwb/pm/RangingSessionController;
.super Lcom/android/x/uwb/com/android/internal/util/StateMachine;
.source "RangingSessionController.java"


# instance fields
.field protected mDiscoveryState:Lcom/android/x/uwb/com/android/internal/util/State;

.field protected mEndSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

.field public mHandler:Landroid/os/Handler;

.field protected mIdleState:Lcom/android/x/uwb/com/android/internal/util/State;

.field protected mRangingState:Lcom/android/x/uwb/com/android/internal/util/State;

.field protected mSecureSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

.field public mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

.field private mSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

.field protected mTransportState:Lcom/android/x/uwb/com/android/internal/util/State;

.field public mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field protected mVerboseLoggingEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/uwb/SessionHandle;Landroid/content/AttributionSource;Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/Handler;Ljava/lang/String;)V
    .registers 18

    move-object/from16 v0, p7

    .line 97
    const-string v1, "RangingSessionController"

    invoke-direct {p0, v1, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Handler;)V

    const/4 v1, 0x0

    .line 55
    iput-boolean v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    const/4 v1, 0x0

    .line 57
    iput-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mIdleState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 58
    iput-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mDiscoveryState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 59
    iput-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mTransportState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 60
    iput-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSecureSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 61
    iput-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mRangingState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 62
    iput-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mEndSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 99
    new-instance v2, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    move-object v4, p1

    move-object v3, p2

    move-object v6, p3

    move-object v5, p5

    move-object v7, p6

    move-object/from16 v8, p8

    invoke-direct/range {v2 .. v8}, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;-><init>(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Lcom/android/server/uwb/data/ServiceProfileData$ServiceProfileInfo;Landroid/content/Context;Landroid/uwb/IUwbRangingCallbacks;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    .line 102
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getIdleState()Lcom/android/x/uwb/com/android/internal/util/State;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mIdleState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 103
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getDiscoveryState()Lcom/android/x/uwb/com/android/internal/util/State;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mDiscoveryState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 104
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getTransportState()Lcom/android/x/uwb/com/android/internal/util/State;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mTransportState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 105
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getSecureState()Lcom/android/x/uwb/com/android/internal/util/State;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSecureSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 106
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getRangingState()Lcom/android/x/uwb/com/android/internal/util/State;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mRangingState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 107
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getEndingState()Lcom/android/x/uwb/com/android/internal/util/State;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mEndSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    .line 109
    iput-object p4, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 110
    iput-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mHandler:Landroid/os/Handler;

    .line 112
    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mIdleState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->addState(Lcom/android/x/uwb/com/android/internal/util/State;)V

    .line 113
    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mDiscoveryState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->addState(Lcom/android/x/uwb/com/android/internal/util/State;)V

    .line 115
    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mTransportState:Lcom/android/x/uwb/com/android/internal/util/State;

    iget-object p2, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mDiscoveryState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->addState(Lcom/android/x/uwb/com/android/internal/util/State;Lcom/android/x/uwb/com/android/internal/util/State;)V

    .line 117
    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSecureSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    iget-object p2, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mTransportState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->addState(Lcom/android/x/uwb/com/android/internal/util/State;Lcom/android/x/uwb/com/android/internal/util/State;)V

    .line 119
    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mRangingState:Lcom/android/x/uwb/com/android/internal/util/State;

    iget-object p2, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSecureSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->addState(Lcom/android/x/uwb/com/android/internal/util/State;Lcom/android/x/uwb/com/android/internal/util/State;)V

    .line 123
    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mEndSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->addState(Lcom/android/x/uwb/com/android/internal/util/State;)V

    .line 125
    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mIdleState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/x/uwb/com/android/internal/util/State;)V

    .line 127
    invoke-virtual {p0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->start()V

    const/4 p1, 0x1

    .line 129
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method


# virtual methods
.method protected closeRanging()V
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbServiceCore;->closeRanging(Landroid/uwb/SessionHandle;)V

    return-void
.end method

.method public closeSession()V
    .registers 2

    const/16 v0, 0x195

    .line 158
    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public abstract getDiscoveryState()Lcom/android/x/uwb/com/android/internal/util/State;
.end method

.method public abstract getEndingState()Lcom/android/x/uwb/com/android/internal/util/State;
.end method

.method public abstract getIdleState()Lcom/android/x/uwb/com/android/internal/util/State;
.end method

.method public abstract getRangingState()Lcom/android/x/uwb/com/android/internal/util/State;
.end method

.method public abstract getSecureState()Lcom/android/x/uwb/com/android/internal/util/State;
.end method

.method protected getSpecificationInfo()Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;
    .registers 3

    .line 197
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    if-nez v0, :cond_14

    .line 198
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 199
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v1, v1, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mChipId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->getCachedSpecificationParams(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    .line 202
    :cond_14
    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSpecificationParams:Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    return-object p0
.end method

.method public abstract getTransportState()Lcom/android/x/uwb/com/android/internal/util/State;
.end method

.method public abstract getUwbConfig()Lcom/android/server/uwb/data/UwbConfig;
.end method

.method public openRangingSession()V
    .registers 9

    .line 165
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    .line 166
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getUwbConfig()Lcom/android/server/uwb/data/UwbConfig;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/uwb/data/UwbConfig;->getOpenSessionParams(Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;Lcom/android/server/uwb/data/UwbConfig;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    .line 168
    iget-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v2

    .line 170
    iget-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v3, v1, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mAttributionSource:Landroid/content/AttributionSource;

    iget-object v4, v1, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionHandle:Landroid/uwb/SessionHandle;

    iget-object v5, v1, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mRangingCallbacks:Landroid/uwb/IUwbRangingCallbacks;

    .line 174
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v6

    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 175
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getDefaultChipId()Ljava/lang/String;

    move-result-object v7

    .line 170
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/uwb/UwbServiceCore;->openRanging(Landroid/content/AttributionSource;Landroid/uwb/SessionHandle;Landroid/uwb/IUwbRangingCallbacks;Landroid/os/PersistableBundle;Ljava/lang/String;)V

    const/16 v0, 0x192

    .line 177
    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method protected startRanging()V
    .registers 4

    .line 181
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    .line 182
    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getUwbConfig()Lcom/android/server/uwb/data/UwbConfig;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/uwb/data/UwbConfig;->getOpenSessionParams(Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;Lcom/android/server/uwb/data/UwbConfig;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    .line 183
    iget-object v1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object v2, v2, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionHandle:Landroid/uwb/SessionHandle;

    .line 184
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 183
    invoke-virtual {v1, v2, v0}, Lcom/android/server/uwb/UwbServiceCore;->startRanging(Landroid/uwb/SessionHandle;Landroid/os/PersistableBundle;)V

    const/16 v0, 0x193

    .line 185
    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public startSession()V
    .registers 2

    const/4 v0, 0x2

    .line 150
    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method protected stopRanging()V
    .registers 2

    .line 189
    iget-object v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object p0, p0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionHandle:Landroid/uwb/SessionHandle;

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/UwbServiceCore;->stopRanging(Landroid/uwb/SessionHandle;)V

    return-void
.end method

.method public stopSession()V
    .registers 2

    const/4 v0, 0x3

    .line 154
    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method
