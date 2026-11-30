.class public final Lcom/android/server/thread/openthread/InfraLinkState$Builder;
.super Ljava/lang/Object;
.source "InfraLinkState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/InfraLinkState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private dnsServers:Ljava/util/List;

.field private interfaceName:Ljava/lang/String;

.field private nat64Prefix:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/thread/openthread/InfraLinkState;
    .registers 4

    .line 36
    new-instance v0, Lcom/android/server/thread/openthread/InfraLinkState;

    iget-object v1, p0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->interfaceName:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->nat64Prefix:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->dnsServers:Ljava/util/List;

    invoke-direct {v0, v1, v2, p0}, Lcom/android/server/thread/openthread/InfraLinkState;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method

.method public setDnsServers(Ljava/util/List;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    .registers 2

    .line 32
    iput-object p1, p0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->dnsServers:Ljava/util/List;

    return-object p0
.end method

.method public setInterfaceName(Ljava/lang/String;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    .registers 2

    .line 22
    iput-object p1, p0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->interfaceName:Ljava/lang/String;

    return-object p0
.end method

.method public setNat64Prefix(Ljava/lang/String;)Lcom/android/server/thread/openthread/InfraLinkState$Builder;
    .registers 2

    .line 27
    iput-object p1, p0, Lcom/android/server/thread/openthread/InfraLinkState$Builder;->nat64Prefix:Ljava/lang/String;

    return-object p0
.end method
