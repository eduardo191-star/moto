.class Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;
.super Ljava/lang/Object;
.source "MtkGsmCdmaCallTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WaitForHoldToRedial"
.end annotation


# instance fields
.field private blacklist mClirMode:I

.field private blacklist mDialString:Ljava/lang/String;

.field private blacklist mEmergencyNumberInfo:Landroid/telephony/emergency/EmergencyNumber;

.field private blacklist mHasKnownUserIntentEmergency:Z

.field private blacklist mIsEmergencyCall:Z

.field private blacklist mUUSInfo:Lcom/android/internal/telephony/UUSInfo;

.field private blacklist mWaitToRedial:Z

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mresumeDialAfterHold(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->resumeDialAfterHold()Z

    move-result p0

    return p0
.end method

.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;)V
    .registers 4
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->this$0:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mWaitToRedial:Z

    .line 168
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mDialString:Ljava/lang/String;

    .line 169
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mClirMode:I

    .line 170
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mUUSInfo:Lcom/android/internal/telephony/UUSInfo;

    .line 171
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mIsEmergencyCall:Z

    .line 173
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mHasKnownUserIntentEmergency:Z

    .line 176
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->resetToRedial()V

    .line 177
    return-void
.end method

.method private blacklist resumeDialAfterHold()Z
    .registers 11

    .line 218
    const-string v0, "resumeDialAfterHold begin"

    const-string v1, "GsmCdmaCallTkr"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mWaitToRedial:Z

    if-eqz v0, :cond_3a

    .line 221
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mDialString:Ljava/lang/String;

    if-nez v0, :cond_15

    .line 222
    const-string v0, "resumeDialAfterHold cancel (dial string empty yet)"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    .line 224
    :cond_15
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->this$0:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mDialString:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mIsEmergencyCall:Z

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mEmergencyNumberInfo:Landroid/telephony/emergency/EmergencyNumber;

    iget-boolean v6, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mHasKnownUserIntentEmergency:Z

    iget v7, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mClirMode:I

    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mUUSInfo:Lcom/android/internal/telephony/UUSInfo;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->this$0:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    .line 226
    const/16 v9, 0x3ea

    invoke-virtual {v0, v9}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->obtainCompleteMessage(I)Landroid/os/Message;

    move-result-object v9

    .line 224
    invoke-interface/range {v2 .. v9}, Lcom/android/internal/telephony/CommandsInterface;->dial(Ljava/lang/String;ZLandroid/telephony/emergency/EmergencyNumber;ZILcom/android/internal/telephony/UUSInfo;Landroid/os/Message;)V

    .line 228
    :goto_30
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->resetToRedial()V

    .line 229
    const-string v0, "resumeDialAfterHold end"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    const/4 v0, 0x1

    return v0

    .line 232
    :cond_3a
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method blacklist isWaitToRedial()Z
    .registers 2

    .line 180
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mWaitToRedial:Z

    return v0
.end method

.method public blacklist resetToRedial()V
    .registers 3

    .line 201
    const-string v0, "GsmCdmaCallTkr"

    const-string v1, "Reset mWaitForHoldToRedialRequest variables"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mWaitToRedial:Z

    .line 204
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mDialString:Ljava/lang/String;

    .line 205
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mClirMode:I

    .line 206
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mUUSInfo:Lcom/android/internal/telephony/UUSInfo;

    .line 207
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mIsEmergencyCall:Z

    .line 208
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mHasKnownUserIntentEmergency:Z

    .line 209
    return-void
.end method

.method blacklist setToRedial()V
    .registers 2

    .line 184
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mWaitToRedial:Z

    .line 185
    return-void
.end method

.method public blacklist setToRedial(Ljava/lang/String;ZLandroid/telephony/emergency/EmergencyNumber;ZILcom/android/internal/telephony/UUSInfo;)V
    .registers 8
    .param p1, "dialSting"    # Ljava/lang/String;
    .param p2, "isEmergencyCall"    # Z
    .param p3, "emergencyNumberInfo"    # Landroid/telephony/emergency/EmergencyNumber;
    .param p4, "hasKnownUserIntentEmergency"    # Z
    .param p5, "clir"    # I
    .param p6, "uusinfo"    # Lcom/android/internal/telephony/UUSInfo;

    .line 190
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mWaitToRedial:Z

    .line 191
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mDialString:Ljava/lang/String;

    .line 192
    iput-boolean p2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mIsEmergencyCall:Z

    .line 193
    iput-object p3, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mEmergencyNumberInfo:Landroid/telephony/emergency/EmergencyNumber;

    .line 194
    iput-boolean p4, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mHasKnownUserIntentEmergency:Z

    .line 195
    iput p5, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mClirMode:I

    .line 196
    iput-object p6, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToRedial;->mUUSInfo:Lcom/android/internal/telephony/UUSInfo;

    .line 197
    return-void
.end method
