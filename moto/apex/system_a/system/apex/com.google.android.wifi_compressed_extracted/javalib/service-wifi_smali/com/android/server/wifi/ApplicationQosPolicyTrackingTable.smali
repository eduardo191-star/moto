.class public Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;
.super Ljava/lang/Object;
.source "ApplicationQosPolicyTrackingTable.java"


# instance fields
.field private mAvailableVirtualPolicyIds:Ljava/util/Queue;

.field private mPolicyHashToPolicyMap:Ljava/util/Map;

.field private mUidToPolicyHashesMap:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$MxM8NSzN2kh4SBBK7jDkYILf3Mc(ZLandroid/net/wifi/QosPolicyParams;)Z
    .registers 4

    .line 232
    invoke-virtual {p1}, Landroid/net/wifi/QosPolicyParams;->getQosCharacteristics()Landroid/net/wifi/QosCharacteristics;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_a

    move p1, v1

    goto :goto_b

    :cond_a
    move p1, v0

    :goto_b
    if-ne p0, p1, :cond_e

    return v1

    :cond_e
    return v0
.end method

.method public constructor <init>(II)V
    .registers 5

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mAvailableVirtualPolicyIds:Ljava/util/Queue;

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    :goto_18
    if-gt p1, p2, :cond_26

    .line 47
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mAvailableVirtualPolicyIds:Ljava/util/Queue;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_18

    :cond_26
    return-void
.end method

.method private static combinePolicyIdAndUid(II)J
    .registers 4

    .line 70
    invoke-static {p0}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v0

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    .line 71
    invoke-static {p1}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private generateStatusList(II)Ljava/util/List;
    .registers 5

    .line 53
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_6
    if-ge v0, p1, :cond_12

    .line 55
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_12
    return-object p0
.end method

.method private static getPolicyIdFromCombinedLong(J)I
    .registers 3

    .line 0
    const/16 v0, 0x20

    shr-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method


# virtual methods
.method public addPolicies(Ljava/util/List;I)Ljava/util/List;
    .registers 10

    .line 95
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mAvailableVirtualPolicyIds:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_16

    .line 98
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x2

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->generateStatusList(II)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 101
    :cond_16
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    .line 100
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->generateStatusList(II)Ljava/util/List;

    move-result-object v0

    .line 103
    :goto_1f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_90

    .line 104
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/QosPolicyParams;

    .line 105
    invoke-virtual {v2}, Landroid/net/wifi/QosPolicyParams;->getPolicyId()I

    move-result v3

    invoke-static {v3, p2}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->combinePolicyIdAndUid(II)J

    move-result-wide v3

    .line 106
    iget-object v5, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_48

    const/4 v2, 0x1

    .line 108
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_8d

    .line 112
    :cond_48
    iget-object v5, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mAvailableVirtualPolicyIds:Ljava/util/Queue;

    invoke-interface {v5}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 113
    invoke-virtual {v2, v5}, Landroid/net/wifi/QosPolicyParams;->setTranslatedPolicyId(I)V

    .line 114
    iget-object v5, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7a

    .line 116
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    :cond_7a
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_8d
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_90
    return-object v0
.end method

.method public filterUntrackedPolicies(Ljava/util/List;I)Ljava/util/List;
    .registers 8

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 159
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/QosPolicyParams;

    .line 160
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getPolicyId()I

    move-result v2

    invoke-static {v2, p2}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->combinePolicyIdAndUid(II)J

    move-result-wide v2

    .line 161
    iget-object v4, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 162
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_2d
    return-object v0
.end method

.method public getAllPolicies(Z)Ljava/util/List;
    .registers 3

    .line 226
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 227
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 229
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    .line 230
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 231
    new-instance v0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable$$ExternalSyntheticLambda0;-><init>(Z)V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 234
    :cond_27
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getAllPolicyIdsOwnedByUid(I)Ljava/util/List;
    .registers 5

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 199
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez p0, :cond_14

    goto :goto_34

    .line 201
    :cond_14
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 202
    invoke-static {v1, v2}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->getPolicyIdFromCombinedLong(J)I

    move-result p1

    .line 203
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_34
    :goto_34
    return-object v0
.end method

.method public removePolicies(Ljava/util/List;I)V
    .registers 7

    .line 133
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 134
    invoke-static {v0, p2}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->combinePolicyIdAndUid(II)J

    move-result-wide v0

    .line 135
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/QosPolicyParams;

    if-nez v2, :cond_27

    goto :goto_4

    .line 139
    :cond_27
    invoke-virtual {v2}, Landroid/net/wifi/QosPolicyParams;->getTranslatedPolicyId()I

    move-result v2

    .line 140
    iget-object v3, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mAvailableVirtualPolicyIds:Ljava/util/Queue;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 141
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    iget-object v2, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 143
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 144
    iget-object v0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_6c
    return-void
.end method

.method public tableContainsUid(I)Z
    .registers 2

    .line 215
    iget-object p0, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mUidToPolicyHashesMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public translatePolicyIds(Ljava/util/List;I)Ljava/util/List;
    .registers 7

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 181
    invoke-static {v1, p2}, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->combinePolicyIdAndUid(II)J

    move-result-wide v1

    .line 182
    iget-object v3, p0, Lcom/android/server/wifi/ApplicationQosPolicyTrackingTable;->mPolicyHashToPolicyMap:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/QosPolicyParams;

    if-nez v1, :cond_2c

    goto :goto_9

    .line 186
    :cond_2c
    invoke-virtual {v1}, Landroid/net/wifi/QosPolicyParams;->getTranslatedPolicyId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_38
    return-object v0
.end method
