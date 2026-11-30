.class public final Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders$Builder;
.super Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;
.source "ContentProvider.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 657
    invoke-static {}, Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;->-$$Nest$sfgetDEFAULT_INSTANCE()Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/sdksandbox/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/sdksandbox/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/sdksandbox/proto/ContentProvider-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/sdksandbox/proto/ContentProvider$AllowedContentProviders$Builder;-><init>()V

    return-void
.end method
