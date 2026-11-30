.class public final Ljava/nio/file/Paths;
.super Ljava/lang/Object;
.source "Paths.java"


# direct methods
.method private constructor greylist-max-o <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs whitelist test-api get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;
    .registers 3
    .param p0, "first"    # Ljava/lang/String;
    .param p1, "more"    # [Ljava/lang/String;

    .line 69
    invoke-static {p0, p1}, Ljava/nio/file/Path;->of(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api get(Ljava/net/URI;)Ljava/nio/file/Path;
    .registers 2
    .param p0, "uri"    # Ljava/net/URI;

    .line 97
    invoke-static {p0}, Ljava/nio/file/Path;->of(Ljava/net/URI;)Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method
