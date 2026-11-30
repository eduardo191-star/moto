.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 2996
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;
    .registers 3

    .line 3224
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3225
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->-$$Nest$maddEventStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;)V

    return-object p0
.end method

.method public setBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;
    .registers 3

    .line 3336
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3337
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->-$$Nest$msetBandwidthStatsAll(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/server/wifi/proto/WifiScoreCardProto$BandwidthStatsAll;)V

    return-object p0
.end method

.method public setBssid(Lcom/android/wifi/x/com/google/protobuf/ByteString;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;
    .registers 3

    .line 3086
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3087
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->-$$Nest$msetBssid(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/wifi/x/com/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;
    .registers 3

    .line 3034
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3035
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->-$$Nest$msetId(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;I)V

    return-object p0
.end method

.method public setSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint$Builder;
    .registers 3

    .line 3138
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3139
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;->-$$Nest$msetSecurityType(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;Lcom/android/server/wifi/proto/WifiScoreCardProto$SecurityType;)V

    return-object p0
.end method
