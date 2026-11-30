.class public abstract Lcom/android/server/wifi/entitlement/http/HttpConstants;
.super Ljava/lang/Object;
.source "HttpConstants.java"


# direct methods
.method public static getContentType(Ljava/lang/String;)I
    .registers 3

    .line 72
    const-string v0, "xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 75
    :cond_a
    const-string v0, "text/vnd.wap.connectivity"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    return v1

    .line 79
    :cond_13
    const-string v0, "json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/4 p0, 0x0

    return p0

    :cond_1d
    const/4 p0, -0x1

    return p0
.end method
