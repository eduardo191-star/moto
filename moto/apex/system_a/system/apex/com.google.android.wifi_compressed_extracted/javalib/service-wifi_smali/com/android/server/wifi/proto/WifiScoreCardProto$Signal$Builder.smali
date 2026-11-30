.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 3980
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setElapsedMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;
    .registers 3

    .line 4260
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4261
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->-$$Nest$msetElapsedMs(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    return-object p0
.end method

.method public setEvent(Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;
    .registers 3

    .line 4018
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4019
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->-$$Nest$msetEvent(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$Event;)V

    return-object p0
.end method

.method public setFrequency(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;
    .registers 3

    .line 4070
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4071
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->-$$Nest$msetFrequency(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;I)V

    return-object p0
.end method

.method public setLinkspeed(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;
    .registers 3

    .line 4189
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4190
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->-$$Nest$msetLinkspeed(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    return-object p0
.end method

.method public setRssi(Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal$Builder;
    .registers 3

    .line 4118
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 4119
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;->-$$Nest$msetRssi(Lcom/android/server/wifi/proto/WifiScoreCardProto$Signal;Lcom/android/server/wifi/proto/WifiScoreCardProto$UnivariateStatistic;)V

    return-object p0
.end method
