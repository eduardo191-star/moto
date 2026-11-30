.class public Lcom/android/internal/telephony/data/TelephonyNetworkFactory;
.super Lcom/android/internal/telephony/NetworkFactory;
.source "TelephonyNetworkFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;
    }
.end annotation


# static fields
.field protected static final blacklist DBG:Z = true

.field public static final blacklist EVENT_ACTIVE_PHONE_SWITCH:I = 0x1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final blacklist EVENT_SUBSCRIPTION_CHANGED:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field


# instance fields
.field public final blacklist LOG_TAG:Ljava/lang/String;

.field private final blacklist mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

.field private final blacklist mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field public final blacklist mInternalHandler:Landroid/os/Handler;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;

.field private final blacklist mNetworkRequests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/internal/telephony/data/TelephonyNetworkRequest;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

.field private blacklist mSubscriptionId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$monActivePhoneSwitch(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->onActivePhoneSwitch()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monNeedNetworkFor(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->onNeedNetworkFor(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monReleaseNetworkFor(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->onReleaseNetworkFor(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monSubIdChange(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->onSubIdChange()V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Looper;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 9
    .param p1    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 95
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TelephonyNetworkFactory["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-direct {p0, p1, v0, v1, v4}, Lcom/android/internal/telephony/NetworkFactory;-><init>(Landroid/os/Looper;Landroid/content/Context;Ljava/lang/String;Landroid/net/NetworkCapabilities;)V

    .line 67
    new-instance v0, Lcom/android/internal/telephony/LocalLog;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 71
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mNetworkRequests:Ljava/util/Map;

    .line 97
    iput-object p2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 98
    iput-object p3, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 99
    new-instance p3, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;

    invoke-direct {p3, p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$InternalHandler;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mInternalHandler:Landroid/os/Handler;

    .line 101
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getAccessNetworksManager()Lcom/android/internal/telephony/data/AccessNetworksManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 103
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->makeNetworkFilterByPhoneId(I)Landroid/net/NetworkCapabilities;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkFactory;->setCapabilityFilter(Landroid/net/NetworkCapabilities;)V

    const/16 p1, 0x32

    .line 104
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/NetworkFactory;->setScoreFilter(I)V

    .line 106
    invoke-static {}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 109
    invoke-virtual {p1, p3, v0, v4}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerForActivePhoneSwitch(Landroid/os/Handler;ILjava/lang/Object;)V

    const/4 p1, -0x1

    .line 112
    iput p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mSubscriptionId:I

    .line 113
    new-instance p1, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$1;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory$1;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkFactory;)V

    .line 120
    invoke-virtual {p2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object p2

    const-class p3, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/SubscriptionManager;

    .line 121
    invoke-virtual {p2, p1}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 123
    invoke-virtual {p0}, Lcom/android/internal/telephony/NetworkFactory;->register()V

    return-void
.end method

.method private static blacklist getAction(ZZ)I
    .registers 2

    .line 0
    if-nez p0, :cond_6

    if-eqz p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    if-eqz p0, :cond_c

    if-nez p1, :cond_c

    const/4 p0, 0x2

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist getTransportTypeFromNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)I
    .registers 2

    .line 213
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getApnTypeNetworkCapability()I

    move-result p1

    if-ltz p1, :cond_d

    .line 215
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    .line 216
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/AccessNetworksManager;->getPreferredTransportByNetworkCapability(I)I

    move-result p0

    goto :goto_e

    :cond_d
    const/4 p0, 0x1

    :goto_e
    return p0
.end method

.method private blacklist makeNetworkFilterByPhoneId(I)Landroid/net/NetworkCapabilities;
    .registers 2

    .line 127
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->makeNetworkFilter(I)Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private blacklist onActivePhoneSwitch()V
    .registers 9

    .line 233
    const-string v0, "onActivePhoneSwitch"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->logl(Ljava/lang/String;)V

    .line 234
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mNetworkRequests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 235
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 236
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eq v1, v3, :cond_31

    move v1, v4

    goto :goto_32

    :cond_31
    const/4 v1, 0x0

    .line 238
    :goto_32
    iget-object v5, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    iget-object v6, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 239
    invoke-virtual {v6}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v6

    .line 238
    invoke-virtual {v5, v2, v6}, Lcom/android/internal/telephony/data/PhoneSwitcher;->shouldApplyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result v5

    .line 241
    invoke-static {v1, v5}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->getAction(ZZ)I

    move-result v1

    if-nez v1, :cond_45

    goto :goto_f

    .line 245
    :cond_45
    invoke-virtual {p0, v2, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mtkIgnoreCapabilityCheck(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result v6

    if-eqz v6, :cond_4c

    goto :goto_f

    .line 250
    :cond_4c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onActivePhoneSwitch: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v1, v4, :cond_5b

    .line 251
    const-string v7, "Requesting"

    goto :goto_5d

    :cond_5b
    const-string v7, "Releasing"

    :goto_5d
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " network request "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 250
    invoke-virtual {p0, v6}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->logl(Ljava/lang/String;)V

    .line 252
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->getTransportTypeFromNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)I

    move-result v6

    if-ne v1, v4, :cond_88

    .line 254
    invoke-virtual {v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getNativeNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object v1

    iget v4, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mSubscriptionId:I

    invoke-static {v1, v4}, Lcom/android/internal/telephony/metrics/NetworkRequestsStats;->addNetworkRequest(Landroid/net/NetworkRequest;I)V

    .line 256
    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->addNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    goto :goto_94

    :cond_88
    const/4 v4, 0x2

    if-ne v1, v4, :cond_94

    .line 258
    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->removeNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    .line 261
    :cond_94
    :goto_94
    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mNetworkRequests:Ljava/util/Map;

    if-eqz v5, :cond_99

    move v3, v6

    .line 262
    :cond_99
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 261
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_f

    :cond_a2
    return-void
.end method

.method private blacklist onNeedNetworkFor(Landroid/os/Message;)V
    .registers 5
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 285
    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkRequest;

    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v0, p1, v1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;-><init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 287
    iget-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 288
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    .line 287
    invoke-virtual {p1, v0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->shouldApplyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result p1

    .line 290
    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mNetworkRequests:Ljava/util/Map;

    if-eqz p1, :cond_22

    .line 291
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->getTransportTypeFromNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)I

    move-result v2

    goto :goto_23

    :cond_22
    const/4 v2, -0x1

    .line 290
    :goto_23
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNeedNetworkFor "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " shouldApply "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->logl(Ljava/lang/String;)V

    if-nez p1, :cond_4f

    const/4 p1, 0x1

    .line 298
    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mtkIgnoreCapabilityCheck(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result p1

    if-eqz p1, :cond_61

    .line 300
    :cond_4f
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getNativeNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    iget v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mSubscriptionId:I

    invoke-static {p1, v1}, Lcom/android/internal/telephony/metrics/NetworkRequestsStats;->addNetworkRequest(Landroid/net/NetworkRequest;I)V

    .line 302
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->addNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    :cond_61
    return-void
.end method

.method private blacklist onReleaseNetworkFor(Landroid/os/Message;)V
    .registers 5
    .param p1    # Landroid/os/Message;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 314
    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkRequest;

    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v0, p1, v1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;-><init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 316
    iget-object p1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mNetworkRequests:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_1e

    const/4 p1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p1, 0x0

    .line 319
    :goto_1f
    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mNetworkRequests:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReleaseNetworkFor "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " applied "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->logl(Ljava/lang/String;)V

    if-nez p1, :cond_49

    const/4 p1, 0x2

    .line 325
    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mtkIgnoreCapabilityCheck(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z

    move-result p1

    if-eqz p1, :cond_52

    .line 327
    :cond_49
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetworkController;->removeNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)V

    :cond_52
    return-void
.end method

.method private blacklist onSubIdChange()V
    .registers 4

    .line 269
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0

    .line 270
    iget v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mSubscriptionId:I

    if-eq v1, v0, :cond_35

    .line 271
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSubIdChange "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mSubscriptionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "->"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->logl(Ljava/lang/String;)V

    .line 272
    iput v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mSubscriptionId:I

    .line 273
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->makeNetworkFilter(I)Landroid/net/NetworkCapabilities;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/NetworkFactory;->setCapabilityFilter(Landroid/net/NetworkCapabilities;)V

    :cond_35
    return-void
.end method


# virtual methods
.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 348
    new-instance v0, Lcom/android/internal/telephony/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 349
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TelephonyNetworkFactory-"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 350
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 351
    const-string p2, "Network Requests:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 352
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 353
    iget-object p2, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mNetworkRequests:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_36
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 354
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 355
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 356
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v2, -0x1

    if-eq v1, v2, :cond_6f

    .line 357
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " applied on "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_71

    :cond_6f
    const-string v1, " not applied"

    :goto_71
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 356
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_36

    .line 359
    :cond_7c
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 360
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 361
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 362
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 363
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 364
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    return-void
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 2

    .line 332
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist logl(Ljava/lang/String;)V
    .registers 2

    .line 336
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->log(Ljava/lang/String;)V

    .line 337
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist makeNetworkFilter(I)Landroid/net/NetworkCapabilities;
    .registers 10
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 139
    new-instance v0, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {v0}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    const/4 v1, 0x0

    .line 140
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 141
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 142
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v2, 0x2

    .line 143
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v3, 0x3

    .line 144
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v4, 0x4

    .line 145
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v5, 0x5

    .line 146
    invoke-virtual {v0, v5}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/4 v6, 0x7

    .line 147
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v6, 0x8

    .line 148
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v6, 0x21

    .line 149
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v6, 0x9

    .line 150
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v6, 0x1d

    .line 151
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v6, 0xa

    .line 152
    invoke-virtual {v0, v6}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0xd

    .line 153
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0x1c

    .line 154
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0xc

    .line 155
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0x17

    .line 156
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0x22

    .line 157
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0x23

    .line 158
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0x1f

    .line 160
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const/16 v7, 0x1e

    .line 161
    invoke-virtual {v0, v7}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 163
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 164
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 165
    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 166
    invoke-virtual {v0, v4}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    .line 167
    invoke-virtual {v0, v5}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    new-instance v1, Landroid/net/TelephonyNetworkSpecifier$Builder;

    invoke-direct {v1}, Landroid/net/TelephonyNetworkSpecifier$Builder;-><init>()V

    .line 169
    invoke-virtual {v1, p1}, Landroid/net/TelephonyNetworkSpecifier$Builder;->setSubscriptionId(I)Landroid/net/TelephonyNetworkSpecifier$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/TelephonyNetworkSpecifier$Builder;->build()Landroid/net/TelephonyNetworkSpecifier;

    move-result-object p1

    .line 168
    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 171
    iget-object v0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->satelliteInternet()Z

    move-result v0

    if-eqz v0, :cond_b0

    .line 174
    :try_start_a7
    invoke-virtual {p1, v6}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;
    :try_end_aa
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a7 .. :try_end_aa} :catch_ab

    goto :goto_b0

    .line 176
    :catch_ab
    const-string v0, "TRANSPORT_SATELLITE is not supported."

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->log(Ljava/lang/String;)V

    .line 180
    :cond_b0
    :goto_b0
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method protected blacklist mtkIgnoreCapabilityCheck(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z
    .registers 3

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public blacklist needNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 3
    .param p1    # Landroid/net/NetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 279
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mInternalHandler:Landroid/os/Handler;

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 280
    iput-object p1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 281
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist releaseNetworkFor(Landroid/net/NetworkRequest;)V
    .registers 3
    .param p1    # Landroid/net/NetworkRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 308
    iget-object p0, p0, Lcom/android/internal/telephony/data/TelephonyNetworkFactory;->mInternalHandler:Landroid/os/Handler;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 309
    iput-object p1, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 310
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
