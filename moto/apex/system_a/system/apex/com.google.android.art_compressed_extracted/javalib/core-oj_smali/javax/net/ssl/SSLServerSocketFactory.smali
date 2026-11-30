.class public abstract Ljavax/net/ssl/SSLServerSocketFactory;
.super Ljavax/net/ServerSocketFactory;
.source "SSLServerSocketFactory.java"


# static fields
.field private static greylist-max-p defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;

.field private static greylist-max-o lastVersion:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 58
    const/4 v0, -0x1

    sput v0, Ljavax/net/ssl/SSLServerSocketFactory;->lastVersion:I

    return-void
.end method

.method protected constructor whitelist test-api <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljavax/net/ServerSocketFactory;-><init>()V

    return-void
.end method

.method public static declared-synchronized whitelist test-api getDefault()Ljavax/net/ServerSocketFactory;
    .registers 7

    const-class v0, Ljavax/net/ssl/SSLServerSocketFactory;

    monitor-enter v0

    .line 89
    :try_start_3
    sget-object v1, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;

    if-eqz v1, :cond_16

    sget v1, Ljavax/net/ssl/SSLServerSocketFactory;->lastVersion:I

    invoke-static {}, Ljava/security/Security;->getVersion()I

    move-result v2

    if-ne v1, v2, :cond_16

    .line 90
    sget-object v1, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_13

    monitor-exit v0

    return-object v1

    .line 88
    :catchall_13
    move-exception v1

    goto/16 :goto_da

    .line 93
    :cond_16
    :try_start_16
    invoke-static {}, Ljava/security/Security;->getVersion()I

    move-result v1

    sput v1, Ljavax/net/ssl/SSLServerSocketFactory;->lastVersion:I

    .line 94
    sget-object v1, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;

    .line 95
    .local v1, "previousDefaultServerSocketFactory":Ljavax/net/ssl/SSLServerSocketFactory;
    const/4 v2, 0x0

    sput-object v2, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;

    .line 97
    const-string v2, "ssl.ServerSocketFactory.provider"

    .line 98
    invoke-static {v2}, Ljavax/net/ssl/SSLSocketFactory;->getSecurityProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 99
    .local v2, "clsName":Ljava/lang/String;
    if-eqz v2, :cond_b1

    .line 105
    if-eqz v1, :cond_3f

    .line 106
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 107
    sput-object v1, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;

    .line 108
    sget-object v3, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;
    :try_end_3d
    .catchall {:try_start_16 .. :try_end_3d} :catchall_13

    monitor-exit v0

    return-object v3

    .line 110
    :cond_3f
    :try_start_3f
    const-string v3, "setting up default SSLServerSocketFactory"

    invoke-static {v3}, Ljavax/net/ssl/SSLServerSocketFactory;->log(Ljava/lang/String;)V
    :try_end_44
    .catchall {:try_start_3f .. :try_end_44} :catchall_13

    .line 112
    const/4 v3, 0x0

    .line 114
    .local v3, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_45
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4
    :try_end_49
    .catch Ljava/lang/ClassNotFoundException; {:try_start_45 .. :try_end_49} :catch_4d
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_49} :catch_4b
    .catchall {:try_start_45 .. :try_end_49} :catchall_13

    move-object v3, v4

    .line 126
    goto :goto_65

    .line 132
    .end local v3    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_4b
    move-exception v3

    goto :goto_9c

    .line 115
    .restart local v3    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_4d
    move-exception v4

    .line 117
    .local v4, "e":Ljava/lang/ClassNotFoundException;
    :try_start_4e
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    .line 118
    .local v5, "cl":Ljava/lang/ClassLoader;
    if-nez v5, :cond_5d

    .line 119
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    move-object v5, v6

    .line 122
    :cond_5d
    if-eqz v5, :cond_65

    .line 124
    const/4 v6, 0x1

    invoke-static {v2, v6, v5}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v6

    move-object v3, v6

    .line 127
    .end local v4    # "e":Ljava/lang/ClassNotFoundException;
    .end local v5    # "cl":Ljava/lang/ClassLoader;
    :cond_65
    :goto_65
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "class "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " is loaded"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljavax/net/ssl/SSLServerSocketFactory;->log(Ljava/lang/String;)V

    .line 128
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/net/ssl/SSLServerSocketFactory;

    .line 129
    .local v4, "fac":Ljavax/net/ssl/SSLServerSocketFactory;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "instantiated an instance of class "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljavax/net/ssl/SSLServerSocketFactory;->log(Ljava/lang/String;)V

    .line 130
    sput-object v4, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_9a} :catch_4b
    .catchall {:try_start_4e .. :try_end_9a} :catchall_13

    .line 131
    monitor-exit v0

    return-object v4

    .line 132
    .end local v3    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "fac":Ljavax/net/ssl/SSLServerSocketFactory;
    :goto_9c
    nop

    .line 133
    .local v3, "e":Ljava/lang/Exception;
    :try_start_9d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SSLServerSocketFactory instantiation failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljavax/net/ssl/SSLServerSocketFactory;->log(Ljava/lang/String;)V
    :try_end_b1
    .catchall {:try_start_9d .. :try_end_b1} :catchall_13

    .line 140
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_b1
    :try_start_b1
    invoke-static {}, Ljavax/net/ssl/SSLContext;->getDefault()Ljavax/net/ssl/SSLContext;

    move-result-object v3

    .line 141
    .local v3, "context":Ljavax/net/ssl/SSLContext;
    if-eqz v3, :cond_c0

    .line 142
    invoke-virtual {v3}, Ljavax/net/ssl/SSLContext;->getServerSocketFactory()Ljavax/net/ssl/SSLServerSocketFactory;

    move-result-object v4

    sput-object v4, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;

    goto :goto_ce

    .line 147
    .end local v3    # "context":Ljavax/net/ssl/SSLContext;
    :catch_be
    move-exception v3

    goto :goto_d2

    .line 144
    .restart local v3    # "context":Ljavax/net/ssl/SSLContext;
    :cond_c0
    new-instance v4, Ljavax/net/ssl/DefaultSSLServerSocketFactory;

    new-instance v5, Ljava/lang/IllegalStateException;

    const-string v6, "No factory found."

    invoke-direct {v5, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljavax/net/ssl/DefaultSSLServerSocketFactory;-><init>(Ljava/lang/Exception;)V

    sput-object v4, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;

    .line 146
    :goto_ce
    sget-object v4, Ljavax/net/ssl/SSLServerSocketFactory;->defaultServerSocketFactory:Ljavax/net/ssl/SSLServerSocketFactory;
    :try_end_d0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_b1 .. :try_end_d0} :catch_be
    .catchall {:try_start_b1 .. :try_end_d0} :catchall_13

    monitor-exit v0

    return-object v4

    .line 147
    .end local v3    # "context":Ljavax/net/ssl/SSLContext;
    :goto_d2
    nop

    .line 148
    .local v3, "e":Ljava/security/NoSuchAlgorithmException;
    :try_start_d3
    new-instance v4, Ljavax/net/ssl/DefaultSSLServerSocketFactory;

    invoke-direct {v4, v3}, Ljavax/net/ssl/DefaultSSLServerSocketFactory;-><init>(Ljava/lang/Exception;)V
    :try_end_d8
    .catchall {:try_start_d3 .. :try_end_d8} :catchall_13

    monitor-exit v0

    return-object v4

    .line 88
    .end local v1    # "previousDefaultServerSocketFactory":Ljavax/net/ssl/SSLServerSocketFactory;
    .end local v2    # "clsName":Ljava/lang/String;
    .end local v3    # "e":Ljava/security/NoSuchAlgorithmException;
    :goto_da
    :try_start_da
    monitor-exit v0
    :try_end_db
    .catchall {:try_start_da .. :try_end_db} :catchall_13

    throw v1
.end method

.method private static greylist-max-o log(Ljava/lang/String;)V
    .registers 2
    .param p0, "msg"    # Ljava/lang/String;

    .line 61
    sget-boolean v0, Ljavax/net/ssl/SSLSocketFactory;->DEBUG:Z

    if-eqz v0, :cond_9

    .line 62
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 64
    :cond_9
    return-void
.end method


# virtual methods
.method public abstract whitelist test-api getDefaultCipherSuites()[Ljava/lang/String;
.end method

.method public abstract whitelist test-api getSupportedCipherSuites()[Ljava/lang/String;
.end method
