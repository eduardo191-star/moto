.class public abstract Landroid/net/http/internal/org/chromium/net/Proxy$Callback;
.super Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
.source "Proxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/Proxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Callback"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 280
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;-><init>()V

    return-void
.end method
