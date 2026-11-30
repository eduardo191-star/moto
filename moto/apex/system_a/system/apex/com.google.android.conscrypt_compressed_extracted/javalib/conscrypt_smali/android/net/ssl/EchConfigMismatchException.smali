.class public Landroid/net/ssl/EchConfigMismatchException;
.super Ljavax/net/ssl/SSLException;
.source "EchConfigMismatchException.java"


# instance fields
.field private final blacklist echRetryConfigList:Landroid/net/ssl/EchConfigList;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/String;Landroid/net/ssl/EchConfigList;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "echRetryConfigList"    # Landroid/net/ssl/EchConfigList;

    .line 52
    invoke-direct {p0, p1}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    .line 53
    iput-object p2, p0, Landroid/net/ssl/EchConfigMismatchException;->echRetryConfigList:Landroid/net/ssl/EchConfigList;

    .line 54
    return-void
.end method


# virtual methods
.method public blacklist getRetryConfigList()Landroid/net/ssl/EchConfigList;
    .registers 2

    .line 40
    iget-object v0, p0, Landroid/net/ssl/EchConfigMismatchException;->echRetryConfigList:Landroid/net/ssl/EchConfigList;

    return-object v0
.end method

.method public blacklist hasRetryConfigList()Z
    .registers 2

    .line 47
    iget-object v0, p0, Landroid/net/ssl/EchConfigMismatchException;->echRetryConfigList:Landroid/net/ssl/EchConfigList;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
