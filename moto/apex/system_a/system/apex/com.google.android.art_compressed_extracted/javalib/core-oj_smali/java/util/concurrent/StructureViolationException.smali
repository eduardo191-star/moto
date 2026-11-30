.class public final Ljava/util/concurrent/StructureViolationException;
.super Ljava/lang/RuntimeException;
.source "StructureViolationException.java"


# static fields
.field private static final whitelist serialVersionUID:J = -0x6aeed2ac7fd2ef4cL


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 44
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "message"    # Ljava/lang/String;

    .line 53
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 54
    return-void
.end method
