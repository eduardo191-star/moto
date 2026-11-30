.class public final Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "FtraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 4931
    invoke-static {}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addAtraceApps(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
    .registers 3

    .line 5247
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5248
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->-$$Nest$maddAtraceApps(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public addAtraceCategories(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
    .registers 3

    .line 5143
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5144
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->-$$Nest$maddAtraceCategories(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public addFtraceEvents(Ljava/lang/String;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
    .registers 3

    .line 5015
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5016
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->-$$Nest$maddFtraceEvents(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setCompactSched(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
    .registers 3

    .line 5497
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5498
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->-$$Nest$msetCompactSched(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$CompactSchedConfig;)V

    return-object p0
.end method

.method public setDisableGenericEvents(Z)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
    .registers 3

    .line 5905
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5906
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->-$$Nest$msetDisableGenericEvents(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Z)V

    return-object p0
.end method

.method public setThrottleRssStat(Z)Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig$Builder;
    .registers 3

    .line 5824
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5825
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;

    invoke-static {v0, p1}, Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;->-$$Nest$msetThrottleRssStat(Lperfetto/protos/FtraceConfigOuterClass$FtraceConfig;Z)V

    return-object p0
.end method
