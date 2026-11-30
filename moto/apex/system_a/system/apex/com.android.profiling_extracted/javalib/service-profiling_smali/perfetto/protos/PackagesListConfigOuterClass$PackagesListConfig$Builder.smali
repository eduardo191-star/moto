.class public final Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;
.super Lcom/google/protobuf/GeneratedMessageLite$Builder;
.source "PackagesListConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/MessageLiteOrBuilder;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 309
    invoke-static {}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addPackageNameFilter(Ljava/lang/String;)Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig$Builder;
    .registers 3

    .line 399
    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 400
    iget-object v0, p0, Lcom/google/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;

    invoke-static {v0, p1}, Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;->-$$Nest$maddPackageNameFilter(Lperfetto/protos/PackagesListConfigOuterClass$PackagesListConfig;Ljava/lang/String;)V

    return-object p0
.end method
