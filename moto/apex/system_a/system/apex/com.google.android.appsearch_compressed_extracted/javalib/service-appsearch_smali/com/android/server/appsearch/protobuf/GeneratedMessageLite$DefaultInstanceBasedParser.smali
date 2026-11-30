.class public final Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Lcom/android/server/appsearch/protobuf/Parser;


# static fields
.field public static final EMPTY_REGISTRY:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;


# instance fields
.field public final defaultInstance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sput-object v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->EMPTY_REGISTRY:Lcom/android/server/appsearch/protobuf/ExtensionRegistryLite;

    .line 6
    .line 7
    return-void
.end method

.method public constructor <init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 5
    .line 6
    return-void
.end method
