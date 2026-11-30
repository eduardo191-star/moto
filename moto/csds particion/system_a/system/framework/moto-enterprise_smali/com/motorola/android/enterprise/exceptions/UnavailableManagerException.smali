.class public Lcom/motorola/android/enterprise/exceptions/UnavailableManagerException;
.super Ljava/lang/RuntimeException;
.source "UnavailableManagerException.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "err"    # Ljava/lang/String;

    .line 19
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 20
    return-void
.end method
