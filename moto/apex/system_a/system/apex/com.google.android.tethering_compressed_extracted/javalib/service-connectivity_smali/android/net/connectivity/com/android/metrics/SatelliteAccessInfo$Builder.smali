.class public final Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "SatelliteAccessInfo.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 179
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setOptinUidCount(I)Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo$Builder;
    .registers 3

    .line 217
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 218
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;->-$$Nest$msetOptinUidCount(Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;I)V

    return-object p0
.end method
