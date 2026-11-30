.class public Ljdk/internal/vm/ContinuationSupport;
.super Ljava/lang/Object;
.source "ContinuationSupport.java"


# static fields
.field private static final blacklist SUPPORTED:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 33
    invoke-static {}, Lcom/android/art/flags/Flags;->virtualThreadImplV1()Z

    move-result v0

    sput-boolean v0, Ljdk/internal/vm/ContinuationSupport;->SUPPORTED:Z

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method public static blacklist ensureSupported()V
    .registers 2

    .line 50
    invoke-static {}, Ljdk/internal/vm/ContinuationSupport;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 53
    return-void

    .line 51
    :cond_7
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "VM does not support continuations"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist isSupported()Z
    .registers 1

    .line 42
    sget-boolean v0, Ljdk/internal/vm/ContinuationSupport;->SUPPORTED:Z

    return v0
.end method
