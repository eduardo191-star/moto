.class public final Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
.super Ljava/lang/Object;
.source "MdnsSearchOptions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mInterfaceIndex:I

.field private mNetwork:Landroid/net/Network;

.field private numOfQueriesBeforeBackoff:I

.field private onlyUseIpv6OnIpv6OnlyNetworks:Z

.field private queryMode:I

.field private removeExpiredService:Z

.field private resolveInstanceName:Ljava/lang/String;

.field private final subtypes:Ljava/util/Set;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 206
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->queryMode:I

    .line 207
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    const/4 v0, 0x3

    .line 208
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->numOfQueriesBeforeBackoff:I

    .line 215
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->newSet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->subtypes:Ljava/util/Set;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public addSubtype(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    .registers 3

    .line 224
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 227
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->subtypes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 225
    :cond_c
    const-string p0, "Empty subtype"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public build()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;
    .registers 10

    .line 312
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->subtypes:Ljava/util/Set;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->queryMode:I

    iget-boolean v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->removeExpiredService:Z

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->mNetwork:Landroid/net/Network;

    iget v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->mInterfaceIndex:I

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->resolveInstanceName:Ljava/lang/String;

    iget-boolean v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->onlyUseIpv6OnIpv6OnlyNetworks:Z

    iget v8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->numOfQueriesBeforeBackoff:I

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;-><init>(Ljava/util/List;IZLandroid/net/Network;ILjava/lang/String;ZI)V

    return-object v0
.end method

.method public setInterfaceIndex(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    .registers 2

    .line 306
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->mInterfaceIndex:I

    return-object p0
.end method

.method public setNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    .registers 2

    .line 284
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method public setQueryMode(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    .registers 2

    .line 247
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->queryMode:I

    return-object p0
.end method

.method public setRemoveExpiredService(Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    .registers 2

    .line 274
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->removeExpiredService:Z

    return-object p0
.end method

.method public setResolveInstanceName(Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;
    .registers 2

    .line 296
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$Builder;->resolveInstanceName:Ljava/lang/String;

    return-object p0
.end method
