.class public Lcom/motorola/android/enterpriseinternal/exceptions/UnavailableInternalManagerException;
.super Ljava/lang/RuntimeException;
.source "UnavailableInternalManagerException.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "err"    # Ljava/lang/String;

    .line 12
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 13
    return-void
.end method
