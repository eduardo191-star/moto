.class public final Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "DefaultNetworkRematchInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 367
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setNewNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;
    .registers 3

    .line 472
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 473
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->-$$Nest$msetNewNetwork(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V

    return-object p0
.end method

.method public setOldNetwork(Landroid/net/connectivity/com/android/metrics/NetworkDescription;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;
    .registers 3

    .line 401
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 402
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->-$$Nest$msetOldNetwork(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;Landroid/net/connectivity/com/android/metrics/NetworkDescription;)V

    return-object p0
.end method

.method public setTimeDurationOnOldNetworkSec(I)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;
    .registers 3

    .line 547
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 548
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->-$$Nest$msetTimeDurationOnOldNetworkSec(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;I)V

    return-object p0
.end method

.method public setUidRanges(Landroid/net/connectivity/com/android/metrics/UidRanges;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo$Builder;
    .registers 3

    .line 595
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 596
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;->-$$Nest$msetUidRanges(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;Landroid/net/connectivity/com/android/metrics/UidRanges;)V

    return-object p0
.end method
