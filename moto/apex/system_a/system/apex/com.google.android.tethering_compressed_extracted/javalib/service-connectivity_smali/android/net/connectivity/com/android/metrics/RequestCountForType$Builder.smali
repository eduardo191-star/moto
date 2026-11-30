.class public final Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "RequestCountForType.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/RequestCountForType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 230
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/RequestCountForType-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setRequestCount(I)Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;
    .registers 3

    .line 320
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 321
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->-$$Nest$msetRequestCount(Landroid/net/connectivity/com/android/metrics/RequestCountForType;I)V

    return-object p0
.end method

.method public setRequestType(Landroid/net/connectivity/android/stats/connectivity/RequestType;)Landroid/net/connectivity/com/android/metrics/RequestCountForType$Builder;
    .registers 3

    .line 268
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 269
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/RequestCountForType;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/RequestCountForType;->-$$Nest$msetRequestType(Landroid/net/connectivity/com/android/metrics/RequestCountForType;Landroid/net/connectivity/android/stats/connectivity/RequestType;)V

    return-object p0
.end method
