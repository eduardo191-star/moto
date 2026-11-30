.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;
.super Ljava/lang/Object;
.source "FirewallByAppConnectionAdapter.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->mContext:Landroid/content/Context;

    .line 21
    return-void
.end method

.method private getNetworkPolicyManager()Landroid/net/NetworkPolicyManager;
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/NetworkPolicyManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkPolicyManager;

    return-object v0
.end method


# virtual methods
.method public createPermanentThinkshieldRules([I)V
    .registers 3
    .param p1, "exceptionListUIDs"    # [I

    .line 29
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->getNetworkPolicyManager()Landroid/net/NetworkPolicyManager;

    move-result-object v0

    .line 30
    .local v0, "networkPolicyManager":Landroid/net/NetworkPolicyManager;
    invoke-virtual {v0, p1}, Landroid/net/NetworkPolicyManager;->createPermanentThinkshieldRules([I)V

    .line 31
    return-void
.end method

.method public getExemptPackages()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 25
    const v1, 0x1070123

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 24
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public setAppConnectionRestrictions(II[IZI)V
    .registers 13
    .param p1, "filterType"    # I
    .param p2, "connectionType"    # I
    .param p3, "uids"    # [I
    .param p4, "allApps"    # Z
    .param p5, "userId"    # I

    .line 35
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/FirewallByAppConnectionAdapter;->getNetworkPolicyManager()Landroid/net/NetworkPolicyManager;

    move-result-object v6

    .line 36
    .local v6, "networkPolicyManager":Landroid/net/NetworkPolicyManager;
    nop

    .line 37
    move-object v0, v6

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/net/NetworkPolicyManager;->setAppConnectionRestrictions(II[IZI)V

    .line 38
    return-void
.end method
