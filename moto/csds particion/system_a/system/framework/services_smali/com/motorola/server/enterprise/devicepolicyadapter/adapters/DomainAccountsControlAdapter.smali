.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;
.super Ljava/lang/Object;
.source "DomainAccountsControlAdapter.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;->mContext:Landroid/content/Context;

    .line 18
    return-void
.end method


# virtual methods
.method public getToastString()Ljava/lang/String;
    .registers 3

    .line 21
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DomainAccountsControlAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 22
    const v1, 0x104034e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 21
    return-object v0
.end method
