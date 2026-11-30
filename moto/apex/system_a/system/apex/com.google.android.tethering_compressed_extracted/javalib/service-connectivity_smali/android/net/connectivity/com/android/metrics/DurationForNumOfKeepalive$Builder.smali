.class public final Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "DurationForNumOfKeepalive.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 263
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public getKeepaliveActiveDurationsMsec()I
    .registers 1

    .line 393
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->getKeepaliveActiveDurationsMsec()I

    move-result p0

    return p0
.end method

.method public getKeepaliveRegisteredDurationsMsec()I
    .registers 1

    .line 341
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->getKeepaliveRegisteredDurationsMsec()I

    move-result p0

    return p0
.end method

.method public setKeepaliveActiveDurationsMsec(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;
    .registers 3

    .line 405
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 406
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->-$$Nest$msetKeepaliveActiveDurationsMsec(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;I)V

    return-object p0
.end method

.method public setKeepaliveRegisteredDurationsMsec(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;
    .registers 3

    .line 353
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 354
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->-$$Nest$msetKeepaliveRegisteredDurationsMsec(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;I)V

    return-object p0
.end method

.method public setNumOfKeepalive(I)Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive$Builder;
    .registers 3

    .line 301
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 302
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;->-$$Nest$msetNumOfKeepalive(Landroid/net/connectivity/com/android/metrics/DurationForNumOfKeepalive;I)V

    return-object p0
.end method
