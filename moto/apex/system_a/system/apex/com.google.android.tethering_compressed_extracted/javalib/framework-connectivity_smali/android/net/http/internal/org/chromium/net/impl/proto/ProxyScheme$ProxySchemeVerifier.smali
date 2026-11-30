.class final Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$ProxySchemeVerifier;
.super Ljava/lang/Object;
.source "ProxyScheme.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProxySchemeVerifier"
.end annotation


# static fields
.field static final blacklist INSTANCE:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 93
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$ProxySchemeVerifier;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$ProxySchemeVerifier;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$ProxySchemeVerifier;->INSTANCE:Landroid/net/http/internal/com/google/protobuf/Internal$EnumVerifier;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist isInRange(I)Z
    .registers 3
    .param p1, "number"    # I

    .line 96
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->forNumber(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method
