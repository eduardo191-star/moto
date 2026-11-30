.class public Lcom/mediatek/internal/os/WhitelistPolicy;
.super Lcom/mediatek/internal/os/DispatchPolicyImpl;
.source "WhitelistPolicy.java"

# interfaces
.implements Lcom/mediatek/internal/os/AppDispatchPolicy;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Lcom/mediatek/internal/os/DispatchPolicyImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist checkPackageName(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 10
    invoke-static {p1}, Lcom/mediatek/internal/os/DispatchPolicyImpl$PackageList;->find(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
