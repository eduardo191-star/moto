.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 825
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addNetworks(Lcom/android/server/wifi/proto/WifiScoreCardProto$Network$Builder;)Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList$Builder;
    .registers 3

    .line 1027
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1028
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;->-$$Nest$maddNetworks(Lcom/android/server/wifi/proto/WifiScoreCardProto$NetworkList;Lcom/android/server/wifi/proto/WifiScoreCardProto$Network;)V

    return-object p0
.end method
