.class public Lcom/android/internal/telephony/emergency/RadioOnHelper;
.super Ljava/lang/Object;
.source "RadioOnHelper.java"

# interfaces
.implements Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;


# instance fields
.field private blacklist mCallback:Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;

.field private final blacklist mContext:Landroid/content/Context;

.field private blacklist mInProgressListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/emergency/RadioOnStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsRadioReady:Z

.field private blacklist mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/internal/telephony/emergency/RadioOnStateListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mContext:Landroid/content/Context;

    .line 54
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mInProgressListeners:Ljava/util/List;

    return-void
.end method

.method private blacklist powerOffSatellite(Lcom/android/internal/telephony/Phone;)V
    .registers 8

    .line 176
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v0

    .line 177
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    new-instance v5, Lcom/android/internal/telephony/emergency/RadioOnHelper$1;

    invoke-direct {v5, p0}, Lcom/android/internal/telephony/emergency/RadioOnHelper$1;-><init>(Lcom/android/internal/telephony/emergency/RadioOnHelper;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/telephony/satellite/SatelliteController;->requestSatelliteEnabled(IZZZLcom/android/internal/telephony/IIntegerConsumer;)V

    return-void
.end method

.method private blacklist powerOnRadio(ZLcom/android/internal/telephony/Phone;Z)V
    .registers 11

    .line 139
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_7
    const-string v4, "RadioOnStateListener"

    if-ge v3, v1, :cond_28

    aget-object v5, v0, v3

    .line 140
    const-string v6, "powerOnRadio, enabling Radio"

    invoke-static {v4, v6}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x1

    if-eqz p3, :cond_1d

    if-ne v5, p2, :cond_18

    goto :goto_19

    :cond_18
    move v4, v2

    .line 142
    :goto_19
    invoke-interface {v5, v4}, Lcom/android/internal/telephony/PhoneInternalInterface;->setRadioPowerOnForTestEmergencyCall(Z)V

    goto :goto_25

    :cond_1d
    if-ne v5, p2, :cond_21

    move v6, v4

    goto :goto_22

    :cond_21
    move v6, v2

    .line 147
    :goto_22
    invoke-interface {v5, v4, p1, v6, v4}, Lcom/android/internal/telephony/PhoneInternalInterface;->setRadioPower(ZZZZ)V

    :goto_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 154
    :cond_28
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "airplane_mode_on"

    invoke-static {p1, p2, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-lez p1, :cond_57

    .line 156
    const-string p1, "==> Turning off airplane mode for emergency call."

    invoke-static {v4, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, p2, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 165
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 166
    const-string p2, "state"

    invoke-virtual {p1, p2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 167
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mContext:Landroid/content/Context;

    sget-object p2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    :cond_57
    return-void
.end method

.method private blacklist setupListeners()V
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    if-nez v0, :cond_c

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    .line 61
    :cond_c
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    .line 63
    :goto_16
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, v0, :cond_28

    .line 68
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/RadioOnHelper;->onCreateRadioOnStateListener()Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 72
    :cond_28
    :goto_28
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v0, :cond_4d

    .line 73
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-virtual {v1}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->cleanup()V

    .line 74
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_28

    :cond_4d
    return-void
.end method


# virtual methods
.method public blacklist cleanup()V
    .registers 3

    .line 227
    const-string v0, "RadioOnStateListener"

    const-string v1, "cleanup()"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mInProgressListeners:Ljava/util/List;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 230
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    .line 231
    invoke-virtual {v0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->cleanup()V

    goto :goto_12

    :cond_22
    return-void
.end method

.method public blacklist isOkToCall(Lcom/android/internal/telephony/Phone;IZ)Z
    .registers 4

    .line 202
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mCallback:Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    goto :goto_a

    .line 203
    :cond_6
    invoke-interface {p0, p1, p2, p3}, Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;->isOkToCall(Lcom/android/internal/telephony/Phone;IZ)Z

    move-result p0

    :goto_a
    return p0
.end method

.method public blacklist onComplete(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Z)V
    .registers 4

    .line 193
    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mIsRadioReady:Z

    or-int/2addr p2, v0

    iput-boolean p2, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mIsRadioReady:Z

    .line 194
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mInProgressListeners:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 195
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mCallback:Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;

    if-eqz p1, :cond_1e

    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mInProgressListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 196
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mCallback:Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;

    const/4 p2, 0x0

    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mIsRadioReady:Z

    invoke-interface {p1, p2, p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;->onComplete(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Z)V

    :cond_1e
    return-void
.end method

.method protected blacklist onCreateRadioOnStateListener()Lcom/android/internal/telephony/emergency/RadioOnStateListener;
    .registers 1

    .line 218
    new-instance p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;-><init>()V

    return-object p0
.end method

.method public blacklist onTimeout(Lcom/android/internal/telephony/Phone;IZ)Z
    .registers 4

    .line 208
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mCallback:Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    goto :goto_a

    .line 209
    :cond_6
    invoke-interface {p0, p1, p2, p3}, Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;->onTimeout(Lcom/android/internal/telephony/Phone;IZ)Z

    move-result p0

    :goto_a
    return p0
.end method

.method public blacklist triggerRadioOnAndListen(Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;ZLcom/android/internal/telephony/Phone;ZI)V
    .registers 14

    .line 95
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/RadioOnHelper;->setupListeners()V

    .line 96
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mCallback:Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;

    .line 97
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mInProgressListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p1, 0x0

    .line 98
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mIsRadioReady:Z

    move v0, p1

    .line 99
    :goto_e
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    if-ge v0, v1, :cond_7b

    .line 100
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    if-nez v3, :cond_21

    goto :goto_78

    :cond_21
    if-ne v3, p3, :cond_25

    move v7, p5

    goto :goto_26

    :cond_25
    move v7, p1

    .line 107
    :goto_26
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mInProgressListeners:Ljava/util/List;

    iget-object v2, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_4a

    .line 113
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->isRadioOn()Z

    move-result v1

    if-eqz v1, :cond_4a

    move v1, v2

    goto :goto_4b

    :cond_4a
    move v1, p1

    .line 114
    :goto_4b
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    if-eqz v4, :cond_58

    .line 115
    invoke-virtual {v4}, Lcom/android/internal/telephony/ServiceStateTracker;->hasPendingRadioPowerOff()Z

    move-result v4

    if-eqz v4, :cond_58

    move v1, v2

    .line 118
    :cond_58
    iget-object v4, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-virtual {v4, v1}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->setWaitForRadioOffFirst(Z)V

    .line 121
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnHelper;->mListeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    if-eqz p2, :cond_71

    if-ne v3, p3, :cond_71

    move v6, v2

    goto :goto_72

    :cond_71
    move v6, p1

    :goto_72
    move-object v2, v1

    move-object v4, p0

    move v5, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->waitForRadioOn(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;ZZI)V

    :goto_78
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 124
    :cond_7b
    invoke-direct {p0, p2, p3, p4}, Lcom/android/internal/telephony/emergency/RadioOnHelper;->powerOnRadio(ZLcom/android/internal/telephony/Phone;Z)V

    .line 125
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result p1

    if-eqz p1, :cond_8b

    .line 126
    invoke-direct {p0, p3}, Lcom/android/internal/telephony/emergency/RadioOnHelper;->powerOffSatellite(Lcom/android/internal/telephony/Phone;)V

    :cond_8b
    return-void
.end method
