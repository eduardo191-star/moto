.class public final Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "Blefilter.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 234
    invoke-static {}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/nearby/service/proto/Blefilter-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setAuthenticityKey(Landroid/net/connectivity/com/google/protobuf/ByteString;)Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;
    .registers 3

    .line 260
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 261
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->-$$Nest$msetAuthenticityKey(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;Landroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-object p0
.end method

.method public setMetadataEncryptionKeyTag(Landroid/net/connectivity/com/google/protobuf/ByteString;)Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate$Builder;
    .registers 3

    .line 296
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 297
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;

    invoke-static {v0, p1}, Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;->-$$Nest$msetMetadataEncryptionKeyTag(Lcom/android/server/nearby/service/proto/Blefilter$PublicateCertificate;Landroid/net/connectivity/com/google/protobuf/ByteString;)V

    return-object p0
.end method
