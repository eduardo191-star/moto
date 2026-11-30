.class public Landroid/os/InputConstants;
.super Ljava/lang/Object;
.source "InputConstants.java"


# static fields
.field public static final blacklist DEFAULT_DISPATCHING_TIMEOUT_MILLIS:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 21
    sget v0, Landroid/os/Build;->HW_TIMEOUT_MULTIPLIER:I

    mul-int/lit16 v0, v0, 0x2710

    .line 24
    invoke-static {}, Landroid/os/Build;->isDebuggable()Z

    move-result v1

    if-eqz v1, :cond_d

    const/16 v1, 0x4e20

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    sget v2, Landroid/os/Build;->HW_TIMEOUT_MULTIPLIER:I

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    sput v0, Landroid/os/InputConstants;->DEFAULT_DISPATCHING_TIMEOUT_MILLIS:I

    .line 21
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
