.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 7462
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel$Builder;
    .registers 3

    .line 7510
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 7511
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;->-$$Nest$maddLevel(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAllLevel;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;)V

    return-object p0
.end method
