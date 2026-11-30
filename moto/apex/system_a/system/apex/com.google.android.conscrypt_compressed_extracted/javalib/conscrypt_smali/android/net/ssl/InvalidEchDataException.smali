.class public Landroid/net/ssl/InvalidEchDataException;
.super Ljavax/net/ssl/SSLException;
.source "InvalidEchDataException.java"


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "message"    # Ljava/lang/String;

    .line 30
    invoke-direct {p0, p1}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    .line 31
    return-void
.end method
