.class public final Landroid/net/http/Proxy;
.super Ljava/lang/Object;
.source "Proxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/Proxy$HttpConnectCallback;,
        Landroid/net/http/Proxy$Scheme;
    }
.end annotation


# static fields
.field public static final blacklist SCHEME_HTTP:I = 0x0

.field public static final blacklist SCHEME_HTTPS:I = 0x1


# direct methods
.method private constructor blacklist <init>(ILjava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/http/Proxy$HttpConnectCallback;)V
    .registers 7
    .param p1, "scheme"    # I
    .param p2, "host"    # Ljava/lang/String;
    .param p3, "port"    # I
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "callback"    # Landroid/net/http/Proxy$HttpConnectCallback;

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public static blacklist createHttpProxy(ILjava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/http/Proxy$HttpConnectCallback;)Landroid/net/http/Proxy;
    .registers 6
    .param p0, "scheme"    # I
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "callback"    # Landroid/net/http/Proxy$HttpConnectCallback;

    .line 218
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
