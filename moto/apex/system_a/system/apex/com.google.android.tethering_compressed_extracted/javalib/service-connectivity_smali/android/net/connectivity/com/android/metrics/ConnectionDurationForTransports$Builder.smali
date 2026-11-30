.class public final Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "ConnectionDurationForTransports.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 229
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setDurationSec(I)Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;
    .registers 3

    .line 319
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 320
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->-$$Nest$msetDurationSec(Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;I)V

    return-object p0
.end method

.method public setTransportTypes(I)Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports$Builder;
    .registers 3

    .line 267
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 268
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;->-$$Nest$msetTransportTypes(Landroid/net/connectivity/com/android/metrics/ConnectionDurationForTransports;I)V

    return-object p0
.end method
