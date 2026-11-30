.class public final Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 945
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setScope(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling$Builder;
    .registers 3

    .line 985
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 986
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;

    invoke-static {v0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;->-$$Nest$msetScope(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$CallstackSampling;Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;)V

    return-object p0
.end method
