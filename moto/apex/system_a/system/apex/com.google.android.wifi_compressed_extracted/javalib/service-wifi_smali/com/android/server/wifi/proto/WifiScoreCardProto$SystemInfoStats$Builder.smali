.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 8563
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCurrSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;
    .registers 3

    .line 8597
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8598
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->-$$Nest$msetCurrSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V

    return-object p0
.end method

.method public setLastScanTimeMs(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;
    .registers 4

    .line 8743
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8744
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->-$$Nest$msetLastScanTimeMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;J)V

    return-object p0
.end method

.method public setNumBssidLastScan2G(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;
    .registers 3

    .line 8795
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8796
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->-$$Nest$msetNumBssidLastScan2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;I)V

    return-object p0
.end method

.method public setNumBssidLastScanAbove2G(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;
    .registers 3

    .line 8847
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8848
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->-$$Nest$msetNumBssidLastScanAbove2G(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;I)V

    return-object p0
.end method

.method public setPrevSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats$Builder;
    .registers 3

    .line 8668
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 8669
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;->-$$Nest$msetPrevSoftwareBuildInfo(Lcom/android/server/wifi/proto/WifiScoreCardProto$SystemInfoStats;Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;)V

    return-object p0
.end method
