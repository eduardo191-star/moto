.class public Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;
.super Lcom/android/internal/telephony/GsmCdmaConnection;
.source "MtkGsmCdmaConnection.java"


# static fields
.field private static final blacklist MO_CALL_VIBRATE_TIME:I = 0xc8

.field private static final blacklist PROP_LOG_TAG:Ljava/lang/String; = "GsmCdmaConnection"


# instance fields
.field private blacklist mIsIncomingCallGwsd:Z

.field private blacklist mIsRealConnected:Z

.field private blacklist mReceivedAccepted:Z

.field blacklist mRedirectingAddress:Ljava/lang/String;

.field blacklist mRejectCauseToRIL:I


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cw"    # Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;
    .param p3, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p4, "parent"    # Lcom/android/internal/telephony/GsmCdmaCall;

    .line 119
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/GsmCdmaConnection;-><init>(Landroid/content/Context;Lcom/android/internal/telephony/cdma/CdmaCallWaitingNotification;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;)V

    .line 78
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsIncomingCallGwsd:Z

    .line 120
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)V
    .registers 7
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "dc"    # Lcom/android/internal/telephony/DriverCall;
    .param p3, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p4, "index"    # I

    .line 107
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/GsmCdmaConnection;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/DriverCall;Lcom/android/internal/telephony/GsmCdmaCallTracker;I)V

    .line 78
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsIncomingCallGwsd:Z

    .line 109
    move-object v1, p3

    check-cast v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->isGwsdCall()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 110
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsIncomingCallGwsd:Z

    .line 111
    move-object v1, p3

    check-cast v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mHelper:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTrackerHelper;->setGwsdCall(Z)V

    .line 113
    :cond_1f
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;Ljava/lang/String;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;)V
    .registers 7
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "dialString"    # Ljava/lang/String;
    .param p3, "ct"    # Lcom/android/internal/telephony/GsmCdmaCallTracker;
    .param p4, "parent"    # Lcom/android/internal/telephony/GsmCdmaCall;
    .param p5, "dialArgs"    # Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;

    .line 96
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/GsmCdmaConnection;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Ljava/lang/String;Lcom/android/internal/telephony/GsmCdmaCallTracker;Lcom/android/internal/telephony/GsmCdmaCall;Lcom/android/internal/telephony/PhoneInternalInterface$DialArgs;)V

    .line 78
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsIncomingCallGwsd:Z

    .line 99
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    .line 100
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mReceivedAccepted:Z

    .line 102
    return-void
.end method

