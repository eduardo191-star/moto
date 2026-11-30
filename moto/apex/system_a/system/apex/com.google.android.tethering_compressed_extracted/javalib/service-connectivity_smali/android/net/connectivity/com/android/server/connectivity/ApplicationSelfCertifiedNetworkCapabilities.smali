.class public final Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;
.super Ljava/lang/Object;
.source "ApplicationSelfCertifiedNetworkCapabilities.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ApplicationSelfCertifiedNetworkCapabilities"


# instance fields
.field private mRequestedNetworkCapabilities:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(J)V
    .registers 3

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->mRequestedNetworkCapabilities:J

    return-void
.end method

.method private static checkedNextTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayDeque;)I
    .registers 4

    .line 160
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_f

    .line 161
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    goto :goto_48

    .line 162
    :cond_f
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_48

    .line 163
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_30

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 164
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_48

    .line 166
    :cond_30
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/InvalidTagException;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unbalanced tag: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/InvalidTagException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 169
    :cond_48
    :goto_48
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p0

    return p0
.end method

.method public static createFromXml(Lorg/xmlpull/v1/XmlPullParser;)Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;
    .registers 4

    .line 82
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->parseXml(Lorg/xmlpull/v1/XmlPullParser;)J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;-><init>(J)V

    return-object v0
.end method

.method private hasPrioritizeBandwidth()Z
    .registers 5

    .line 220
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->mRequestedNetworkCapabilities:J

    const-wide v2, 0x800000000L

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private hasPrioritizeLatency()Z
    .registers 5

    .line 212
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->mRequestedNetworkCapabilities:J

    const-wide v2, 0x400000000L

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private hasPrioritizeUnifiedCommunications()Z
    .registers 5

    .line 228
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->mRequestedNetworkCapabilities:J

    const-wide v2, 0x4000000000L

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static parseDeclarationTag(Lorg/xmlpull/v1/XmlPullParser;)I
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    .line 131
    :goto_3
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v3

    if-ge v2, v3, :cond_28

    .line 132
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 133
    const-string v4, "name"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    .line 134
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    .line 136
    :cond_1a
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->TAG:Ljava/lang/String;

    const-string v5, "Unknown attribute name: "

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_28
    const/4 p0, -0x1

    if-eqz v0, :cond_6e

    .line 140
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_76

    :goto_35
    move v1, p0

    goto :goto_56

    :sswitch_37
    const-string v1, "NET_CAPABILITY_PRIORITIZE_BANDWIDTH"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    goto :goto_35

    :cond_40
    const/4 v1, 0x2

    goto :goto_56

    :sswitch_42
    const-string v1, "NET_CAPABILITY_PRIORITIZE_LATENCY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4b

    goto :goto_35

    :cond_4b
    const/4 v1, 0x1

    goto :goto_56

    :sswitch_4d
    const-string v2, "NET_CAPABILITY_PRIORITIZE_UNIFIED_COMMUNICATIONS"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_56

    goto :goto_35

    :cond_56
    :goto_56
    packed-switch v1, :pswitch_data_84

    .line 148
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->TAG:Ljava/lang/String;

    const-string v2, "Unknown capability declaration name: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_75

    :pswitch_65
    const/16 p0, 0x23

    return p0

    :pswitch_68
    const/16 p0, 0x22

    return p0

    :pswitch_6b
    const/16 p0, 0x26

    return p0

    .line 151
    :cond_6e
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->TAG:Ljava/lang/String;

    const-string v1, "uses-network-capability name must be specified"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_75
    return p0

    :sswitch_data_76
    .sparse-switch
        -0x3ceb8f9b -> :sswitch_4d
        0x52f43a3 -> :sswitch_42
        0x6d279e16 -> :sswitch_37
    .end sparse-switch

    :pswitch_data_84
    .packed-switch 0x0
        :pswitch_6b
        :pswitch_68
        :pswitch_65
    .end packed-switch
.end method

.method private static parseXml(Lorg/xmlpull/v1/XmlPullParser;)J
    .registers 8

    .line 88
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 90
    :goto_5
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->checkedNextTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayDeque;)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_d

    goto :goto_5

    .line 95
    :cond_d
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "network-capabilities-declaration"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 99
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->checkedNextTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayDeque;)I

    .line 100
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const-wide/16 v3, 0x0

    :goto_22
    const/4 v5, 0x1

    if-eq v1, v5, :cond_6d

    if-eq v1, v2, :cond_28

    goto :goto_68

    .line 106
    :cond_28
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v6, "uses-network-capability"

    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 107
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v1

    if-ne v1, v5, :cond_45

    .line 108
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->parseDeclarationTag(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v1

    if-ltz v1, :cond_68

    const-wide/16 v5, 0x1

    shl-long/2addr v5, v1

    or-long/2addr v3, v5

    goto :goto_68

    .line 113
    :cond_45
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unknown tag: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ,tags stack size: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 113
    invoke-static {v1, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :cond_68
    :goto_68
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->checkedNextTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayDeque;)I

    move-result v1

    goto :goto_22

    .line 123
    :cond_6d
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_74

    return-wide v3

    .line 124
    :cond_74
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/InvalidTagException;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unbalanced tag: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/InvalidTagException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 96
    :cond_8e
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/InvalidTagException;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid tag: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/InvalidTagException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public enforceSelfCertifiedNetworkCapabilitiesDeclared(Landroid/net/NetworkCapabilities;)V
    .registers 3

    const/16 v0, 0x23

    .line 184
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 186
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->hasPrioritizeBandwidth()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_15

    .line 187
    :cond_f
    const-string p0, "Missing NET_CAPABILITY_PRIORITIZE_BANDWIDTH declaration"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_15
    :goto_15
    const/16 v0, 0x22

    .line 191
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 193
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->hasPrioritizeLatency()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_2a

    .line 194
    :cond_24
    const-string p0, "Missing NET_CAPABILITY_PRIORITIZE_LATENCY declaration"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_2a
    :goto_2a
    const/16 v0, 0x26

    .line 198
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 200
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/ApplicationSelfCertifiedNetworkCapabilities;->hasPrioritizeUnifiedCommunications()Z

    move-result p0

    if-eqz p0, :cond_39

    goto :goto_3e

    .line 201
    :cond_39
    const-string p0, "Missing NET_CAPABILITY_PRIORITIZE_UNIFIED_COMMUNICATIONS declaration"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :cond_3e
    :goto_3e
    return-void
.end method
