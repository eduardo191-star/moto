.class public Lcom/mediatek/internal/os/CustomPolicy;
.super Ljava/lang/Object;
.source "CustomPolicy.java"

# interfaces
.implements Lcom/mediatek/internal/os/AppDispatchPolicy;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist checkPackageName(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 11
    const/4 v0, 0x0

    return v0
.end method
