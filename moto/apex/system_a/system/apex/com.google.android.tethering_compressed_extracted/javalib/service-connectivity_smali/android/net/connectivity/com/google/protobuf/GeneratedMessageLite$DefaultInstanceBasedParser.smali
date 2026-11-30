.class public Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;
.super Landroid/net/connectivity/com/google/protobuf/AbstractParser;
.source "GeneratedMessageLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "DefaultInstanceBasedParser"
.end annotation


# instance fields
.field private final defaultInstance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V
    .registers 2

    .line 1571
    invoke-direct {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractParser;-><init>()V

    .line 1572
    iput-object p1, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;->defaultInstance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    return-void
.end method
