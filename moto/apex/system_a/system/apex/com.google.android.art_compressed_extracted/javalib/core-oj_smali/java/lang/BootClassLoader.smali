.class Ljava/lang/BootClassLoader;
.super Ljava/lang/ClassLoader;
.source "ClassLoader.java"


# static fields
.field private static volatile blacklist instance:Ljava/lang/BootClassLoader;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 2698
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/lang/ClassLoader;-><init>(Ljava/lang/ClassLoader;)V

    .line 2699
    return-void
.end method

.method public static blacklist getInstance()Ljava/lang/BootClassLoader;
    .registers 3
    .annotation build Ljava/lang/FindBugsSuppressWarnings;
        value = {
            "DP_CREATE_CLASSLOADER_INSIDE_DO_PRIVILEGED"
        }
    .end annotation

    .line 2685
    sget-object v0, Ljava/lang/BootClassLoader;->instance:Ljava/lang/BootClassLoader;

    .line 2686
    .local v0, "myInstance":Ljava/lang/BootClassLoader;
    if-nez v0, :cond_1a

    .line 2687
    const-class v1, Ljava/lang/BootClassLoader;

    monitor-enter v1

    .line 2688
    :try_start_7
    sget-object v2, Ljava/lang/BootClassLoader;->instance:Ljava/lang/BootClassLoader;

    if-nez v2, :cond_16

    .line 2689
    new-instance v2, Ljava/lang/BootClassLoader;

    invoke-direct {v2}, Ljava/lang/BootClassLoader;-><init>()V

    move-object v0, v2

    sput-object v2, Ljava/lang/BootClassLoader;->instance:Ljava/lang/BootClassLoader;

    goto :goto_16

    .line 2691
    :catchall_14
    move-exception v2

    goto :goto_18

    :cond_16
    :goto_16
    monitor-exit v1

    goto :goto_1a

    :goto_18
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_14

    throw v2

    .line 2694
    :cond_1a
    :goto_1a
    return-object v0
.end method


# virtual methods
.method protected whitelist test-api findClass(Ljava/lang/String;)Ljava/lang/Class;
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2703
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Ljava/lang/Class;->classForName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method protected whitelist test-api findResource(Ljava/lang/String;)Ljava/net/URL;
    .registers 3
    .param p1, "name"    # Ljava/lang/String;

    .line 2708
    invoke-static {p1}, Ljava/lang/VMClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method protected whitelist test-api findResources(Ljava/lang/String;)Ljava/util/Enumeration;
    .registers 3
    .param p1, "resName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Enumeration<",
            "Ljava/net/URL;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2714
    invoke-static {p1}, Ljava/lang/VMClassLoader;->getResources(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->enumeration(Ljava/util/Collection;)Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method protected whitelist test-api getPackage(Ljava/lang/String;)Ljava/lang/Package;
    .registers 12
    .param p1, "name"    # Ljava/lang/String;

    .line 2736
    if-eqz p1, :cond_32

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_32

    .line 2737
    monitor-enter p0

    .line 2738
    :try_start_9
    invoke-super {p0, p1}, Ljava/lang/ClassLoader;->getPackage(Ljava/lang/String;)Ljava/lang/Package;

    move-result-object v0

    .line 2740
    .local v0, "pack":Ljava/lang/Package;
    if-nez v0, :cond_2c

    .line 2741
    const-string v3, "Unknown"

    const-string v4, "0.0"

    const-string v5, "Unknown"

    const-string v6, "Unknown"

    const-string v7, "0.0"

    const-string v8, "Unknown"
    :try_end_1b
    .catchall {:try_start_9 .. :try_end_1b} :catchall_27

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    .end local p1    # "name":Ljava/lang/String;
    .local v2, "name":Ljava/lang/String;
    :try_start_1e
    invoke-virtual/range {v1 .. v9}, Ljava/lang/ClassLoader;->definePackage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)Ljava/lang/Package;

    move-result-object p1

    move-object v0, p1

    goto :goto_2e

    .line 2746
    .end local v0    # "pack":Ljava/lang/Package;
    :catchall_24
    move-exception v0

    move-object p1, v0

    goto :goto_30

    .end local v2    # "name":Ljava/lang/String;
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_27
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    move-object p1, v0

    .end local p1    # "name":Ljava/lang/String;
    .restart local v2    # "name":Ljava/lang/String;
    goto :goto_30

    .line 2740
    .end local v2    # "name":Ljava/lang/String;
    .restart local v0    # "pack":Ljava/lang/Package;
    .restart local p1    # "name":Ljava/lang/String;
    :cond_2c
    move-object v1, p0

    move-object v2, p1

    .line 2745
    .end local p1    # "name":Ljava/lang/String;
    .restart local v2    # "name":Ljava/lang/String;
    :goto_2e
    monitor-exit p0

    return-object v0

    .line 2746
    .end local v0    # "pack":Ljava/lang/Package;
    :goto_30
    monitor-exit p0
    :try_end_31
    .catchall {:try_start_1e .. :try_end_31} :catchall_24

    throw p1

    .line 2736
    .end local v2    # "name":Ljava/lang/String;
    .restart local p1    # "name":Ljava/lang/String;
    :cond_32
    move-object v1, p0

    move-object v2, p1

    .line 2749
    .end local p1    # "name":Ljava/lang/String;
    .restart local v2    # "name":Ljava/lang/String;
    const/4 p1, 0x0

    return-object p1
.end method

.method public whitelist test-api getResource(Ljava/lang/String;)Ljava/net/URL;
    .registers 3
    .param p1, "resName"    # Ljava/lang/String;

    .line 2754
    invoke-virtual {p0, p1}, Ljava/lang/BootClassLoader;->findResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getResources(Ljava/lang/String;)Ljava/util/Enumeration;
    .registers 3
    .param p1, "resName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Enumeration<",
            "Ljava/net/URL;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2771
    invoke-virtual {p0, p1}, Ljava/lang/BootClassLoader;->findResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method protected whitelist test-api loadClass(Ljava/lang/String;Z)Ljava/lang/Class;
    .registers 4
    .param p1, "className"    # Ljava/lang/String;
    .param p2, "resolve"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2760
    invoke-virtual {p0, p1}, Ljava/lang/ClassLoader;->findLoadedClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2762
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v0, :cond_a

    .line 2763
    invoke-virtual {p0, p1}, Ljava/lang/BootClassLoader;->findClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2766
    :cond_a
    return-object v0
.end method
