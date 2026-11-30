.class Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;
.super Ljava/lang/Object;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "EthernetConfigParser"
.end annotation


# instance fields
.field final mCaps:Landroid/net/NetworkCapabilities;

.field final mIface:Ljava/lang/String;

.field final mIpConfig:Landroid/net/IpConfiguration;


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .registers 6

    .line 1035
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1036
    const-string v0, "EthernetConfigParser requires non-null config"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1037
    const-string v0, ";"

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 1038
    aget-object v0, p1, v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->mIface:Ljava/lang/String;

    .line 1040
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1c

    aget-object v0, p1, v2

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    :goto_1d
    invoke-static {v0, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->parseCapabilities(Ljava/lang/String;Z)Landroid/net/NetworkCapabilities;

    move-result-object p2

    .line 1041
    array-length v0, p1

    const/4 v2, 0x3

    if-le v0, v2, :cond_28

    aget-object v0, p1, v2

    goto :goto_29

    :cond_28
    move-object v0, v1

    :goto_29
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->parseTransportType(Ljava/lang/String;)I

    move-result v0

    .line 1042
    invoke-virtual {p2, v0}, Landroid/net/NetworkCapabilities;->addTransportType(I)Landroid/net/NetworkCapabilities;

    .line 1043
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->mCaps:Landroid/net/NetworkCapabilities;

    .line 1045
    array-length p2, p1

    const/4 v0, 0x2

    if-le p2, v0, :cond_38

    aget-object v1, p1, v0

    :cond_38
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->parseStaticIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$EthernetConfigParser;->mIpConfig:Landroid/net/IpConfiguration;

    return-void
.end method

.method private static parseCapabilities(Ljava/lang/String;Z)Landroid/net/NetworkCapabilities;
    .registers 9

    .line 922
    invoke-static {}, Landroid/net/NetworkCapabilities$Builder;->withoutDefaultCapabilities()Landroid/net/NetworkCapabilities$Builder;

    move-result-object v0

    const v1, 0x186a0

    .line 923
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkUpstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    .line 924
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->setLinkDownstreamBandwidthKbps(I)Landroid/net/NetworkCapabilities$Builder;

    const/16 v1, 0x12

    .line 927
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    const/16 v1, 0x14

    .line 928
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    const/16 v1, 0x15

    .line 929
    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    if-nez p0, :cond_23

    .line 932
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0

    :cond_23
    if-eqz p1, :cond_3e

    .line 935
    const-string p1, "*"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 940
    new-instance p0, Landroid/net/NetworkCapabilities$Builder;

    sget-object p1, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->DEFAULT_CAPABILITIES:Landroid/net/NetworkCapabilities;

    invoke-direct {p0, p1}, Landroid/net/NetworkCapabilities$Builder;-><init>(Landroid/net/NetworkCapabilities;)V

    const/4 p1, 0x3

    .line 941
    invoke-virtual {p0, p1}, Landroid/net/NetworkCapabilities$Builder;->removeTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p0

    .line 942
    invoke-virtual {p0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0

    .line 945
    :cond_3e
    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v1, 0x0

    :goto_46
    if-ge v1, p1, :cond_76

    aget-object v2, p0, v1

    .line 946
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_51

    goto :goto_73

    .line 951
    :cond_51
    :try_start_51
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;
    :try_end_5c
    .catch Ljava/lang/NumberFormatException; {:try_start_51 .. :try_end_5c} :catch_5d

    goto :goto_73

    :catch_5d
    move-exception v3

    .line 953
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to parse capability: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_73
    add-int/lit8 v1, v1, 0x1

    goto :goto_46

    .line 957
    :cond_76
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private static parseStaticIpConfiguration(Ljava/lang/String;)Landroid/net/IpConfiguration;
    .registers 14

    .line 990
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 992
    :cond_8
    new-instance v0, Landroid/net/StaticIpConfiguration$Builder;

    invoke-direct {v0}, Landroid/net/StaticIpConfiguration$Builder;-><init>()V

    .line 995
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_1a
    if-ge v5, v3, :cond_b3

    aget-object v6, v2, v5

    .line 996
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_26

    goto/16 :goto_a9

    .line 998
    :cond_26
    const-string v7, "="

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 999
    array-length v8, v7

    const/4 v9, 0x2

    const-string v10, " in "

    if-ne v8, v9, :cond_ad

    .line 1004
    aget-object v6, v7, v4

    const/4 v8, 0x1

    .line 1005
    aget-object v7, v7, v8

    .line 1006
    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v11

    const/4 v12, -0x1

    sparse-switch v11, :sswitch_data_c6

    :goto_42
    move v9, v12

    goto :goto_6d

    :sswitch_44
    const-string v8, "domains"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4d

    goto :goto_42

    :cond_4d
    const/4 v9, 0x3

    goto :goto_6d

    :sswitch_4f
    const-string v8, "dns"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6d

    goto :goto_42

    :sswitch_58
    const-string v9, "ip"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_61

    goto :goto_42

    :cond_61
    move v9, v8

    goto :goto_6d

    :sswitch_63
    const-string v8, "gateway"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6c

    goto :goto_42

    :cond_6c
    move v9, v4

    :cond_6d
    :goto_6d
    packed-switch v9, :pswitch_data_d8

    .line 1025
    const-string v0, "Unexpected key: "

    invoke-static {v0, v6, v10, p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    .line 1011
    :pswitch_76
    invoke-virtual {v0, v7}, Landroid/net/StaticIpConfiguration$Builder;->setDomains(Ljava/lang/String;)Landroid/net/StaticIpConfiguration$Builder;

    goto :goto_a9

    .line 1017
    :pswitch_7a
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1018
    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    move v9, v4

    :goto_87
    if-ge v9, v8, :cond_95

    aget-object v10, v7, v9

    .line 1019
    invoke-static {v10}, Ljava/net/InetAddress;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_87

    .line 1021
    :cond_95
    invoke-virtual {v0, v6}, Landroid/net/StaticIpConfiguration$Builder;->setDnsServers(Ljava/lang/Iterable;)Landroid/net/StaticIpConfiguration$Builder;

    goto :goto_a9

    .line 1008
    :pswitch_99
    new-instance v6, Landroid/net/LinkAddress;

    invoke-direct {v6, v7}, Landroid/net/LinkAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Landroid/net/StaticIpConfiguration$Builder;->setIpAddress(Landroid/net/LinkAddress;)Landroid/net/StaticIpConfiguration$Builder;

    goto :goto_a9

    .line 1014
    :pswitch_a2
    invoke-static {v7}, Ljava/net/InetAddress;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/net/StaticIpConfiguration$Builder;->setGateway(Ljava/net/InetAddress;)Landroid/net/StaticIpConfiguration$Builder;

    :goto_a9
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1a

    .line 1000
    :cond_ad
    const-string v0, "Unexpected token: "

    invoke-static {v0, v6, v10, p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    .line 1030
    :cond_b3
    new-instance p0, Landroid/net/IpConfiguration$Builder;

    invoke-direct {p0}, Landroid/net/IpConfiguration$Builder;-><init>()V

    .line 1031
    invoke-virtual {v0}, Landroid/net/StaticIpConfiguration$Builder;->build()Landroid/net/StaticIpConfiguration;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/IpConfiguration$Builder;->setStaticIpConfiguration(Landroid/net/StaticIpConfiguration;)Landroid/net/IpConfiguration$Builder;

    move-result-object p0

    .line 1032
    invoke-virtual {p0}, Landroid/net/IpConfiguration$Builder;->build()Landroid/net/IpConfiguration;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_c6
    .sparse-switch
        -0xb45b9bc -> :sswitch_63
        0xd27 -> :sswitch_58
        0x18529 -> :sswitch_4f
        0x6d86c42f -> :sswitch_44
    .end sparse-switch

    :pswitch_data_d8
    .packed-switch 0x0
        :pswitch_a2
        :pswitch_99
        :pswitch_7a
        :pswitch_76
    .end packed-switch
.end method

.method private static parseTransportType(Ljava/lang/String;)I
    .registers 5

    .line 961
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_8

    return v1

    .line 967
    :cond_8
    :try_start_8
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_10
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_10} :catch_3c

    .line 973
    invoke-static {p0}, Landroid/net/NetworkCapabilities;->isValidTransport(I)Z

    move-result v0

    if-nez v0, :cond_17

    return v1

    :cond_17
    const/4 v0, 0x4

    if-eq p0, v0, :cond_21

    const/4 v0, 0x5

    if-eq p0, v0, :cond_21

    const/4 v0, 0x6

    if-eq p0, v0, :cond_21

    return p0

    .line 981
    :cond_21
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported transport type \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :catch_3c
    move-exception p0

    .line 969
    invoke-static {}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Failed to parse transport type"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method
