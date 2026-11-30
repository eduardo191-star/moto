.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 7889
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCount(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;
    .registers 3

    .line 7979
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 7980
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->-$$Nest$msetCount(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;I)V

    return-object p0
.end method

.method public setValue(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats$Builder;
    .registers 4

    .line 7927
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 7928
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;->-$$Nest$msetValue(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStats;J)V

    return-object p0
.end method
