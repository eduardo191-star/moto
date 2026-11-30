.class public final Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild$WithOverrideForTesting;
.super Ljava/lang/Object;
.source "AndroidOsBuild.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WithOverrideForTesting"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 30
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;)V
    .registers 2
    .param p1, "override"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    nop

    .line 33
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->-$$Nest$sfputsOverrideForTesting(Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;)V

    .line 34
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2

    .line 38
    nop

    .line 39
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->-$$Nest$sfputsOverrideForTesting(Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;)V

    .line 40
    return-void
.end method
