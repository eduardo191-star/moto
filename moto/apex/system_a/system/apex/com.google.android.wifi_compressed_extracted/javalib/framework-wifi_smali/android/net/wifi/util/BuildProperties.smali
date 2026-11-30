.class public final Landroid/net/wifi/util/BuildProperties;
.super Ljava/lang/Object;
.source "BuildProperties.java"


# static fields
.field private static final blacklist INSTANCE:Landroid/net/wifi/util/BuildProperties;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Landroid/net/wifi/util/BuildProperties;

    invoke-direct {v0}, Landroid/net/wifi/util/BuildProperties;-><init>()V

    sput-object v0, Landroid/net/wifi/util/BuildProperties;->INSTANCE:Landroid/net/wifi/util/BuildProperties;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Landroid/net/wifi/util/BuildProperties;
    .registers 1

    .line 45
    sget-object v0, Landroid/net/wifi/util/BuildProperties;->INSTANCE:Landroid/net/wifi/util/BuildProperties;

    return-object v0
.end method


# virtual methods
.method public blacklist isEngBuild()Z
    .registers 3

    .line 28
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "eng"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isUserBuild()Z
    .registers 3

    .line 38
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isUserdebugBuild()Z
    .registers 3

    .line 33
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "userdebug"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
