.class public final Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.source "Proxy.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 246
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 247
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist clearHost()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 2

    .line 327
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->copyOnWrite()V

    .line 328
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$mclearHost(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 329
    return-object p0
.end method

.method public blacklist clearPort()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 2

    .line 374
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->copyOnWrite()V

    .line 375
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$mclearPort(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 376
    return-object p0
.end method

.method public blacklist clearScheme()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 2

    .line 281
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->copyOnWrite()V

    .line 282
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$mclearScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 283
    return-object p0
.end method

.method public blacklist getHost()Ljava/lang/String;
    .registers 2

    .line 300
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->getHost()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getHostBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 309
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->getHostBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getPort()I
    .registers 2

    .line 357
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->getPort()I

    move-result v0

    return v0
.end method

.method public blacklist getScheme()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    .registers 2

    .line 264
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->getScheme()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object v0

    return-object v0
.end method

.method public blacklist hasHost()Z
    .registers 2

    .line 292
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->hasHost()Z

    move-result v0

    return v0
.end method

.method public blacklist hasPort()Z
    .registers 2

    .line 349
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->hasPort()Z

    move-result v0

    return v0
.end method

.method public blacklist hasScheme()Z
    .registers 2

    .line 256
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->hasScheme()Z

    move-result v0

    return v0
.end method

.method public blacklist setHost(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 318
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->copyOnWrite()V

    .line 319
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$msetHost(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;Ljava/lang/String;)V

    .line 320
    return-object p0
.end method

.method public blacklist setHostBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 338
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->copyOnWrite()V

    .line 339
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$msetHostBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 340
    return-object p0
.end method

.method public blacklist setPort(I)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 3
    .param p1, "value"    # I

    .line 365
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->copyOnWrite()V

    .line 366
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$msetPort(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;I)V

    .line 367
    return-object p0
.end method

.method public blacklist setScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    .line 272
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->copyOnWrite()V

    .line 273
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->-$$Nest$msetScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)V

    .line 274
    return-object p0
.end method
