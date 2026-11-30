.class public final Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "NetworkNsdReported.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1051
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCachedServiceExpiredCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1989
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1990
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetCachedServiceExpiredCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setClientId(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1141
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1142
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetClientId(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setConflictAfterProbingCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1821
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1822
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetConflictAfterProbingCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setConflictDuringProbingCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1769
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1770
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetConflictDuringProbingCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setEventDurationMillisec(J)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 4

    .line 1353
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1354
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetEventDurationMillisec(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;J)V

    return-object p0
.end method

.method public setFoundCallbackCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1509
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1510
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetFoundCallbackCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setFoundServiceCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1457
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1458
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetFoundServiceCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setIsKnownService(Z)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1249
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1250
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetIsKnownService(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Z)V

    return-object p0
.end method

.method public setIsLegacy(Z)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1089
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1090
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetIsLegacy(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Z)V

    return-object p0
.end method

.method public setLostCallbackCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1561
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1562
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetLostCallbackCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setQueryResult(Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1405
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1406
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetQueryResult(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Landroid/net/connectivity/android/stats/connectivity/MdnsQueryResult;)V

    return-object p0
.end method

.method public setRandomNumber(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1873
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1874
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetRandomNumber(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setRepliedRequestsCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1613
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1614
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetRepliedRequestsCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setSentPacketCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1717
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1718
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetSentPacketCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setSentQueryCount(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1665
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1666
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetSentQueryCount(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setTransactionId(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1196
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1197
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetTransactionId(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method

.method public setType(Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1301
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1302
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetType(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;Landroid/net/connectivity/android/stats/connectivity/NsdEventType;)V

    return-object p0
.end method

.method public setUid(I)Landroid/net/connectivity/com/android/metrics/NetworkNsdReported$Builder;
    .registers 3

    .line 1925
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1926
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;->-$$Nest$msetUid(Landroid/net/connectivity/com/android/metrics/NetworkNsdReported;I)V

    return-object p0
.end method
