.class public final Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "DailykeepaliveInfoReported.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 519
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addAllUid(Ljava/lang/Iterable;)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    .registers 3

    .line 906
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 907
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->-$$Nest$maddAllUid(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;Ljava/lang/Iterable;)V

    return-object p0
.end method

.method public setAutomaticKeepaliveRequests(I)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    .registers 3

    .line 757
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 758
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->-$$Nest$msetAutomaticKeepaliveRequests(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;I)V

    return-object p0
.end method

.method public setDistinctUserCount(I)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    .registers 3

    .line 809
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 810
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->-$$Nest$msetDistinctUserCount(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;I)V

    return-object p0
.end method

.method public setDurationPerNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive$Builder;)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    .registers 3

    .line 566
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 567
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->-$$Nest$msetDurationPerNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;Landroid/net/connectivity/com/android/metrics/DurationPerNumOfKeepalive;)V

    return-object p0
.end method

.method public setKeepaliveLifetimePerCarrier(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier$Builder;)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    .registers 3

    .line 641
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 642
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-virtual {p1}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->build()Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->-$$Nest$msetKeepaliveLifetimePerCarrier(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimePerCarrier;)V

    return-object p0
.end method

.method public setKeepaliveRequests(I)Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported$Builder;
    .registers 3

    .line 705
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 706
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;->-$$Nest$msetKeepaliveRequests(Landroid/net/connectivity/com/android/metrics/DailykeepaliveInfoReported;I)V

    return-object p0
.end method
