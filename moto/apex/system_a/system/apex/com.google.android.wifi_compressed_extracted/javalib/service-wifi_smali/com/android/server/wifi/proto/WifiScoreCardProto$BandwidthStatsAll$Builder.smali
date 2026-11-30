.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 6505
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setStats2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;
    .registers 3

    .line 6539
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 6540
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->-$$Nest$msetStats2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V

    return-object p0
.end method

.method public setStatsAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll$Builder;
    .registers 3

    .line 6610
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 6611
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;->-$$Nest$msetStatsAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;)V

    return-object p0
.end method
