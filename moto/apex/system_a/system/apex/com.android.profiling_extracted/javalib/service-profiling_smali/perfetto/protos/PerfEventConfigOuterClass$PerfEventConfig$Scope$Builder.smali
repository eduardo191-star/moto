.class public final Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "PerfEventConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 2423
    invoke-static {}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addTargetCmdline(Ljava/lang/String;)Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope$Builder;
    .registers 3

    .line 2727
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2728
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;

    invoke-static {v0, p1}, Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;->-$$Nest$maddTargetCmdline(Lperfetto/protos/PerfEventConfigOuterClass$PerfEventConfig$Scope;Ljava/lang/String;)V

    return-object p0
.end method
