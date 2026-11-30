.class public Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;
.super Lcom/android/sdksandbox/protobuf/AbstractParser;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "DefaultInstanceBasedParser"
.end annotation


# instance fields
.field private final defaultInstance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 1593
    invoke-direct {p0}, Lcom/android/sdksandbox/protobuf/AbstractParser;-><init>()V

    .line 1594
    iput-object p1, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    return-void
.end method


# virtual methods
.method public parsePartialFrom([BIILcom/android/sdksandbox/protobuf/ExtensionRegistryLite;)Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
    .registers 5

    .line 1607
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    # invokes: Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->parsePartialFrom(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;[BIILcom/android/sdksandbox/protobuf/ExtensionRegistryLite;)Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;->access$200(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;[BIILcom/android/sdksandbox/protobuf/ExtensionRegistryLite;)Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic parsePartialFrom([BIILcom/android/sdksandbox/protobuf/ExtensionRegistryLite;)Lcom/android/sdksandbox/protobuf/MessageLite;
    .registers 5

    .line 1588
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->parsePartialFrom([BIILcom/android/sdksandbox/protobuf/ExtensionRegistryLite;)Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method
