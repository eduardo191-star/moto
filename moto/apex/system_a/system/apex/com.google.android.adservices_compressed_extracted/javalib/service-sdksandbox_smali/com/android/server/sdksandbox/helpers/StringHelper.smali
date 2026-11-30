.class public abstract Lcom/android/server/sdksandbox/helpers/StringHelper;
.super Ljava/lang/Object;
.source "StringHelper.java"


# direct methods
.method public static doesInputMatchAnyWildcardPattern(Landroid/util/ArraySet;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 36
    :goto_2
    invoke-virtual {p0}, Landroid/util/ArraySet;->size()I

    move-result v2

    if-ge v1, v2, :cond_19

    .line 38
    invoke-virtual {p0, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 37
    invoke-static {v2, p1, v0}, Lcom/android/server/sdksandbox/helpers/StringHelper;->doesInputMatchWildcardPattern(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_19
    return v0
.end method

.method public static doesInputMatchWildcardPattern(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 8

    const/4 v0, 0x1

    if-eqz p2, :cond_e

    if-eqz p0, :cond_e

    .line 52
    const-string p2, "*"

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_e

    return v0

    :cond_e
    const/4 p2, 0x0

    if-eqz p0, :cond_62

    if-nez p1, :cond_14

    goto :goto_62

    .line 65
    :cond_14
    const-string v1, "\\*"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    move v1, p2

    move v3, v1

    .line 67
    :goto_1d
    array-length v4, p0

    if-ge v1, v4, :cond_5b

    if-nez v1, :cond_32

    .line 71
    aget-object v3, p0, v1

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2b

    return p2

    .line 74
    :cond_2b
    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    goto :goto_58

    .line 75
    :cond_32
    array-length v4, p0

    sub-int/2addr v4, v0

    if-ne v1, v4, :cond_48

    .line 78
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    aget-object v4, p0, v1

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_43

    return p2

    .line 81
    :cond_43
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    goto :goto_58

    .line 85
    :cond_48
    aget-object v4, p0, v1

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v2, :cond_51

    return p2

    .line 89
    :cond_51
    aget-object v4, p0, v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    :goto_58
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 94
    :cond_5b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-lt v3, p0, :cond_62

    return v0

    :cond_62
    :goto_62
    return p2
.end method
