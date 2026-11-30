.class abstract Lcom/android/safetycenter/RefreshReasons;
.super Ljava/lang/Object;
.source "RefreshReasons.java"


# direct methods
.method static isBackgroundRefresh(I)Z
    .registers 4

    const/16 v0, 0x64

    const/4 v1, 0x0

    if-eq p0, v0, :cond_33

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_33

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_31

    const/16 v0, 0x190

    if-eq p0, v0, :cond_31

    const/16 v0, 0x1f4

    if-eq p0, v0, :cond_31

    const/16 v0, 0x258

    if-eq p0, v0, :cond_31

    const/16 v0, 0x2bc

    if-eq p0, v0, :cond_31

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected refresh reason: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RefreshReasons"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_31
    const/4 p0, 0x1

    return p0

    :cond_33
    return v1
.end method

.method static toRefreshRequestType(I)I
    .registers 4

    const/16 v0, 0x64

    const/4 v1, 0x1

    if-eq p0, v0, :cond_33

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_31

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_33

    const/16 v0, 0x190

    if-eq p0, v0, :cond_33

    const/16 v0, 0x1f4

    if-eq p0, v0, :cond_33

    const/16 v0, 0x258

    if-eq p0, v0, :cond_33

    const/16 v0, 0x2bc

    if-eq p0, v0, :cond_33

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected refresh reason: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RefreshReasons"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_31
    const/4 p0, 0x0

    return p0

    :cond_33
    return v1
.end method

.method static validate(I)V
    .registers 4

    const/16 v0, 0x64

    if-eq p0, v0, :cond_31

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_31

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_31

    const/16 v0, 0x190

    if-eq p0, v0, :cond_31

    const/16 v0, 0x1f4

    if-eq p0, v0, :cond_31

    const/16 v0, 0x258

    if-eq p0, v0, :cond_31

    const/16 v0, 0x2bc

    if-ne p0, v0, :cond_1d

    goto :goto_31

    .line 58
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected refresh reason: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_31
    :goto_31
    return-void
.end method
