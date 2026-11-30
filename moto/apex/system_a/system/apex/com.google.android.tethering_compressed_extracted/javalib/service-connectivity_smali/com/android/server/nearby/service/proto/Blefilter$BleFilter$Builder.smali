.class public final Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 2483
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addCertificate(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;
    .registers 3

    .line 2899
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2900
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->-$$Nest$maddCertificate(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;)V

    return-object p0
.end method

.method public addDataElement(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;)Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;
    .registers 3

    .line 3049
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 3050
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->-$$Nest$maddDataElement(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;Lcom/android/server/nearby/service/proto/Blefilter$DataElement;)V

    return-object p0
.end method

.method public setIntent(I)Lcom/android/server/nearby/service/proto/Blefilter$BleFilter$Builder;
    .registers 3

    .line 2752
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2753
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;->-$$Nest$msetIntent(Lcom/android/server/nearby/service/proto/Blefilter$BleFilter;I)V

    return-object p0
.end method
