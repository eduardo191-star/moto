.class public final Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties$WithOverridesForTesting;
.super Ljava/lang/Object;
.source "AndroidOsSystemProperties.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WithOverridesForTesting"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 25
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 26
    .local p1, "overrides":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    nop

    .line 28
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;->-$$Nest$sfputsOverridesForTesting(Ljava/util/Map;)V

    .line 29
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 33
    nop

    .line 34
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;->-$$Nest$sfputsOverridesForTesting(Ljava/util/Map;)V

    .line 35
    return-void
.end method
