.class public Lcom/motorola/server/enterprise/motocustomization/gateways/SetWallpaperGatewayImpl;
.super Ljava/lang/Object;
.source "SetWallpaperGatewayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/SetWallpaperGateway;


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/SetWallpaperGatewayImpl;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public setWallpaper(Landroid/net/Uri;I)I
    .registers 4

    .line 28
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/WallpaperPolicyExt;

    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/SetWallpaperGatewayImpl;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/extentions/WallpaperPolicyExt;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 29
    invoke-virtual {v0, p1, p2, p0}, Lcom/motorola/server/enterprise/customization/WallpaperPolicy;->apply(Landroid/net/Uri;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result p0

    return p0
.end method
