.class public Lcom/android/server/connectivity/Vpn$IkeSessionWrapper;
.super Ljava/lang/Object;
.source "Vpn.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/connectivity/Vpn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IkeSessionWrapper"
.end annotation


# instance fields
.field private final mImpl:Landroid/net/ipsec/ike/IkeSession;


# direct methods
.method public constructor <init>(Landroid/net/ipsec/ike/IkeSession;)V
    .registers 2
    .param p1, "session"    # Landroid/net/ipsec/ike/IkeSession;

    .line 4554
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4555
    iput-object p1, p0, Lcom/android/server/connectivity/Vpn$IkeSessionWrapper;->mImpl:Landroid/net/ipsec/ike/IkeSession;

    .line 4556
    return-void
.end method


# virtual methods
.method public kill()V
    .registers 2

    .line 4571
    iget-object v0, p0, Lcom/android/server/connectivity/Vpn$IkeSessionWrapper;->mImpl:Landroid/net/ipsec/ike/IkeSession;

    invoke-virtual {v0}, Landroid/net/ipsec/ike/IkeSession;->kill()V

    .line 4572
    return-void
.end method

.method public setNetwork(Landroid/net/Network;III)V
    .registers 6
    .param p1, "network"    # Landroid/net/Network;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "ipVersion"    # I
    .param p3, "encapType"    # I
    .param p4, "keepaliveDelaySeconds"    # I

    .line 4561
    iget-object v0, p0, Lcom/android/server/connectivity/Vpn$IkeSessionWrapper;->mImpl:Landroid/net/ipsec/ike/IkeSession;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/net/ipsec/ike/IkeSession;->setNetwork(Landroid/net/Network;III)V

    .line 4562
    return-void
.end method

.method public setUnderpinnedNetwork(Landroid/net/Network;)V
    .registers 3
    .param p1, "underpinnedNetwork"    # Landroid/net/Network;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4566
    iget-object v0, p0, Lcom/android/server/connectivity/Vpn$IkeSessionWrapper;->mImpl:Landroid/net/ipsec/ike/IkeSession;

    invoke-virtual {v0, p1}, Landroid/net/ipsec/ike/IkeSession;->setUnderpinnedNetwork(Landroid/net/Network;)V

    .line 4567
    return-void
.end method
