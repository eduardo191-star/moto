.class public final Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;
.super Ljava/lang/Object;
.source "AndroidOsBuild.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild$WithOverrideForTesting;
    }
.end annotation


# static fields
.field private static blacklist sOverrideForTesting:Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;


# instance fields
.field private final blacklist mType:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsOverrideForTesting()Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->sOverrideForTesting:Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsOverrideForTesting(Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;)V
    .registers 1

    sput-object p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->sOverrideForTesting:Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "type"    # Ljava/lang/String;

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->mType:Ljava/lang/String;

    .line 19
    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;
    .registers 2

    .line 22
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->sOverrideForTesting:Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    if-eqz v0, :cond_7

    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->sOverrideForTesting:Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    goto :goto_e

    :cond_7
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;-><init>(Ljava/lang/String;)V

    :goto_e
    return-object v0
.end method


# virtual methods
.method public blacklist getType()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->mType:Ljava/lang/String;

    return-object v0
.end method
