.class public final Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "ProcessStatsConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 967
    invoke-static {}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setScanAllProcessesOnStart(Z)Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig$Builder;
    .registers 3

    .line 1072
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1073
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;

    invoke-static {v0, p1}, Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;->-$$Nest$msetScanAllProcessesOnStart(Lperfetto/protos/ProcessStatsConfigOuterClass$ProcessStatsConfig;Z)V

    return-object p0
.end method
