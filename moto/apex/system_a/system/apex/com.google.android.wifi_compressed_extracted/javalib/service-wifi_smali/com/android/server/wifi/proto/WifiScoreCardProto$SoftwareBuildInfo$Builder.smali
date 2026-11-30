.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 9449
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setOsBuildVersion(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;
    .registers 3

    .line 9501
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 9502
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->-$$Nest$msetOsBuildVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;Ljava/lang/String;)V

    return-object p0
.end method

.method public setWifiDriverVersion(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;
    .registers 3

    .line 9634
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 9635
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->-$$Nest$msetWifiDriverVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;Ljava/lang/String;)V

    return-object p0
.end method

.method public setWifiFirmwareVersion(Ljava/lang/String;)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;
    .registers 3

    .line 9715
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 9716
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->-$$Nest$msetWifiFirmwareVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;Ljava/lang/String;)V

    return-object p0
.end method

.method public setWifiStackVersion(J)Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo$Builder;
    .registers 4

    .line 9568
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 9569
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;

    invoke-static {v0, p1, p2}, Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;->-$$Nest$msetWifiStackVersion(Lcom/android/server/wifi/proto/WifiScoreCardProto$SoftwareBuildInfo;J)V

    return-object p0
.end method
