.class public final Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
.super Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;
.source "WifiScoreCardProto.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 11814
    invoke-static {}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/proto/WifiScoreCardProto-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setConnectionDurationSec(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 11960
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 11961
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetConnectionDurationSec(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumAssociationRejection(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 12012
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12013
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumAssociationRejection(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumAssociationTimeout(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 12064
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12065
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumAssociationTimeout(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumAuthenticationFailure(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 12116
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12117
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumAuthenticationFailure(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumConnectionAttempt(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 11852
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 11853
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumConnectionAttempt(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumConnectionFailure(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 11907
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 11908
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumConnectionFailure(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumDisconnection(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 12280
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12281
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumDisconnection(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumDisconnectionNonlocal(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 12227
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12228
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumDisconnectionNonlocal(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumDisconnectionNonlocalConnecting(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 12332
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12333
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumDisconnectionNonlocalConnecting(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method

.method public setNumShortConnectionNonlocal(I)Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats$Builder;
    .registers 3

    .line 12171
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 12172
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/wifi/x/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;

    invoke-static {v0, p1}, Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;->-$$Nest$msetNumShortConnectionNonlocal(Lcom/android/server/wifi/proto/WifiScoreCardProto$ConnectionStats;I)V

    return-object p0
.end method
