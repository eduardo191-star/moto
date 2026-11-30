.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;
.super Ljava/lang/Object;
.source "NetworkRanker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;
    }
.end annotation


# static fields
.field private static final PREFERRED_TRANSPORTS_ORDER:[I


# instance fields
.field private volatile mConf:Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;


# direct methods
.method public static synthetic $r8$lambda$5-8GPksBuBbBRl5wQSHSe4taPzI(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 305
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$83I0kJBbu0nZB6BGjlW3Ft5QiXY(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 220
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public static synthetic $r8$lambda$A3TW-AzIefOcnwihYYv7mSYgGxc([ILandroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 316
    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$AQ8haFFjrKv9Qs8tvNOJ0eKV8uM(Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 2

    .line 116
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->satisfies(Landroid/net/NetworkRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$DNdeUY6CH-RbUOiN1O-SKFctTMw(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 251
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/16 v0, 0x38

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Dku8KR_3LL2FFP7ltF_-6LmoAVQ(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 352
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/16 v0, 0x36

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$ENurhsGXQo3pPEA0pGjyjiwuzI8(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 200
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$EPaXYEChbwTJ7K7RvT4aDV93fpE(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 257
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/16 v0, 0x3d

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$X4hb0D5Ber4SZ--YkqVOb-zUjAg(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 344
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$aoqsOA87EhryPJw341nh5TonlEE(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->lambda$applyYieldToBadWifiPolicy$2(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$i3atmeS7D6-gGhsG3UPGtZgXR3c(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 208
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ladKR_pQFwG9H--skEnz8Nqn-dU(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 3

    .line 272
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object v0

    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 273
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$n_VIt0qvl0SIAkmTf8lmkKEyGCI(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 283
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$r9jj-9FaqX4ySVhMLDV2zNNCuMA(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->lambda$applyYieldToBadWifiPolicy$4(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$t2isIdrfhV3Oh4pTXhFRJqNvbUU(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 3

    .line 264
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 265
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object p0

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$yEn8VlRpeISFDobJv_TjDMYreyE(ILandroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 331
    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x1

    .line 123
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->PREFERRED_TRANSPORTS_ORDER:[I

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;)V
    .registers 2

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->setConfiguration(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;)V

    return-void
.end method

.method private applyYieldToBadWifiPolicy(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 6

    .line 200
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda11;-><init>()V

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_17

    .line 204
    :cond_c
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda12;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;)V

    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v0

    if-nez v0, :cond_18

    :goto_17
    return-void

    .line 208
    :cond_18
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda13;-><init>()V

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->all(Ljava/util/Collection;Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 212
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 213
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 214
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda14;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;)V

    invoke-static {v1, v2, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 215
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    .line 219
    :cond_39
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 220
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda15;-><init>()V

    invoke-static {p0, v0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private isPreferredBadWiFi(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 6

    .line 157
    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object v0

    .line 158
    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object p1

    const/4 v1, 0x1

    .line 161
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_11

    return v3

    :cond_11
    const/16 v2, 0x3f

    .line 163
    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    return v3

    :cond_1a
    const/16 v2, 0x3a

    .line 165
    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result v2

    if-eqz v2, :cond_23

    return v3

    .line 167
    :cond_23
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->mConf:Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;->activelyPreferBadWifi()Z

    move-result p0

    const/16 v2, 0x3e

    if-eqz p0, :cond_44

    const/16 p0, 0x37

    .line 169
    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    if-nez p0, :cond_36

    return v3

    :cond_36
    const/16 p0, 0x11

    .line 172
    invoke-virtual {p1, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-nez p0, :cond_3f

    return v1

    .line 176
    :cond_3f
    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0

    .line 180
    :cond_44
    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/FullScore;->hasPolicy(I)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$applyYieldToBadWifiPolicy$2(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 204
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->isPreferredBadWiFi(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$applyYieldToBadWifiPolicy$4(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 2

    .line 214
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->isPreferredBadWiFi(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z

    move-result p0

    return p0
.end method

.method private static partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V
    .registers 6

    .line 135
    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 136
    invoke-interface {p3}, Ljava/util/List;->clear()V

    .line 137
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 138
    invoke-interface {p1, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 139
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 141
    :cond_1e
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_22
    return-void
.end method


# virtual methods
.method public getBestNetwork(Landroid/net/NetworkRequest;Ljava/util/Collection;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
    .registers 5

    .line 116
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda10;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda10;-><init>(Landroid/net/NetworkRequest;)V

    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->filter(Ljava/util/Collection;Ljava/util/function/Predicate;)Ljava/util/ArrayList;

    move-result-object p1

    .line 117
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_18

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-object p0

    .line 118
    :cond_18
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-gtz p2, :cond_20

    const/4 p0, 0x0

    return-object p0

    .line 119
    :cond_20
    invoke-virtual {p0, p1, p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->getBestNetworkByPolicy(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    return-object p0
.end method

.method public getBestNetworkByPolicy(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;
    .registers 11

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    .line 235
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 236
    new-instance v1, Ljava/util/ArrayList;

    .line 237
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 251
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 253
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_29

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 254
    :cond_29
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_3a

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_3a

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 257
    :cond_3a
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, v2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 259
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v2, v4, :cond_4f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 260
    :cond_4f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_60

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_60

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 264
    :cond_60
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p1, v2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 267
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ne v2, v4, :cond_75

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 268
    :cond_75
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_86

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_86

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 272
    :cond_86
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p1, v2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 278
    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->applyYieldToBadWifiPolicy(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 279
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ne p0, v4, :cond_9e

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 280
    :cond_9e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_af

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_af

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 283
    :cond_af
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda4;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p1, p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 285
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ne p0, v4, :cond_c4

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 286
    :cond_c4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_d5

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_d5

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 305
    :cond_d5
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda5;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {p1, p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 307
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_10b

    .line 313
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    move p1, v3

    :goto_e8
    if-ge p1, p0, :cond_103

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 p1, p1, 0x1

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    .line 314
    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object v2

    .line 315
    new-instance v5, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda6;

    invoke-direct {v5, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda6;-><init>([I)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_e8

    .line 320
    :cond_103
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 321
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 323
    :cond_10b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-ne v4, p0, :cond_118

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 330
    :cond_118
    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->PREFERRED_TRANSPORTS_ORDER:[I

    array-length v2, p0

    move v5, v3

    :goto_11c
    if-ge v5, v2, :cond_14a

    aget v6, p0, v5

    .line 331
    new-instance v7, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda7;

    invoke-direct {v7, v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda7;-><init>(I)V

    invoke-static {p1, v7, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 333
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ne v6, v4, :cond_135

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 334
    :cond_135
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_147

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lez v6, :cond_147

    .line 335
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_14a

    :cond_147
    add-int/lit8 v5, v5, 0x1

    goto :goto_11c

    .line 344
    :cond_14a
    :goto_14a
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda8;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda8;-><init>()V

    invoke-static {p1, p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 345
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ne p0, v4, :cond_15f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 346
    :cond_15f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_170

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_170

    .line 347
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 352
    :cond_170
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda9;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$$ExternalSyntheticLambda9;-><init>()V

    invoke-static {p1, p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->partitionInto(Ljava/util/List;Ljava/util/function/Predicate;Ljava/util/List;Ljava/util/List;)V

    .line 354
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ne p0, v4, :cond_185

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0

    .line 355
    :cond_185
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_196

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lez p0, :cond_196

    .line 356
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 361
    :cond_196
    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19d

    return-object p2

    .line 365
    :cond_19d
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    return-object p0
.end method

.method public getConfiguration()Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;
    .registers 1

    .line 106
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->mConf:Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;

    return-object p0
.end method

.method public mightBeat(Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Z
    .registers 6

    .line 391
    invoke-interface {p3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;->getCapsNoCopy()Landroid/net/NetworkCapabilities;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/NetworkRequest;->canBeSatisfiedBy(Landroid/net/NetworkCapabilities;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return v0

    :cond_c
    const/4 p1, 0x1

    if-nez p2, :cond_10

    return p1

    .line 397
    :cond_10
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 398
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 399
    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 400
    invoke-virtual {p0, v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->getBestNetworkByPolicy(Ljava/util/List;Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Scoreable;

    move-result-object p0

    if-ne p3, p0, :cond_22

    return p1

    :cond_22
    return v0
.end method

.method public setConfiguration(Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;)V
    .registers 2

    .line 100
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker;->mConf:Landroid/net/connectivity/com/android/server/connectivity/NetworkRanker$Configuration;

    return-void
.end method
