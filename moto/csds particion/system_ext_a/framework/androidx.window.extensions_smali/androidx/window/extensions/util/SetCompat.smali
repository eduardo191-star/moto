.class public final Landroidx/window/extensions/util/SetCompat;
.super Ljava/lang/Object;
.source "SetCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/util/SetCompat$Api23Impl;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ljava/util/Set<",
            "TT;>;"
        }
    .end annotation

    .line 45
    nop

    .line 48
    invoke-static {}, Landroidx/window/extensions/util/SetCompat$Api23Impl;->create()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
