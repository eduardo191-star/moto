.class public final Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils;
.super Ljava/lang/Object;
.source "LinkPropertiesUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;,
        Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareOrUpdateResult;
    }
.end annotation


# static fields
.field public static final blacklist MAX_MTU:I = 0x2710

.field public static final blacklist MIN_MTU:I = 0x44

.field public static final blacklist MIN_MTU_V6:I = 0x500


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist compareAddresses(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;
    .registers 5
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/LinkProperties;",
            "Landroid/net/LinkProperties;",
            ")",
            "Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult<",
            "Landroid/net/LinkAddress;",
            ">;"
        }
    .end annotation

    .line 151
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    const/4 v1, 0x0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v2

    goto :goto_b

    :cond_a
    move-object v2, v1

    .line 152
    :goto_b
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v1

    :cond_11
    invoke-direct {v0, v2, v1}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    .line 151
    return-object v0
.end method

.method public static blacklist compareAllAddresses(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;
    .registers 5
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/LinkProperties;",
            "Landroid/net/LinkProperties;",
            ")",
            "Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .line 165
    const/4 v0, 0x0

    if-eqz p0, :cond_11

    .line 166
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->map(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_12

    .line 167
    :cond_11
    move-object v1, v0

    :goto_12
    nop

    .line 168
    .local v1, "leftAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    if-eqz p1, :cond_23

    .line 169
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v0

    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->map(Ljava/util/Collection;Ljava/util/function/Function;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_24

    .line 170
    :cond_23
    nop

    :goto_24
    nop

    .line 174
    .local v0, "rightAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;

    invoke-direct {v2, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/LinkPropertiesUtils$CompareResult;-><init>(Ljava/util/Collection;Ljava/util/Collection;)V

    return-object v2
.end method

.method public static blacklist isIdenticalAddresses(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Z
    .registers 6
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;

    .line 204
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAddresses()Ljava/util/List;

    move-result-object v0

    .line 205
    .local v0, "leftAddresses":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/net/InetAddress;>;"
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getAddresses()Ljava/util/List;

    move-result-object v1

    .line 206
    .local v1, "rightAddresses":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/net/InetAddress;>;"
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    if-ne v2, v3, :cond_17

    .line 207
    invoke-interface {v0, v1}, Ljava/util/Collection;->containsAll(Ljava/util/Collection;)Z

    move-result v2

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    .line 206
    :goto_18
    return v2
.end method

.method public static blacklist isIdenticalAllLinkAddresses(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Z
    .registers 7
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;

    .line 187
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 188
    :cond_4
    const/4 v0, 0x0

    if-eqz p0, :cond_22

    if-nez p1, :cond_a

    goto :goto_22

    .line 189
    :cond_a
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v1

    .line 190
    .local v1, "leftAddresses":Ljava/util/List;, "Ljava/util/List<Landroid/net/LinkAddress;>;"
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getAllLinkAddresses()Ljava/util/List;

    move-result-object v2

    .line 191
    .local v2, "rightAddresses":Ljava/util/List;, "Ljava/util/List<Landroid/net/LinkAddress;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-eq v3, v4, :cond_1d

    return v0

    .line 192
    :cond_1d
    invoke-interface {v1, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    return v0

    .line 188
    .end local v1    # "leftAddresses":Ljava/util/List;, "Ljava/util/List<Landroid/net/LinkAddress;>;"
    .end local v2    # "rightAddresses":Ljava/util/List;, "Ljava/util/List<Landroid/net/LinkAddress;>;"
    :cond_22
    :goto_22
    return v0
.end method

.method public static blacklist isIdenticalDnses(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Z
    .registers 9
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;

    .line 219
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v0

    .line 220
    .local v0, "leftDnses":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/net/InetAddress;>;"
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getDnsServers()Ljava/util/List;

    move-result-object v1

    .line 222
    .local v1, "rightDnses":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/net/InetAddress;>;"
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v2

    .line 223
    .local v2, "leftDomains":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v3

    .line 224
    .local v3, "rightDomains":Ljava/lang/String;
    const/4 v4, 0x0

    if-nez v2, :cond_16

    .line 225
    if-eqz v3, :cond_1d

    return v4

    .line 227
    :cond_16
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1d

    return v4

    .line 229
    :cond_1d
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v5

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v6

    if-ne v5, v6, :cond_2c

    .line 230
    invoke-interface {v0, v1}, Ljava/util/Collection;->containsAll(Ljava/util/Collection;)Z

    move-result v4

    goto :goto_2d

    :cond_2c
    nop

    .line 229
    :goto_2d
    return v4
.end method

.method public static blacklist isIdenticalHttpProxy(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Z
    .registers 4
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;

    .line 242
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isIdenticalInterfaceName(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Z
    .registers 4
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;

    .line 254
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public static blacklist isIdenticalRoutes(Landroid/net/LinkProperties;Landroid/net/LinkProperties;)Z
    .registers 6
    .param p0, "left"    # Landroid/net/LinkProperties;
    .param p1, "right"    # Landroid/net/LinkProperties;

    .line 266
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v0

    .line 267
    .local v0, "leftRoutes":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/RouteInfo;>;"
    invoke-virtual {p1}, Landroid/net/LinkProperties;->getRoutes()Ljava/util/List;

    move-result-object v1

    .line 268
    .local v1, "rightRoutes":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/net/RouteInfo;>;"
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    if-ne v2, v3, :cond_17

    .line 269
    invoke-interface {v0, v1}, Ljava/util/Collection;->containsAll(Ljava/util/Collection;)Z

    move-result v2

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    .line 268
    :goto_18
    return v2
.end method

.method public static blacklist isValidMtu(IZ)Z
    .registers 6
    .param p0, "mtu"    # I
    .param p1, "ipv6"    # Z

    .line 279
    const/4 v0, 0x1

    const/16 v1, 0x2710

    const/4 v2, 0x0

    if-eqz p1, :cond_f

    .line 280
    const/16 v3, 0x500

    if-lt p0, v3, :cond_d

    if-gt p0, v1, :cond_d

    goto :goto_e

    :cond_d
    move v0, v2

    :goto_e
    return v0

    .line 282
    :cond_f
    const/16 v3, 0x44

    if-lt p0, v3, :cond_16

    if-gt p0, v1, :cond_16

    goto :goto_17

    :cond_16
    move v0, v2

    :goto_17
    return v0
.end method
