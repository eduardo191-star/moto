.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 3437
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addFilter(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilters$Builder;
    .registers 3

    .line 3485
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3486
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;->-$$Nest$maddFilter(Lcom/android/server/nearby/service/proto/Blefilter$BleFilters;Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;)V

    return-object p0
.end method
