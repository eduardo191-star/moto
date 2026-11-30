.class public final Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/service/proto/Blefilter$DataElement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 1384
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setKey(I)Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;
    .registers 3

    .line 1410
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1411
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->-$$Nest$msetKey(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;I)V

    return-object p0
.end method

.method public setValue(Landroid/net/connectivity/com/google/protobuf/ByteString;)Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;
    .registers 3

    .line 1446
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1447
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->-$$Nest$msetValue(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;Landroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setValueLength(I)Lcom/android/server/nearby/service/proto/Blefilter$DataElement$Builder;
    .registers 3

    .line 1482
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 1483
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$DataElement;->-$$Nest$msetValueLength(Lcom/android/server/nearby/service/proto/Blefilter$DataElement;I)V

    return-object p0
.end method
