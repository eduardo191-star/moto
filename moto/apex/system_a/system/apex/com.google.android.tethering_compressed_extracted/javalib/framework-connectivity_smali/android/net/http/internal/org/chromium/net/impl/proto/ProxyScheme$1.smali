.class Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$1;
.super Ljava/lang/Object;
.source "ProxyScheme.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/net/http/internal/com/google/protobuf/Internal$EnumLiteMap<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic blacklist findValueByNumber(I)Landroid/net/http/internal/com/google/protobuf/Internal$EnumLite;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 78
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme$1;->findValueByNumber(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object p1

    return-object p1
.end method

.method public blacklist findValueByNumber(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;
    .registers 3
    .param p1, "number"    # I

    .line 81
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->forNumber(I)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    move-result-object v0

    return-object v0
.end method
