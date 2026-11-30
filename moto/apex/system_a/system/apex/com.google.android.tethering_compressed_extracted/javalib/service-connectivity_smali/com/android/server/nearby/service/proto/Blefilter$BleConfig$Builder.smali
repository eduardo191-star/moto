.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 5704
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setScreenOn(Z)Lcom/android/server/nearby/service/proto/Blefilter$BleConfig$Builder;
    .registers 3

    .line 5797
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 5798
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;->-$$Nest$msetScreenOn(Lcom/android/server/nearby/service/proto/Blefilter$BleConfig;Z)V

    return-object p0
.end method
