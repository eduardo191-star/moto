.class public Landroid/net/http/internal/org/chromium/net/ApiVersion;
.super Ljava/lang/Object;
.source "ApiVersion.java"


# static fields
.field private static final blacklist API_LEVEL:I = 0x2b

.field private static final blacklist CRONET_VERSION:Ljava/lang/String; = "144.0.7500.8"

.field private static final blacklist LAST_CHANGE:Ljava/lang/String; = "9621cbddd287d423641bf8556fb7e6eb8d970c40"

.field private static final blacklist MIN_COMPATIBLE_API_LEVEL:I = 0x3


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getApiLevel()I
    .registers 1

    .line 68
    const/4 v0, 0x3

    return v0
.end method

.method public static blacklist getCronetVersion()Ljava/lang/String;
    .registers 1

    .line 72
    const-string v0, "144.0.7500.8"

    return-object v0
.end method

.method public static blacklist getCronetVersionWithLastChange()Ljava/lang/String;
    .registers 4

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "144.0.7500.8@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    const-string v3, "9621cbddd287d423641bf8556fb7e6eb8d970c40"

    invoke-virtual {v3, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getLastChange()Ljava/lang/String;
    .registers 1

    .line 76
    const-string v0, "9621cbddd287d423641bf8556fb7e6eb8d970c40"

    return-object v0
.end method

.method public static blacklist getMaximumAvailableApiLevel()I
    .registers 1

    .line 53
    const/16 v0, 0x2b

    return v0
.end method
