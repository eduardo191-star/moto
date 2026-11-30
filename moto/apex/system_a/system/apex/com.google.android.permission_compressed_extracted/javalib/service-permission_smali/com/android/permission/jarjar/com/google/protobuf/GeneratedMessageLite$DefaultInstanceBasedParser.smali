.class public Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;
.super Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "DefaultInstanceBasedParser"
.end annotation


# instance fields
.field private final defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;


# direct methods
.method public constructor <init>(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 1571
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/AbstractParser;-><init>()V

    .line 1572
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    return-void
.end method


# virtual methods
.method public parsePartialFrom([BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
    .registers 5

    .line 1585
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    # invokes: Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->parsePartialFrom(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;[BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->access$300(Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;[BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic parsePartialFrom([BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;
    .registers 5

    .line 1566
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->parsePartialFrom([BIILcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite;)Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method
