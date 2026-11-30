.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;
.super Ljava/lang/Object;
.source "MdnsProber.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketRepeater$Request;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProbingInfo"
.end annotation


# instance fields
.field private final mPacket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

.field private final mServiceId:I


# direct methods
.method public static synthetic $r8$lambda$rxZJZhmGrXNpryXBNV9fT-3S7_A([Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;)Z
    .registers 2

    .line 117
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsDnsLabelIgnoreDnsCase([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(ILjava/util/List;)V
    .registers 3

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->mServiceId:I

    .line 61
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->makePacket(Ljava/util/List;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->mPacket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    return-void
.end method

.method private static containsName(Ljava/util/List;[Ljava/lang/String;)Z
    .registers 3

    .line 116
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo$$ExternalSyntheticLambda0;-><init>([Ljava/lang/String;)V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method private static makePacket(Ljava/util/List;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
    .registers 7

    .line 87
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 88
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 89
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->containsName(Ljava/util/List;[Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_24

    goto :goto_d

    .line 100
    :cond_24
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnyRecord;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getName()[Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnyRecord;-><init>([Ljava/lang/String;Z)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 103
    :cond_32
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    const/4 v1, 0x0

    .line 106
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move-object v5, v3

    move-object v4, p0

    .line 108
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;-><init>(ILjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public getDelayMs(I)J
    .registers 2

    .line 0
    const-wide/16 p0, 0xfa

    return-wide p0
.end method

.method public getNumSends()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public getPacket(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
    .registers 2

    .line 71
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->mPacket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;

    return-object p0
.end method

.method public getServiceId()I
    .registers 1

    .line 65
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;->mServiceId:I

    return p0
.end method