.method private blacklist isInChina()Z
    .registers 8

    .line 173
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    .line 174
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaCall;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v1

    .line 175
    .local v1, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v1, v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorForPhone(I)Ljava/lang/String;

    move-result-object v2

    .line 176
    .local v2, "numeric":Ljava/lang/String;
    const-string v3, ""

    .line 177
    .local v3, "countryIso":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 178
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getLocatedPlmn(I)Ljava/lang/String;

    move-result-object v2

    .line 180
    :cond_2c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isInChina, numeric="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "GsmCdmaConnection"

    invoke-static {v5, v2}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 181
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6c

    .line 182
    invoke-virtual {v1, v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso(I)Ljava/lang/String;

    move-result-object v3

    .line 183
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isInChina, countryIso="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v5, v3}, Lcom/android/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 185
    :cond_6c
    if-eqz v2, :cond_76

    const-string v4, "460"

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_7e

    :cond_76
    const-string v4, "cn"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_80

    :cond_7e
    const/4 v4, 0x1

    goto :goto_81

    :cond_80
    const/4 v4, 0x0

    :goto_81
    return v4
.end method

.method private blacklist vibrateForAccepted()V
    .registers 5

    .line 189
    const-string v0, "persist.vendor.radio.telecom.vibrate"

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    .local v0, "prop":Ljava/lang/String;
    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 191
    const-string v1, "vibrateForAccepted, disabled by Engineer Mode"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 192
    return-void

    .line 196
    :cond_16
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 197
    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaCall;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "vibrator"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Vibrator;

    .line 199
    .local v1, "vibrator":Landroid/os/Vibrator;
    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/os/Vibrator;->vibrate(J)V

    .line 200
    return-void
.end method


# virtual methods
.method public blacklist clearRejectWithCause()V
    .registers 4

    .line 266
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_25

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clearRejectWithCause ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " to -1)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 268
    iput v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    .line 270
    :cond_25
    return-void
.end method

.method public blacklist compareTo(Lcom/android/internal/telephony/DriverCall;)Z
    .registers 3
    .param p1, "c"    # Lcom/android/internal/telephony/DriverCall;

    .line 124
    invoke-super {p0, p1}, Lcom/android/internal/telephony/GsmCdmaConnection;->compareTo(Lcom/android/internal/telephony/DriverCall;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->isIncomingCallGwsd()Z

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
    return v0
.end method

.method public blacklist consultativeTransfer(Lcom/android/internal/telephony/Connection;)V
    .registers 5
    .param p1, "other"    # Lcom/android/internal/telephony/Connection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 282
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->getPhone()Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v0

    .line 283
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_1a

    .line 284
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->canTransfer()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 285
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->explicitCallTransfer()V

    .line 293
    return-void

    .line 287
    :cond_12
    new-instance v1, Lcom/android/internal/telephony/CallStateException;

    const-string v2, "cs can transfer check fail"

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/CallStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 291
    :cond_1a
    new-instance v1, Lcom/android/internal/telephony/CallStateException;

    const-string v2, "cs ect fail (phone null)"

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/CallStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist getRedirectingAddress()Ljava/lang/String;
    .registers 2

    .line 135
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRedirectingAddress:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRejectWithCause()I
    .registers 2

    .line 262
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    return v0
.end method

.method public declared-synchronized blacklist isIncomingCallGwsd()Z
    .registers 3

    monitor-enter p0

    .line 89
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isIncomingCallGwsd: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsIncomingCallGwsd:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 90
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsIncomingCallGwsd:Z
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    monitor-exit p0

    return v0

    .line 88
    .end local p0    # "this":Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;
    :catchall_1d
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public blacklist isMultiparty()Z
    .registers 2

    .line 228
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    .line 229
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hasParsingCEPCapability()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 235
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    if-eqz v0, :cond_1f

    .line 236
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->isMultiparty()Z

    move-result v0

    return v0

    .line 242
    :cond_1f
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaConnection;->isMultiparty()Z

    move-result v0

    return v0
.end method

.method public blacklist isRealConnected()Z
    .registers 2

    .line 153
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    return v0
.end method

.method blacklist onCdmaCallAccepted()Z
    .registers 4

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCdmaCallAccepted, mIsRealConnected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 158
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 159
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_33

    .line 160
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mReceivedAccepted:Z

    .line 161
    const/4 v0, 0x0

    return v0

    .line 163
    :cond_33
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    if-nez v0, :cond_3f

    .line 164
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    .line 166
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->processNextPostDialChar()V

    .line 167
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->vibrateForAccepted()V

    .line 169
    :cond_3f
    return v2
.end method

.method protected blacklist onConnectedOut()V
    .registers 5

    .line 299
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 300
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->processNextPostDialChar()V

    goto :goto_61

    .line 303
    :cond_a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 304
    .local v0, "count":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mParent.mConnections.size()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 305
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    iget-object v1, v1, Lcom/android/internal/telephony/GsmCdmaCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_45

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/Connection;

    .line 306
    .local v2, "c":Lcom/android/internal/telephony/Connection;
    invoke-virtual {v2}, Lcom/android/internal/telephony/Connection;->isAlive()Z

    move-result v3

    if-nez v3, :cond_44

    .line 307
    add-int/lit8 v0, v0, -0x1

    .line 309
    .end local v2    # "c":Lcom/android/internal/telephony/Connection;
    :cond_44
    goto :goto_30

    .line 310
    :cond_45
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->isInChina()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_5a

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    if-nez v1, :cond_5a

    if-ne v0, v2, :cond_5a

    .line 311
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    .line 312
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->processNextPostDialChar()V

    .line 313
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->vibrateForAccepted()V

    .line 315
    :cond_5a
    if-le v0, v2, :cond_61

    .line 316
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mIsRealConnected:Z

    .line 317
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->processNextPostDialChar()V

    .line 321
    .end local v0    # "count":I
    :cond_61
    :goto_61
    return-void
.end method

.method public blacklist onHangupLocal()V
    .registers 1

    .line 274
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->clearRejectWithCause()V

    .line 275
    invoke-super {p0}, Lcom/android/internal/telephony/GsmCdmaConnection;->onHangupLocal()V

    .line 276
    return-void
.end method

.method protected blacklist onUpdateDone()V
    .registers 3

    .line 326
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mReceivedAccepted="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mReceivedAccepted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 328
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v1, :cond_3e

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mReceivedAccepted:Z

    if-eqz v0, :cond_3e

    .line 329
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->onCdmaCallAccepted()Z

    .line 330
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mReceivedAccepted:Z

    .line 334
    :cond_3e
    return-void
.end method

.method blacklist resumeHoldAfterDialFailed()V
    .registers 3

    .line 211
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    if-eqz v0, :cond_9

    .line 212
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/GsmCdmaCall;->detach(Lcom/android/internal/telephony/GsmCdmaConnection;)V

    .line 215
    :cond_9
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 216
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    sget-object v1, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    invoke-virtual {v0, p0, v1}, Lcom/android/internal/telephony/GsmCdmaCall;->attachFake(Lcom/android/internal/telephony/Connection;Lcom/android/internal/telephony/Call$State;)V

    .line 217
    return-void
.end method

.method public blacklist setRedirectingAddress(Ljava/lang/String;)V
    .registers 2
    .param p1, "address"    # Ljava/lang/String;

    .line 143
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRedirectingAddress:Ljava/lang/String;

    .line 144
    return-void
.end method

.method public blacklist setRejectWithCause(I)V
    .registers 6
    .param p1, "telephonyDisconnectCode"    # I

    .line 247
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    const-string v1, ")"

    if-eqz v0, :cond_47

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    if-eqz v0, :cond_47

    .line 248
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCallTracker;->getPhone()Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v0

    .line 249
    .local v0, "phone":Lcom/android/internal/telephony/GsmCdmaPhone;
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 250
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v3

    .line 249
    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;->isMtkEnhancedCallBlockingEnabled(Landroid/content/Context;I)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 251
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setRejectWithCause set ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 253
    iput p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mRejectCauseToRIL:I

    .line 255
    .end local v0    # "phone":Lcom/android/internal/telephony/GsmCdmaPhone;
    :cond_46
    goto :goto_6f

    .line 256
    :cond_47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRejectWithCause fail. mParent("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mParent:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), mOwner("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mOwner:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->log(Ljava/lang/String;)V

    .line 259
    :goto_6f
    return-void
.end method

.method blacklist updateConferenceParticipantAddress(Ljava/lang/String;)V
    .registers 2
    .param p1, "address"    # Ljava/lang/String;

    .line 222
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaConnection;->mAddress:Ljava/lang/String;

    .line 223
    return-void
.end method
