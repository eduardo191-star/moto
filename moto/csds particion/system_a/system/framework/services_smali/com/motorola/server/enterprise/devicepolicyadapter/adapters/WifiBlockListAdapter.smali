.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;
.super Ljava/lang/Object;
.source "WifiBlockListAdapter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "WifiBlockListPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiBlockListAdapter;->mContext:Landroid/content/Context;

    .line 21
    return-void
.end method


# virtual methods
.method public getGlobalPropertyName()Ljava/lang/String;
    .registers 2

    .line 24
    const-string v0, "net_pro_wifi_blocklist"

    return-object v0
.end method

.method public setUidBlockedOnUnsecureNetworks(IZ)V
    .registers 3
    .param p1, "uid"    # I
    .param p2, "isBlocked"    # Z

    .line 35
    return-void
.end method
