.class public final Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "KeepaliveLifetimeForCarrier.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 389
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public getActiveLifetimeMsec()I
    .registers 1

    .line 631
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->getActiveLifetimeMsec()I

    move-result p0

    return p0
.end method

.method public getLifetimeMsec()I
    .registers 1

    .line 579
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->getLifetimeMsec()I

    move-result p0

    return p0
.end method

.method public setActiveLifetimeMsec(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
    .registers 3

    .line 643
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 644
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->-$$Nest$msetActiveLifetimeMsec(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V

    return-object p0
.end method

.method public setCarrierId(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
    .registers 3

    .line 427
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 428
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->-$$Nest$msetCarrierId(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V

    return-object p0
.end method

.method public setIntervalsMsec(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
    .registers 3

    .line 539
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 540
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->-$$Nest$msetIntervalsMsec(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V

    return-object p0
.end method

.method public setLifetimeMsec(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
    .registers 3

    .line 591
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 592
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->-$$Nest$msetLifetimeMsec(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V

    return-object p0
.end method

.method public setTransportTypes(I)Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier$Builder;
    .registers 3

    .line 485
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 486
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;->-$$Nest$msetTransportTypes(Landroid/net/connectivity/com/android/metrics/KeepaliveLifetimeForCarrier;I)V

    return-object p0
.end method
