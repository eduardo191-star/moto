.class public final Lcom/android/i18n/timezone/TelephonyNetworkFinder;
.super Ljava/lang/Object;
.source "TelephonyNetworkFinder.java"


# instance fields
.field private final blacklist networksList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/i18n/timezone/TelephonyNetwork;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist networksMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;",
            "Lcom/android/i18n/timezone/TelephonyNetwork;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor blacklist <init>(Ljava/util/List;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/i18n/timezone/TelephonyNetwork;",
            ">;",
            "Ljava/util/Map<",
            "Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;",
            "Lcom/android/i18n/timezone/TelephonyNetwork;",
            ">;)V"
        }
    .end annotation

    .line 70
    .local p1, "networksList":Ljava/util/List;, "Ljava/util/List<Lcom/android/i18n/timezone/TelephonyNetwork;>;"
    .local p2, "networksMap":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;Lcom/android/i18n/timezone/TelephonyNetwork;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/i18n/timezone/TelephonyNetworkFinder;->networksList:Ljava/util/List;

    .line 72
    iput-object p2, p0, Lcom/android/i18n/timezone/TelephonyNetworkFinder;->networksMap:Ljava/util/Map;

    .line 73
    return-void
.end method

.method public static blacklist create(Ljava/util/List;)Lcom/android/i18n/timezone/TelephonyNetworkFinder;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/i18n/timezone/TelephonyNetwork;",
            ">;)",
            "Lcom/android/i18n/timezone/TelephonyNetworkFinder;"
        }
    .end annotation

    .line 45
    .local p0, "networksList":Ljava/util/List;, "Ljava/util/List<Lcom/android/i18n/timezone/TelephonyNetwork;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 46
    .local v0, "validCountryIsoCodes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Ljava/util/Locale;->getISOCountries()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_19

    aget-object v4, v1, v3

    .line 47
    .local v4, "validCountryIsoCode":Ljava/lang/String;
    invoke-static {v4}, Lcom/android/i18n/timezone/XmlUtils;->normalizeCountryIso(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 46
    .end local v4    # "validCountryIsoCode":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 50
    :cond_19
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 51
    .local v1, "networksMap":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;Lcom/android/i18n/timezone/TelephonyNetwork;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/i18n/timezone/TelephonyNetwork;

    .line 52
    .local v3, "network":Lcom/android/i18n/timezone/TelephonyNetwork;
    invoke-virtual {v3}, Lcom/android/i18n/timezone/TelephonyNetwork;->getCountryIsoCode()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5c

    .line 53
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unrecognized country code: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcom/android/i18n/timezone/TelephonyNetwork;->getCountryIsoCode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " for telephony network="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/i18n/util/Log;->w(Ljava/lang/String;)V

    .line 57
    :cond_5c
    invoke-virtual {v3}, Lcom/android/i18n/timezone/TelephonyNetwork;->getMccMnc()Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;

    move-result-object v4

    .line 58
    .local v4, "mccMnc":Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;
    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/i18n/timezone/TelephonyNetwork;

    .line 59
    .local v5, "existingEntry":Lcom/android/i18n/timezone/TelephonyNetwork;
    if-eqz v5, :cond_8e

    .line 60
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Duplicate MccMnc detected for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ". New entry="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " replacing previous entry."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/i18n/util/Log;->w(Ljava/lang/String;)V

    .line 63
    .end local v3    # "network":Lcom/android/i18n/timezone/TelephonyNetwork;
    .end local v4    # "mccMnc":Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;
    .end local v5    # "existingEntry":Lcom/android/i18n/timezone/TelephonyNetwork;
    :cond_8e
    goto :goto_22

    .line 64
    :cond_8f
    new-instance v2, Lcom/android/i18n/timezone/TelephonyNetworkFinder;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 65
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/android/i18n/timezone/TelephonyNetworkFinder;-><init>(Ljava/util/List;Ljava/util/Map;)V

    .line 64
    return-object v2
.end method


# virtual methods
.method public blacklist test-api findNetworkByMccMnc(Ljava/lang/String;Ljava/lang/String;)Lcom/android/i18n/timezone/TelephonyNetwork;
    .registers 5
    .param p1, "mcc"    # Ljava/lang/String;
    .param p2, "mnc"    # Ljava/lang/String;

    .line 82
    iget-object v0, p0, Lcom/android/i18n/timezone/TelephonyNetworkFinder;->networksMap:Ljava/util/Map;

    new-instance v1, Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;

    invoke-direct {v1, p1, p2}, Lcom/android/i18n/timezone/TelephonyNetwork$MccMnc;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/i18n/timezone/TelephonyNetwork;

    return-object v0
.end method

.method public blacklist getAll()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/i18n/timezone/TelephonyNetwork;",
            ">;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/android/i18n/timezone/TelephonyNetworkFinder;->networksList:Ljava/util/List;

    return-object v0
.end method
