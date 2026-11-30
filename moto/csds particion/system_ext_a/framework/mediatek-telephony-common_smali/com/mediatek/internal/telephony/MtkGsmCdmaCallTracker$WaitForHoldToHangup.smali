.class Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;
.super Ljava/lang/Object;
.source "MtkGsmCdmaCallTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WaitForHoldToHangup"
.end annotation


# instance fields
.field private blacklist mCall:Lcom/android/internal/telephony/GsmCdmaCall;

.field private blacklist mHoldDone:Z

.field private blacklist mWaitToHangup:Z

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCall(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;)Lcom/android/internal/telephony/GsmCdmaCall;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mCall:Lcom/android/internal/telephony/GsmCdmaCall;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mresumeHangupAfterHold(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->resumeHangupAfterHold()Z

    move-result p0

    return p0
.end method

.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 245
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->this$0:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 241
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mWaitToHangup:Z

    .line 242
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mHoldDone:Z

    .line 243
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 246
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->resetToHangup()V

    .line 247
    return-void
.end method

.method private blacklist resumeHangupAfterHold()Z
    .registers 5

    .line 285
    const-string v0, "resumeHangupAfterHold begin"

    const-string v1, "GsmCdmaCallTkr"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mWaitToHangup:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_4f

    .line 288
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mCall:Lcom/android/internal/telephony/GsmCdmaCall;

    if-eqz v0, :cond_4f

    .line 289
    const-string v0, "resumeHangupAfterHold to hangup call"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mWaitToHangup:Z

    .line 291
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mHoldDone:Z

    .line 293
    :try_start_19
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->this$0:Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker;->hangup(Lcom/android/internal/telephony/GsmCdmaCall;)V
    :try_end_20
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_19 .. :try_end_20} :catch_21

    .line 298
    goto :goto_45

    .line 294
    :catch_21
    move-exception v0

    .line 295
    .local v0, "ex":Lcom/android/internal/telephony/CallStateException;
    invoke-virtual {v0}, Lcom/android/internal/telephony/CallStateException;->printStackTrace()V

    .line 296
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unexpected error on hangup ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 297
    invoke-virtual {v0}, Lcom/android/internal/telephony/CallStateException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 296
    invoke-static {v1, v2}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    .end local v0    # "ex":Lcom/android/internal/telephony/CallStateException;
    :goto_45
    const-string v0, "resumeHangupAfterHold end"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 301
    const/4 v0, 0x1

    return v0

    .line 304
    :cond_4f
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->resetToHangup()V

    .line 305
    return v2
.end method


# virtual methods
.method blacklist isHoldDone()Z
    .registers 2

    .line 254
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mHoldDone:Z

    return v0
.end method

.method blacklist isWaitToHangup()Z
    .registers 2

    .line 250
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mWaitToHangup:Z

    return v0
.end method

.method public blacklist resetToHangup()V
    .registers 3

    .line 272
    const-string v0, "GsmCdmaCallTkr"

    const-string v1, "Reset mWaitForHoldToHangupRequest variables"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mWaitToHangup:Z

    .line 275
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mHoldDone:Z

    .line 276
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 277
    return-void
.end method

.method blacklist setHoldDone()V
    .registers 2

    .line 258
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mHoldDone:Z

    .line 259
    return-void
.end method

.method blacklist setToHangup()V
    .registers 2

    .line 262
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mWaitToHangup:Z

    .line 263
    return-void
.end method

.method public blacklist setToHangup(Lcom/android/internal/telephony/GsmCdmaCall;)V
    .registers 3
    .param p1, "call"    # Lcom/android/internal/telephony/GsmCdmaCall;

    .line 266
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mWaitToHangup:Z

    .line 267
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkGsmCdmaCallTracker$WaitForHoldToHangup;->mCall:Lcom/android/internal/telephony/GsmCdmaCall;

    .line 268
    return-void
.end method
