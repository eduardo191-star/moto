.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 10480
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addAllFrequencies(Ljava/lang/Iterable;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
    .registers 3

    .line 10828
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 10829
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->-$$Nest$maddAllFrequencies(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Ljava/lang/Iterable;)V

    return-object p0
.end method

.method public setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
    .registers 3

    .line 10876
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 10877
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->-$$Nest$msetBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V

    return-object p0
.end method

.method public setId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
    .registers 3

    .line 10518
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 10519
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->-$$Nest$msetId(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;I)V

    return-object p0
.end method

.method public setRecentStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
    .registers 3

    .line 10566
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 10567
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->-$$Nest$msetRecentStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V

    return-object p0
.end method

.method public setStatsCurrBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
    .registers 3

    .line 10637
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 10638
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->-$$Nest$msetStatsCurrBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V

    return-object p0
.end method

.method public setStatsPrevBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats$Builder;
    .registers 3

    .line 10708
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 10709
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;->-$$Nest$msetStatsPrevBuild(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;)V

    return-object p0
.end method
