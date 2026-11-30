.class public Ljdk/internal/misc/ScopedMemoryAccess;
.super Ljava/lang/Object;
.source "ScopedMemoryAccess.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;
    }
.end annotation


# static fields
.field private static final blacklist theScopedMemoryAccess:Ljdk/internal/misc/ScopedMemoryAccess;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 72
    new-instance v0, Ljdk/internal/misc/ScopedMemoryAccess;

    invoke-direct {v0}, Ljdk/internal/misc/ScopedMemoryAccess;-><init>()V

    sput-object v0, Ljdk/internal/misc/ScopedMemoryAccess;->theScopedMemoryAccess:Ljdk/internal/misc/ScopedMemoryAccess;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
