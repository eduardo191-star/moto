.class public final Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "TraceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 2487
    invoke-static {}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setConfig(Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource$Builder;
    .registers 3

    .line 2527
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2528
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;

    invoke-static {v0, p1}, Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;->-$$Nest$msetConfig(Lperfetto/protos/TraceConfigOuterClass$TraceConfig$DataSource;Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig;)V

    return-object p0
.end method
