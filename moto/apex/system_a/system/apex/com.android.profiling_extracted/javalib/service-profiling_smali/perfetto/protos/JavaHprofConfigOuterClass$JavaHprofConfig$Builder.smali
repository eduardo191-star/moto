.class public final Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "JavaHprofConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1924
    invoke-static {}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addProcessCmdline(Ljava/lang/String;)Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;
    .registers 3

    .line 2110
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2111
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-static {v0, p1}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->-$$Nest$maddProcessCmdline(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;Ljava/lang/String;)V

    return-object p0
.end method

.method public setDumpSmaps(Z)Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig$Builder;
    .registers 3

    .line 2651
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2652
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;

    invoke-static {v0, p1}, Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;->-$$Nest$msetDumpSmaps(Lperfetto/protos/JavaHprofConfigOuterClass$JavaHprofConfig;Z)V

    return-object p0
.end method
