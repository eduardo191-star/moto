.class public final Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "DefaultNetworkRematchInfoList.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 210
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addDefaultNetworkRematchInfo(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;)Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList$Builder;
    .registers 3

    .line 258
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 259
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;->-$$Nest$maddDefaultNetworkRematchInfo(Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfo;)V

    return-object p0
.end method

.method public getDefaultNetworkRematchInfoCount()I
    .registers 1

    .line 227
    iget-object p0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;->getDefaultNetworkRematchInfoCount()I

    move-result p0

    return p0
.end method
