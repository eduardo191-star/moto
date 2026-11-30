.class public final Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "NetworkDescription.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/NetworkDescription;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 459
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/NetworkDescription-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setCapabilities(J)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    .registers 4

    .line 727
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 728
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {v0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->-$$Nest$msetCapabilities(Landroid/net/connectivity/com/android/metrics/NetworkDescription;J)V

    return-object p0
.end method

.method public setEnterpriseId(I)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    .registers 3

    .line 784
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 785
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->-$$Nest$msetEnterpriseId(Landroid/net/connectivity/com/android/metrics/NetworkDescription;I)V

    return-object p0
.end method

.method public setMeteredState(Landroid/net/connectivity/android/stats/connectivity/MeteredState;)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    .registers 3

    .line 557
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 558
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->-$$Nest$msetMeteredState(Landroid/net/connectivity/com/android/metrics/NetworkDescription;Landroid/net/connectivity/android/stats/connectivity/MeteredState;)V

    return-object p0
.end method

.method public setScorePolicies(J)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    .registers 4

    .line 667
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 668
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {v0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->-$$Nest$msetScorePolicies(Landroid/net/connectivity/com/android/metrics/NetworkDescription;J)V

    return-object p0
.end method

.method public setTransportTypes(I)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    .registers 3

    .line 503
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 504
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->-$$Nest$msetTransportTypes(Landroid/net/connectivity/com/android/metrics/NetworkDescription;I)V

    return-object p0
.end method

.method public setValidatedState(Landroid/net/connectivity/android/stats/connectivity/ValidatedState;)Landroid/net/connectivity/com/android/metrics/NetworkDescription$Builder;
    .registers 3

    .line 609
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 610
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/NetworkDescription;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/NetworkDescription;->-$$Nest$msetValidatedState(Landroid/net/connectivity/com/android/metrics/NetworkDescription;Landroid/net/connectivity/android/stats/connectivity/ValidatedState;)V

    return-object p0
.end method
