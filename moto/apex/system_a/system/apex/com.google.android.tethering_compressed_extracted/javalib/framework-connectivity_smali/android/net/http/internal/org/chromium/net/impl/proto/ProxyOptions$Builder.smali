.class public final Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.source "ProxyOptions.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptionsOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptionsOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 218
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 219
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist addAllProxies(Ljava/lang/Iterable;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
            ">;)",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;"
        }
    .end annotation

    .line 303
    .local p1, "values":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 304
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$maddAllProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;Ljava/lang/Iterable;)V

    .line 305
    return-object p0
.end method

.method public blacklist addProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 5
    .param p1, "index"    # I
    .param p2, "builderForValue"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    .line 293
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 294
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 295
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 294
    invoke-static {v0, p1, v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$maddProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 296
    return-object p0
.end method

.method public blacklist addProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 275
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 276
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$maddProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 277
    return-object p0
.end method

.method public blacklist addProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 4
    .param p1, "builderForValue"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    .line 284
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 285
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$maddProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 286
    return-object p0
.end method

.method public blacklist addProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 266
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 267
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$maddProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 268
    return-object p0
.end method

.method public blacklist clearProxies()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 2

    .line 311
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 312
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$mclearProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V

    .line 313
    return-object p0
.end method

.method public blacklist getProxies(I)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;
    .registers 3
    .param p1, "index"    # I

    .line 241
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->getProxies(I)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getProxiesCount()I
    .registers 2

    .line 235
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->getProxiesCount()I

    move-result v0

    return v0
.end method

.method public blacklist getProxiesList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;",
            ">;"
        }
    .end annotation

    .line 227
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 228
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->getProxiesList()Ljava/util/List;

    move-result-object v0

    .line 227
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist removeProxies(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 3
    .param p1, "index"    # I

    .line 319
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 320
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$mremoveProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;I)V

    .line 321
    return-object p0
.end method

.method public blacklist setProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 5
    .param p1, "index"    # I
    .param p2, "builderForValue"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    .line 257
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 258
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 259
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 258
    invoke-static {v0, p1, v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$msetProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 260
    return-object p0
.end method

.method public blacklist setProxies(ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    .line 248
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->copyOnWrite()V

    .line 249
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->-$$Nest$msetProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;ILandroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)V

    .line 250
    return-object p0
.end method
