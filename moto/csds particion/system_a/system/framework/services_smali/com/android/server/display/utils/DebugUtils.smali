.class public Lcom/android/server/display/utils/DebugUtils;
.super Ljava/lang/Object;
.source "DebugUtils.java"


# static fields
.field public static final DEBUG_ALL:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 23
    const-string v0, "DisplayManager_All"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/display/utils/DebugUtils;->DEBUG_ALL:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isDebuggable(Ljava/lang/String;)Z
    .registers 2
    .param p0, "tag"    # Ljava/lang/String;

    .line 34
    const/4 v0, 0x3

    invoke-static {p0, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_b

    sget-boolean v0, Lcom/android/server/display/utils/DebugUtils;->DEBUG_ALL:Z

    if-eqz v0, :cond_c

    :cond_b
    goto :goto_e

    :cond_c
    const/4 v0, 0x0

    goto :goto_f

    :goto_e
    const/4 v0, 0x1

    :goto_f
    return v0
.end method
