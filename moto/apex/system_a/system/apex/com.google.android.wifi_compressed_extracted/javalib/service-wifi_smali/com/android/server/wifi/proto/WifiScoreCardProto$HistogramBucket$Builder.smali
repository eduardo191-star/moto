.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 6030
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setLow(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;
    .registers 4

    .line 6074
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 6075
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->-$$Nest$msetLow(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;J)V

    return-object p0
.end method

.method public setNumber(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket$Builder;
    .registers 4

    .line 6128
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 6129
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;->-$$Nest$msetNumber(Lcom/android/server/wifi/proto/WifiScoreCardProto$HistogramBucket;J)V

    return-object p0
.end method
