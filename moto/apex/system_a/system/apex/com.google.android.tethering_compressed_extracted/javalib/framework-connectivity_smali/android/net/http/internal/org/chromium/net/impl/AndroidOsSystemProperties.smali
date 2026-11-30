.class public final Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;
.super Ljava/lang/Object;
.source "AndroidOsSystemProperties.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties$WithOverridesForTesting;
    }
.end annotation


# static fields
.field private static blacklist sOverridesForTesting:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsOverridesForTesting()Ljava/util/Map;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;->sOverridesForTesting:Ljava/util/Map;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsOverridesForTesting(Ljava/util/Map;)V
    .registers 1

    sput-object p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;->sOverridesForTesting:Ljava/util/Map;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "def"    # Ljava/lang/String;

    .line 19
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;->sOverridesForTesting:Ljava/util/Map;

    if-nez v0, :cond_9

    invoke-static {p0, p1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 21
    :cond_9
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;->sOverridesForTesting:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 22
    .local v0, "overrideForTesting":Ljava/lang/String;
    if-eqz v0, :cond_15

    move-object v1, v0

    goto :goto_16

    :cond_15
    move-object v1, p1

    :goto_16
    return-object v1
.end method
