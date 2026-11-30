.class public final Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "NetworkCountPerTransports.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 270
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addNetworkCountForTransports(Landroid/net/connectivity/com/android/metrics/NetworkCountForTransports$Builder;)Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports$Builder;
    .registers 3

    .line 368
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 369
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/NetworkCountForTransports;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;->-$$Nest$maddNetworkCountForTransports(Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;Landroid/net/connectivity/com/android/metrics/NetworkCountForTransports;)V

    return-object p0
.end method
