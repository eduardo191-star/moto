.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1862
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addAccessPoints(Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;
    .registers 3

    .line 2067
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2068
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->-$$Nest$maddAccessPoints(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;Lcom/android/server/wifi/proto/WifiScoreCardProto$AccessPoint;)V

    return-object p0
.end method

.method public getNetworkAgentId()I
    .registers 1

    .line 2223
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->getNetworkAgentId()I

    move-result p0

    return p0
.end method

.method public getNetworkConfigId()I
    .registers 1

    .line 2171
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-virtual {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->getNetworkConfigId()I

    move-result p0

    return p0
.end method

.method public setNetworkAgentId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;
    .registers 3

    .line 2235
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2236
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->-$$Nest$msetNetworkAgentId(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;I)V

    return-object p0
.end method

.method public setNetworkConfigId(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;
    .registers 3

    .line 2183
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2184
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->-$$Nest$msetNetworkConfigId(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;I)V

    return-object p0
.end method

.method public setNetworkStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;
    .registers 3

    .line 2283
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2284
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->-$$Nest$msetNetworkStats(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkStats;)V

    return-object p0
.end method

.method public setSsid(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;
    .registers 3

    .line 1914
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1915
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;->-$$Nest$msetSsid(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;Ljava/lang/String;)V

    return-object p0
.end method
