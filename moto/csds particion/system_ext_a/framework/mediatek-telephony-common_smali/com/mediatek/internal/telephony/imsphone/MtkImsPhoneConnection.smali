.class public Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
.super Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
.source "MtkImsPhoneConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;
    }
.end annotation


# static fields
.field private static final blacklist EXTRA_IMS_GWSD:Ljava/lang/String; = "ims_gwsd"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkImsPhoneConnection"

.field public static final blacklist STATE_AUDIO_RINGTONE:I = 0x1

.field public static final blacklist STATE_VIDEO_RINGTONE:I = 0x2

.field public static final blacklist SUPPORTS_AUDIO_RINGTONE:I = 0x1000

.field public static final blacklist SUPPORTS_VIDEO_RINGTONE:I = 0x2000


# instance fields
.field private blacklist mCallIdBeforeDisconnected:I

.field private blacklist mConferenceParticipants:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/ims/internal/ConferenceParticipant;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsIncomingCallDuringRttEmcGuard:Z

.field private blacklist mIsIncomingCallGwsd:Z

.field private blacklist mIsRttVideoSwitchSupported:Z

.field public blacklist mWasMultiparty:Z

.field public blacklist mWasPreMultipartyHost:Z


# direct methods
.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/ims/ImsCall;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;Z)V
    .registers 10
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "imsCall"    # Lcom/android/ims/ImsCall;
    .param p3, "ct"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
    .param p4, "parent"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;
    .param p5, "isUnknown"    # Z

    .line 101
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/ims/ImsCall;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;Z)V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    .line 77
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasMultiparty:Z

    .line 78
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasPreMultipartyHost:Z

    .line 81
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mCallIdBeforeDisconnected:I

    .line 91
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsRttVideoSwitchSupported:Z

    .line 93
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallGwsd:Z

    .line 580
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallDuringRttEmcGuard:Z

    .line 103
    if-eqz p2, :cond_2d

    invoke-virtual {p2}, Lcom/android/ims/ImsCall;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v2

    if-eqz v2, :cond_2d

    .line 104
    nop

    .line 105
    invoke-virtual {p2}, Lcom/android/ims/ImsCall;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v2

    const-string v3, "ims_gwsd"

    invoke-virtual {v2, v3}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraInt(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v1, :cond_2b

    move v0, v1

    :cond_2b
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallGwsd:Z

    .line 108
    :cond_2d
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->fetchIsRttVideoSwitchSupported(Lcom/android/internal/telephony/Phone;)V

    .line 109
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;ZZLcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;)V
    .registers 10
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "dialString"    # Ljava/lang/String;
    .param p3, "ct"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
    .param p4, "parent"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;
    .param p5, "isEmergency"    # Z
    .param p6, "isWpsCall"    # Z
    .param p7, "dialArgs"    # Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;

    .line 115
    invoke-direct/range {p0 .. p7}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;-><init>(Lcom/android/internal/telephony/Phone;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;ZZLcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;)V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    .line 77
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasMultiparty:Z

    .line 78
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasPreMultipartyHost:Z

    .line 81
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mCallIdBeforeDisconnected:I

    .line 91
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsRttVideoSwitchSupported:Z

    .line 93
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallGwsd:Z

    .line 580
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallDuringRttEmcGuard:Z

    .line 118
    invoke-static {p2}, Landroid/telephony/PhoneNumberUtils;->isUriNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 119
    iput-object p2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mAddress:Ljava/lang/String;

    .line 120
    const-string v0, ""

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mPostDialString:Ljava/lang/String;

    .line 123
    :cond_21
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->fetchIsRttVideoSwitchSupported(Lcom/android/internal/telephony/Phone;)V

    .line 124
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;[Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;Z)V
    .registers 8
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "participantsToDial"    # [Ljava/lang/String;
    .param p3, "ct"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
    .param p4, "parent"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;
    .param p5, "isEmergency"    # Z

    .line 129
    invoke-direct/range {p0 .. p5}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;-><init>(Lcom/android/internal/telephony/Phone;[Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;Z)V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    .line 77
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasMultiparty:Z

    .line 78
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasPreMultipartyHost:Z

    .line 81
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mCallIdBeforeDisconnected:I

    .line 91
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsRttVideoSwitchSupported:Z

    .line 93
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallGwsd:Z

    .line 580
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallDuringRttEmcGuard:Z

    .line 131
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->fetchIsRttVideoSwitchSupported(Lcom/android/internal/telephony/Phone;)V

    .line 132
    return-void
.end method

.method private blacklist extractPhoneNumber(Landroid/net/Uri;)Ljava/lang/String;
    .registers 6
    .param p1, "handle"    # Landroid/net/Uri;

    .line 346
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 348
    .local v0, "number":Ljava/lang/String;
    const-string v1, "[@;:]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 350
    .local v1, "numberParts":[Ljava/lang/String;
    array-length v2, v1

    if-nez v2, :cond_17

    .line 351
    const-string v2, "MtkImsPhoneConnection"

    const-string v3, "extractPhoneNumber(N) : no number in handle"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    const-string v2, ""

    return-object v2

    .line 354
    :cond_17
    const/4 v2, 0x0

    aget-object v2, v1, v2

    return-object v2
.end method

.method private blacklist fetchIsRttVideoSwitchSupported(Lcom/android/internal/telephony/Phone;)V
    .registers 5
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 627
    nop

    .line 628
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 629
    .local v0, "configMgr":Landroid/telephony/CarrierConfigManager;
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v1

    .line 630
    .local v1, "b":Landroid/os/PersistableBundle;
    if-eqz v1, :cond_20

    .line 631
    nop

    .line 632
    const-string v2, "rtt_supported_for_vt_bool"

    invoke-virtual {v1, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsRttVideoSwitchSupported:Z

    .line 634
    :cond_20
    return-void
.end method

.method private blacklist isParticipantHost([Landroid/net/Uri;Landroid/net/Uri;)Z
    .registers 10
    .param p1, "hostHandles"    # [Landroid/net/Uri;
    .param p2, "handle"    # Landroid/net/Uri;

    .line 313
    const/4 v0, 0x0

    if-eqz p1, :cond_2d

    array-length v1, p1

    if-eqz v1, :cond_2d

    if-nez p2, :cond_9

    goto :goto_2d

    .line 318
    :cond_9
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->extractPhoneNumber(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 321
    .local v1, "number":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 322
    return v0

    .line 325
    :cond_14
    array-length v2, p1

    move v3, v0

    :goto_16
    if-ge v3, v2, :cond_2c

    aget-object v4, p1, v3

    .line 326
    .local v4, "hostHandle":Landroid/net/Uri;
    if-nez v4, :cond_1d

    .line 327
    goto :goto_29

    .line 331
    :cond_1d
    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->extractPhoneNumber(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v5

    .line 335
    .local v5, "hostNumber":Ljava/lang/String;
    invoke-static {v5, v1}, Landroid/telephony/PhoneNumberUtils;->compare(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    .line 336
    .local v6, "isHost":Z
    if-eqz v6, :cond_29

    .line 337
    const/4 v0, 0x1

    return v0

    .line 325
    .end local v4    # "hostHandle":Landroid/net/Uri;
    .end local v5    # "hostNumber":Ljava/lang/String;
    .end local v6    # "isHost":Z
    :cond_29
    :goto_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 340
    :cond_2c
    return v0

    .line 314
    .end local v1    # "number":Ljava/lang/String;
    :cond_2d
    :goto_2d
    const-string v1, "MtkImsPhoneConnection"

    const-string v2, "isParticipantHost(N) : host or participant uri null"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    return v0
.end method

.method private blacklist isTestSim()Z
    .registers 4

    .line 644
    const/4 v0, 0x0

    .line 645
    .local v0, "isTestSim":Z
    const-string v1, "vendor.gsm.sim.ril.testsim"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 646
    const-string v1, "vendor.gsm.sim.ril.testsim.2"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 647
    const-string v1, "vendor.gsm.sim.ril.testsim.3"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 648
    const-string v1, "vendor.gsm.sim.ril.testsim.4"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    goto :goto_36

    :cond_34
    const/4 v1, 0x0

    goto :goto_37

    :cond_36
    :goto_36
    const/4 v1, 0x1

    :goto_37
    move v0, v1

    .line 649
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isTestSim: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkImsPhoneConnection"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    return v0
.end method

.method private blacklist removeHostAddress()V
    .registers 9

    .line 281
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 282
    .local v0, "hostAddresses":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/Uri;>;"
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v1, v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 285
    .local v1, "imsPhone":Lcom/android/internal/telephony/imsphone/ImsPhone;
    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCurrentSubscriberUris()[Landroid/net/Uri;

    move-result-object v2

    const-string v3, "MtkImsPhoneConnection"

    if-eqz v2, :cond_6c

    .line 286
    new-instance v2, Ljava/util/ArrayList;

    .line 287
    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getCurrentSubscriberUris()[Landroid/net/Uri;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 286
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 293
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Landroid/net/Uri;

    .line 294
    .local v2, "conferenceHostAddress":[Landroid/net/Uri;
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    move-object v2, v4

    check-cast v2, [Landroid/net/Uri;

    .line 296
    const/4 v4, 0x0

    .line 298
    .local v4, "hostParticipant":Lcom/android/ims/internal/ConferenceParticipant;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_35
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/ims/internal/ConferenceParticipant;

    .line 299
    .local v6, "participant":Lcom/android/ims/internal/ConferenceParticipant;
    invoke-virtual {v6}, Lcom/android/ims/internal/ConferenceParticipant;->getHandle()Landroid/net/Uri;

    move-result-object v7

    invoke-direct {p0, v2, v7}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->isParticipantHost([Landroid/net/Uri;Landroid/net/Uri;)Z

    move-result v7

    if-eqz v7, :cond_4d

    .line 300
    move-object v4, v6

    .line 301
    goto :goto_4e

    .line 303
    .end local v6    # "participant":Lcom/android/ims/internal/ConferenceParticipant;
    :cond_4d
    goto :goto_35

    .line 305
    :cond_4e
    :goto_4e
    if-eqz v4, :cond_55

    .line 306
    iget-object v5, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 308
    :cond_55
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "remove host participant: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    return-void

    .line 289
    .end local v2    # "conferenceHostAddress":[Landroid/net/Uri;
    .end local v4    # "hostParticipant":Lcom/android/ims/internal/ConferenceParticipant;
    :cond_6c
    const-string v2, "remove host participant failed "

    invoke-static {v3, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    return-void
.end method

.method private blacklist setConnectionAddressDisplay()V
    .registers 4

    .line 488
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection$Listener;

    .line 489
    .local v1, "l":Lcom/android/internal/telephony/Connection$Listener;
    instance-of v2, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    if-eqz v2, :cond_1c

    .line 490
    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;->onAddressDisplayChanged()V

    .line 492
    .end local v1    # "l":Lcom/android/internal/telephony/Connection$Listener;
    :cond_1c
    goto :goto_6

    .line 493
    :cond_1d
    return-void
.end method


# virtual methods
.method protected blacklist allowedUpdateMOAddress()Z
    .registers 2

    .line 576
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist applyLocalCallCapabilities(Landroid/telephony/ims/ImsCallProfile;I)I
    .registers 6
    .param p1, "localProfile"    # Landroid/telephony/ims/ImsCallProfile;
    .param p2, "capabilities"    # I

    .line 615
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->applyLocalCallCapabilities(Landroid/telephony/ims/ImsCallProfile;I)I

    move-result p2

    .line 616
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->isRttEnabledForCall()Z

    move-result v0

    .line 617
    .local v0, "isRttActive":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applyLocalCallCapabilities: isRttEnabledForCall="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mIsRttVideoSwitchSupported="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsRttVideoSwitchSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkImsPhoneConnection"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    if-eqz v0, :cond_37

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsRttVideoSwitchSupported:Z

    if-nez v1, :cond_37

    .line 620
    const/4 v1, 0x4

    invoke-static {p2, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->removeCapability(II)I

    move-result p2

    .line 623
    :cond_37
    return p2
.end method

.method protected blacklist applyVideoRingtoneCapabilities(Landroid/telephony/ims/ImsCallProfile;I)I
    .registers 10
    .param p1, "remoteProfile"    # Landroid/telephony/ims/ImsCallProfile;
    .param p2, "capabilities"    # I

    .line 498
    move v0, p2

    .line 499
    .local v0, "remoteCapabilities":I
    iget-object v1, p1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iget v1, v1, Landroid/telephony/ims/ImsStreamMediaProfile;->mVideoDirection:I

    .line 500
    .local v1, "ringtoneState":I
    const/16 v2, 0x1000

    const/16 v3, 0x2000

    if-ltz v1, :cond_3e

    .line 501
    and-int/lit8 v4, v1, 0x2

    const/4 v5, 0x2

    const-string v6, "MtkImsPhoneConnection"

    if-ne v4, v5, :cond_1c

    .line 502
    const-string v4, "Add video ringtone capability"

    invoke-static {v6, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    invoke-static {v0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->addCapability(II)I

    move-result v0

    goto :goto_25

    .line 505
    :cond_1c
    const-string v4, "Remove video ringtone capability"

    invoke-static {v6, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    invoke-static {v0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->removeCapability(II)I

    move-result v0

    .line 508
    :goto_25
    and-int/lit8 v3, v1, 0x1

    const/4 v4, 0x1

    if-ne v3, v4, :cond_34

    .line 509
    const-string v3, "Add audio ringtone capability"

    invoke-static {v6, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    invoke-static {v0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->addCapability(II)I

    move-result v0

    goto :goto_46

    .line 512
    :cond_34
    const-string v3, "Remove audio ringtone capability"

    invoke-static {v6, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    invoke-static {v0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->removeCapability(II)I

    move-result v0

    goto :goto_46

    .line 516
    :cond_3e
    invoke-static {v0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->removeCapability(II)I

    move-result v0

    .line 517
    invoke-static {v0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->removeCapability(II)I

    move-result v0

    .line 519
    :goto_46
    return v0
.end method

.method protected blacklist callNumberPresentation(Landroid/telephony/ims/ImsCallProfile;)I
    .registers 4
    .param p1, "callProfile"    # Landroid/telephony/ims/ImsCallProfile;

    .line 547
    nop

    .line 548
    const-string v0, "oir"

    invoke-virtual {p1, v0}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraInt(Ljava/lang/String;)I

    move-result v0

    .line 547
    invoke-static {v0}, Landroid/telephony/ims/ImsCallProfile;->OIRToPresentation(I)I

    move-result v0

    .line 550
    .local v0, "nump":I
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncoming:Z

    if-nez v1, :cond_10

    .line 551
    const/4 v0, 0x1

    .line 554
    :cond_10
    return v0
.end method

.method blacklist getCallId()I
    .registers 6

    .line 223
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    .line 224
    .local v0, "call":Lcom/android/ims/ImsCall;
    const/4 v1, -0x1

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->getCallSession()Landroid/telephony/ims/ImsCallSession;

    move-result-object v2

    if-nez v2, :cond_e

    goto :goto_25

    .line 228
    :cond_e
    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->getCallSession()Landroid/telephony/ims/ImsCallSession;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ims/ImsCallSession;->getCallId()Ljava/lang/String;

    move-result-object v2

    .line 229
    .local v2, "callId":Ljava/lang/String;
    if-nez v2, :cond_20

    .line 230
    const-string v3, "MtkImsPhoneConnection"

    const-string v4, "Abnormal! Call Id = null"

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    return v1

    .line 234
    :cond_20
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 225
    .end local v2    # "callId":Ljava/lang/String;
    :cond_25
    :goto_25
    return v1
.end method

.method blacklist getCallIdBeforeDisconnected()I
    .registers 2

    .line 245
    iget v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mCallIdBeforeDisconnected:I

    return v0
.end method

.method public blacklist getConferenceParticipantAddress(I)Ljava/lang/String;
    .registers 9
    .param p1, "index"    # I

    .line 256
    const-string v0, ""

    .line 258
    .local v0, "emptyAddress":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    const-string v2, "MtkImsPhoneConnection"

    if-nez v1, :cond_e

    .line 259
    const-string v1, "getConferenceParticipantAddress(): no XML information"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    return-object v0

    .line 263
    :cond_e
    if-ltz p1, :cond_5f

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_19

    goto :goto_5f

    .line 268
    :cond_19
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/ims/internal/ConferenceParticipant;

    .line 269
    .local v1, "participant":Lcom/android/ims/internal/ConferenceParticipant;
    if-nez v1, :cond_29

    .line 270
    const-string v3, "getConferenceParticipantAddress(): empty participant info"

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    return-object v0

    .line 274
    :cond_29
    invoke-virtual {v1}, Lcom/android/ims/internal/ConferenceParticipant;->getHandle()Landroid/net/Uri;

    move-result-object v3

    .line 275
    .local v3, "userEntity":Landroid/net/Uri;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getConferenceParticipantAddress(): ret="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 276
    invoke-static {v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 275
    invoke-static {v2, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 264
    .end local v1    # "participant":Lcom/android/ims/internal/ConferenceParticipant;
    .end local v3    # "userEntity":Landroid/net/Uri;
    :cond_5f
    :goto_5f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getConferenceParticipantAddress(): invalid index: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    return-object v0
.end method

.method blacklist getParentCallName()Ljava/lang/String;
    .registers 3

    .line 359
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    if-nez v0, :cond_7

    .line 360
    const-string v0, "Unknown"

    return-object v0

    .line 363
    :cond_7
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v1, v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    if-ne v0, v1, :cond_12

    .line 364
    const-string v0, "Foreground Call"

    return-object v0

    .line 365
    :cond_12
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v1, v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    if-ne v0, v1, :cond_1d

    .line 366
    const-string v0, "Background Call"

    return-object v0

    .line 367
    :cond_1d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v1, v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    if-ne v0, v1, :cond_28

    .line 368
    const-string v0, "Ringing Call"

    return-object v0

    .line 369
    :cond_28
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v1, v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mHandoverCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    if-ne v0, v1, :cond_33

    .line 370
    const-string v0, "Handover Call"

    return-object v0

    .line 372
    :cond_33
    const-string v0, "Abnormal"

    return-object v0
.end method

.method public blacklist hangup()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    if-eqz v0, :cond_17

    .line 143
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    const-string v1, "Hangup"

    const-string v2, "MtkImsphoneConnection.hangup"

    const-string v3, "CC"

    invoke-virtual {v0, v3, v1, p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->logDebugMessagesWithOpFormat(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V

    .line 148
    :cond_17
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->hangup()V

    .line 149
    return-void
.end method

.method public blacklist isConfHostBeforeHandover()Z
    .registers 2

    .line 384
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasPreMultipartyHost:Z

    return v0
.end method

.method public blacklist isIncomingCallDuringRttEmcGuard()Z
    .registers 3

    .line 597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isIncomingCallDuringRttEmcGuard: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallDuringRttEmcGuard:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsPhoneConnection"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallDuringRttEmcGuard:Z

    return v0
.end method

.method public declared-synchronized blacklist isIncomingCallGwsd()Z
    .registers 4

    monitor-enter p0

    .line 135
    :try_start_1
    const-string v0, "MtkImsPhoneConnection"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isIncomingCallGwsd: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallGwsd:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallGwsd:Z
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    monitor-exit p0

    return v0

    .line 134
    .end local p0    # "this":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    :catchall_1f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized blacklist isIncomingCallMultiparty()Z
    .registers 2

    monitor-enter p0

    .line 404
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mImsCall:Lcom/android/ims/ImsCall;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mImsCall:Lcom/android/ims/ImsCall;

    instance-of v0, v0, Lcom/mediatek/ims/MtkImsCall;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mImsCall:Lcom/android/ims/ImsCall;

    check-cast v0, Lcom/mediatek/ims/MtkImsCall;

    .line 405
    invoke-virtual {v0}, Lcom/mediatek/ims/MtkImsCall;->isIncomingCallMultiparty()Z

    move-result v0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_1a

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    goto :goto_18

    .end local p0    # "this":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    :cond_17
    const/4 v0, 0x0

    .line 404
    :goto_18
    monitor-exit p0

    return v0

    .line 403
    :catchall_1a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public blacklist isMultipartyBeforeHandover()Z
    .registers 2

    .line 394
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasMultiparty:Z

    return v0
.end method

.method protected blacklist needUpdateAddress(Ljava/lang/String;)Z
    .registers 4
    .param p1, "address"    # Ljava/lang/String;

    .line 559
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mAddress:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->equalsBaseDialString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update address = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " isMpty = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 561
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->isMultiparty()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 560
    const-string v1, "MtkImsPhoneConnection"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 568
    const/4 v0, 0x1

    return v0

    .line 571
    :cond_3a
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist notifyConferenceConnectionsConfigured(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/internal/telephony/Connection;",
            ">;)V"
        }
    .end annotation

    .line 468
    .local p1, "radioConnections":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/internal/telephony/Connection;>;"
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection$Listener;

    .line 469
    .local v1, "l":Lcom/android/internal/telephony/Connection$Listener;
    instance-of v2, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    if-eqz v2, :cond_1c

    .line 470
    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    invoke-virtual {v2, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;->onConferenceConnectionsConfigured(Ljava/util/ArrayList;)V

    .line 472
    .end local v1    # "l":Lcom/android/internal/telephony/Connection$Listener;
    :cond_1c
    goto :goto_6

    .line 473
    :cond_1d
    return-void
.end method

.method blacklist notifyConferenceParticipantsInvited(Z)V
    .registers 5
    .param p1, "isSuccess"    # Z

    .line 455
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection$Listener;

    .line 456
    .local v1, "l":Lcom/android/internal/telephony/Connection$Listener;
    instance-of v2, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    if-eqz v2, :cond_1c

    .line 457
    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    invoke-virtual {v2, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;->onConferenceParticipantsInvited(Z)V

    .line 459
    .end local v1    # "l":Lcom/android/internal/telephony/Connection$Listener;
    :cond_1c
    goto :goto_6

    .line 460
    :cond_1d
    return-void
.end method

.method public blacklist notifyRedialEcc(Z)V
    .registers 5
    .param p1, "isNeedUserConfirm"    # Z

    .line 476
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection$Listener;

    .line 477
    .local v1, "l":Lcom/android/internal/telephony/Connection$Listener;
    instance-of v2, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    if-eqz v2, :cond_1c

    .line 478
    move-object v2, v1

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;

    invoke-virtual {v2, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection$MtkListenerBase;->onRedialEcc(Z)V

    .line 480
    .end local v1    # "l":Lcom/android/internal/telephony/Connection$Listener;
    :cond_1c
    goto :goto_6

    .line 481
    :cond_1d
    return-void
.end method

.method public blacklist onDisconnect()Z
    .registers 2

    .line 153
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mDisconnected:Z

    if-nez v0, :cond_a

    .line 156
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getCallId()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mCallIdBeforeDisconnected:I

    .line 160
    :cond_a
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->onDisconnect()Z

    move-result v0

    return v0
.end method

.method public blacklist onDisconnectConferenceParticipant(Landroid/net/Uri;)V
    .registers 6
    .param p1, "endpoint"    # Landroid/net/Uri;

    .line 172
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    if-eqz v0, :cond_3f

    .line 173
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " remove: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 174
    invoke-static {v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 173
    const-string v2, "CC"

    const-string v3, "RemoveMember"

    invoke-virtual {v0, v2, v3, p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->logDebugMessagesWithOpFormat(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V

    .line 177
    :cond_3f
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->onDisconnectConferenceParticipant(Landroid/net/Uri;)V

    .line 178
    return-void
.end method

.method public blacklist setIncomingCallDuringRttEmcGuard(Z)V
    .registers 4
    .param p1, "isDuringRttGuard"    # Z

    .line 587
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallDuringRttEmcGuard:Z

    .line 588
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setIncomingCallDuringRttEmcGuard: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mIsIncomingCallDuringRttEmcGuard:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsPhoneConnection"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 590
    return-void
.end method

.method protected blacklist skipSwitchingCallToForeground()Z
    .registers 3

    .line 524
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v1, v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mHandoverCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    if-eq v0, v1, :cond_22

    .line 525
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update() - Switch Connection to foreground call:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsPhoneConnection"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    const/4 v0, 0x0

    return v0

    .line 528
    :cond_22
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist switchCallToBackgroundIfNecessary()V
    .registers 3

    .line 536
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v1, v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    if-ne v0, v1, :cond_38

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    .line 537
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->ignoreSwitchCallToBackground()Z

    move-result v0

    if-nez v0, :cond_38

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update() - Switch Connection to background call:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsPhoneConnection"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->detach(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V

    .line 540
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mOwner:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 541
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mParent:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->attach(Lcom/android/internal/telephony/Connection;)V

    .line 543
    :cond_38
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 206
    .local v0, "sb":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " state:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    const-string v1, " mParent:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getParentCallName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public blacklist updateAddressDisplay(Lcom/android/ims/ImsCall;)Z
    .registers 3
    .param p1, "imsCall"    # Lcom/android/ims/ImsCall;

    .line 189
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->updateAddressDisplay(Lcom/android/ims/ImsCall;)Z

    move-result v0

    .line 190
    .local v0, "changed":Z
    if-eqz v0, :cond_9

    .line 191
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->setConnectionAddressDisplay()V

    .line 193
    :cond_9
    return v0
.end method

.method public blacklist updateConferenceParticipants(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/ims/internal/ConferenceParticipant;",
            ">;)V"
        }
    .end annotation

    .line 410
    .local p1, "conferenceParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/android/ims/internal/ConferenceParticipant;>;"
    iput-object p1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mConferenceParticipants:Ljava/util/List;

    .line 411
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->removeHostAddress()V

    .line 412
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->updateConferenceParticipants(Ljava/util/List;)V

    .line 413
    return-void
.end method

.method public blacklist updateMediaCapabilities(Lcom/android/ims/ImsCall;)Z
    .registers 5
    .param p1, "imsCall"    # Lcom/android/ims/ImsCall;

    .line 604
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->updateMediaCapabilities(Lcom/android/ims/ImsCall;)Z

    move-result v0

    .line 606
    .local v0, "changed":Z
    if-eqz v0, :cond_22

    .line 607
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateMediaCapabilities capabilities = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getConnectionCapabilities()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkImsPhoneConnection"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    :cond_22
    return v0
.end method
