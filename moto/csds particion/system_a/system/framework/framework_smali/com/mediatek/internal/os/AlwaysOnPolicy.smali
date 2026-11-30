.class public Lcom/mediatek/internal/os/AlwaysOnPolicy;
.super Ljava/lang/Object;
.source "AlwaysOnPolicy.java"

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

    .line 10
    const/4 v0, 0x1

    return v0
.end method
