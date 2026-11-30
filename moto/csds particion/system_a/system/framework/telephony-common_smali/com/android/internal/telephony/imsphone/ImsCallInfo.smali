.class public Lcom/android/internal/telephony/imsphone/ImsCallInfo;
.super Ljava/lang/Object;
.source "ImsCallInfo.java"


# instance fields
.field private blacklist mConnection:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mIndex:I

.field private blacklist mIsHeldByRemote:Z

.field private blacklist mState:Lcom/android/internal/telephony/Call$State;


# direct methods
.method public constructor blacklist <init>(I)V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mConnection:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 33
    sget-object v0, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    iput-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    .line 37
    iput p1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIndex:I

    return-void
.end method


# virtual methods
.method public blacklist getCallRadioTech()I
    .registers 1

    .line 113
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mConnection:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Connection;->getCallRadioTech()I

    move-result p0

    invoke-static {p0}, Landroid/telephony/ServiceState;->rilRadioTechnologyToAccessNetworkType(I)I

    move-result p0

    return p0
.end method

.method public blacklist getCallState()Lcom/android/internal/telephony/Call$State;
    .registers 1

    .line 93
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    return-object p0
.end method

.method public blacklist getIndex()I
    .registers 1

    .line 88
    iget p0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIndex:I

    return p0
.end method

.method public blacklist isEmergencyCall()Z
    .registers 1

    .line 108
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mConnection:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Connection;->isEmergencyCall()Z

    move-result p0

    return p0
.end method

.method public blacklist isHeldByRemote()Z
    .registers 1

    .line 98
    iget-boolean p0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    return p0
.end method

.method public blacklist isIncoming()Z
    .registers 1

    .line 103
    iget-object p0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mConnection:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Connection;->isIncoming()Z

    move-result p0

    return p0
.end method

.method public blacklist onDisconnect()V
    .registers 2

    .line 83
    sget-object v0, Lcom/android/internal/telephony/Call$State;->DISCONNECTED:Lcom/android/internal/telephony/Call$State;

    iput-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    return-void
.end method

.method public blacklist reset()V
    .registers 2

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mConnection:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 43
    sget-object v0, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    iput-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isMT="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->isIncoming()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", heldByRemote="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " ]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public blacklist update(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    .registers 2
    .param p1    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 53
    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mConnection:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 54
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    return-void
.end method

.method public blacklist update(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;ZZ)Z
    .registers 7
    .param p1    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 66
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p1

    .line 67
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, p1, :cond_c

    move v0, v2

    goto :goto_d

    :cond_c
    move v0, v1

    .line 68
    :goto_d
    iput-object p1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mState:Lcom/android/internal/telephony/Call$State;

    if-eqz p2, :cond_18

    .line 70
    iget-boolean p1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    if-nez p1, :cond_18

    .line 72
    iput-boolean v2, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    goto :goto_22

    :cond_18
    if-eqz p3, :cond_21

    .line 73
    iget-boolean p1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    if-eqz p1, :cond_21

    .line 75
    iput-boolean v1, p0, Lcom/android/internal/telephony/imsphone/ImsCallInfo;->mIsHeldByRemote:Z

    goto :goto_22

    :cond_21
    move v2, v0

    :goto_22
    return v2
.end method
