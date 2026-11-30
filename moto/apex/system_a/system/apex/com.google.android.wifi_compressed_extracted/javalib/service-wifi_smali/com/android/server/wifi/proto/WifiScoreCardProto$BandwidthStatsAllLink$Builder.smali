.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 7010
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setRx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;
    .registers 3

    .line 7115
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 7116
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->-$$Nest$msetRx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V

    return-object p0
.end method

.method public setTx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink$Builder;
    .registers 3

    .line 7044
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 7045
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;->-$$Nest$msetTx(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLink;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;)V

    return-object p0
.end method
