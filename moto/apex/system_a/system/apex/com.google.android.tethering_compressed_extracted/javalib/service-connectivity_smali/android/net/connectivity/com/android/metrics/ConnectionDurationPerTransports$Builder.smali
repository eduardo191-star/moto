.class public final Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "ConnectionDurationPerTransports.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 226
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addConnectionDurationForTransports(Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;)Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports$Builder;
    .registers 3

    .line 292
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 293
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;->-$$Nest$maddConnectionDurationForTransports(Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;)V

    return-object p0
.end method
