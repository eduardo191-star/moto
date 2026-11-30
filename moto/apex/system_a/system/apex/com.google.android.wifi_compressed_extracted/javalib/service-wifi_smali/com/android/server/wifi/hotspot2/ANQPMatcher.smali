.class public abstract Lcom/android/server/wifi/hotspot2/ANQPMatcher;
.super Ljava/lang/Object;
.source "ANQPMatcher.java"


# direct methods
.method private static matchCellularNetwork(Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z
    .registers 4

    .line 176
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;->getPlmns()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 177
    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchMccMnc(Ljava/lang/String;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method public static matchDomainName(Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;Ljava/lang/String;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 54
    :cond_4
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->getDomains()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 55
    invoke-static {p1, v1}, Lcom/android/server/wifi/hotspot2/DomainMatcher;->arg2SubdomainOfArg1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_20

    return v3

    :cond_20
    if-eqz p2, :cond_c

    if-nez p3, :cond_25

    goto :goto_c

    .line 65
    :cond_25
    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/Utils;->splitDomain(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/hotspot2/Utils;->getMccMnc(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p2, p3}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchMccMnc(Ljava/lang/String;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    return v3

    :cond_34
    return v0
.end method

.method private static matchMccMnc(Ljava/lang/String;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_18

    .line 196
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_18

    if-nez p0, :cond_c

    goto :goto_18

    .line 200
    :cond_c
    invoke-virtual {p1, p0}, Lcom/android/server/wifi/IMSIParameter;->matchesMccMnc(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_13

    return v0

    .line 206
    :cond_13
    invoke-virtual {p2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_18
    :goto_18
    return v0
.end method

.method public static matchNAIRealm(Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2a

    .line 113
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->getRealmDataList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_2a

    .line 117
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->getRealmDataList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;

    .line 118
    invoke-static {v1, p1}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchNAIRealmData(Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_2a
    :goto_2a
    return v0
.end method

.method private static matchNAIRealmData(Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;Ljava/lang/String;)Z
    .registers 3

    .line 156
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmData;->getRealms()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 157
    invoke-static {p1, v0}, Lcom/android/server/wifi/hotspot2/DomainMatcher;->arg2SubdomainOfArg1(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method public static matchRoamingConsortium(Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;[JZ)J
    .registers 12

    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    :cond_5
    if-nez p1, :cond_8

    return-wide v0

    .line 90
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->getOIs()Ljava/util/List;

    move-result-object p0

    .line 91
    array-length v2, p1

    const/4 v3, 0x0

    move-wide v4, v0

    :goto_f
    if-ge v3, v2, :cond_2c

    aget-wide v6, p1, v3

    .line 92
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {p0, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_26

    if-nez p2, :cond_20

    return-wide v6

    :cond_20
    cmp-long v8, v4, v0

    if-nez v8, :cond_29

    move-wide v4, v6

    goto :goto_29

    :cond_26
    if-eqz p2, :cond_29

    return-wide v0

    :cond_29
    :goto_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2c
    return-wide v4
.end method

.method public static matchThreeGPPNetwork(Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 139
    :cond_4
    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->getNetworks()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;

    .line 140
    invoke-static {v1, p1, p2}, Lcom/android/server/wifi/hotspot2/ANQPMatcher;->matchCellularNetwork(Lcom/android/server/wifi/hotspot2/anqp/CellularNetwork;Lcom/android/server/wifi/IMSIParameter;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_20
    return v0
.end method
