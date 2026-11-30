.class public Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;
.super Ljava/lang/Object;
.source "NanoHTTPD.java"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field private final cookies:Ljava/util/HashMap;

.field private final queue:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD;Ljava/util/Map;)V
    .registers 9

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;->cookies:Ljava/util/HashMap;

    .line 256
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;->queue:Ljava/util/ArrayList;

    .line 259
    const-string p1, "cookie"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_43

    .line 261
    const-string p2, ";"

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 262
    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_24
    if-ge v1, p2, :cond_43

    aget-object v2, p1, v1

    .line 263
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 264
    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_40

    .line 265
    iget-object v3, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;->cookies:Ljava/util/HashMap;

    aget-object v4, v2, v0

    const/4 v5, 0x1

    aget-object v2, v2, v5

    invoke-virtual {v3, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    :cond_43
    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .registers 1

    .line 284
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;->cookies:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public unloadQueue(Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$Response;)V
    .registers 2

    .line 325
    iget-object p0, p0, Lcom/android/wifi/x/fi/iki/elonen/NanoHTTPD$CookieHandler;->queue:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_d

    return-void

    :cond_d
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/com/google/common/collect/MapMakerInternalMap$1$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 326
    throw p0
.end method
