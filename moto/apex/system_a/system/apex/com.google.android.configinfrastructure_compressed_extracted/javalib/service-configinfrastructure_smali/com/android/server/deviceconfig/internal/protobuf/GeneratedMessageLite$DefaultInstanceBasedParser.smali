.class public Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;
.super Lcom/android/server/deviceconfig/internal/protobuf/AbstractParser;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "DefaultInstanceBasedParser"
.end annotation


# instance fields
.field private final defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;


# direct methods
.method public constructor <init>(Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 1593
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractParser;-><init>()V

    .line 1594
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    return-void
.end method
