.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public generateHostname(Z)[Ljava/lang/String;
    .registers 8

    .line 134
    const-string p0, "local"

    const-string v0, "Android_"

    if-eqz p1, :cond_34

    .line 141
    new-instance p1, Ljava/security/SecureRandom;

    invoke-direct {p1}, Ljava/security/SecureRandom;-><init>()V

    .line 143
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_27

    const/16 v4, 0x24

    .line 145
    invoke-virtual {p1, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v4

    const-string v5, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 147
    :cond_27
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 149
    :cond_34
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 150
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public makeAdvertiser(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;Landroid/os/Looper;[BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;[Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;
    .registers 9

    .line 116
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-direct/range {p0 .. p8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;Landroid/os/Looper;[BLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;[Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-object p0
.end method
