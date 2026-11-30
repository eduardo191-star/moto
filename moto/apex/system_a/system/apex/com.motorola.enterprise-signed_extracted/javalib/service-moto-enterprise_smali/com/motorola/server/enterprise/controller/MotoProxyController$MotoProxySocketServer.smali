.class Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;
.super Ljava/lang/Object;
.source "MotoProxyController.java"


# static fields
.field private static INVALID_UID_MSG:Ljava/lang/String; = "****"

.field private static final TAG:Ljava/lang/String; = "MotoProxyController$MotoProxySocketServer"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mLocalClient:Landroid/net/LocalSocket;

.field private mLocalServer:Landroid/net/LocalServerSocket;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method public static synthetic $r8$lambda$WU8bpg9pF91Rae4qVyP3Twnhf4Q(Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;Ljava/net/Proxy;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->getHostAndPort(Ljava/net/Proxy;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fkyYTAi1AA9QNsTdIKD7jWqxTe0(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->lambda$parseProxyList$0(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 243
    iput-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalClient:Landroid/net/LocalSocket;

    .line 244
    iput-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    .line 249
    iput-object p1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mContext:Landroid/content/Context;

    .line 250
    iput-object p2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-void
.end method

.method private checkCredentials(Landroid/net/LocalSocket;)Z
    .registers 4

    const/4 p0, 0x0

    .line 331
    :try_start_1
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    move-result-object p1

    .line 332
    invoke-virtual {p1}, Landroid/net/Credentials;->getUid()I

    move-result p1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_9} :catch_f

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_e

    const/4 p0, 0x1

    :cond_e
    return p0

    :catch_f
    move-exception p1

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkCredentials - io exception -"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return p0
.end method

.method private convertToIp(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 439
    :try_start_0
    new-instance p0, Ljava/net/URL;

    invoke-direct {p0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    .line 440
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "DIRECT|"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_22} :catch_27
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_22} :catch_25
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_22} :catch_23

    return-object p0

    :catch_23
    move-exception p0

    goto :goto_29

    :catch_25
    move-exception p0

    goto :goto_40

    :catch_27
    move-exception p0

    goto :goto_57

    .line 446
    :goto_29
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "convertToIp - MalformedURLException"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6d

    .line 444
    :goto_40
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "convertToIp - SecurityException - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6d

    .line 442
    :goto_57
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "convertToIp - UnknownHostException - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    :goto_6d
    const-string p0, "FAILURE"

    return-object p0
.end method

.method private getHostAndPort(Ljava/net/Proxy;)Ljava/lang/String;
    .registers 4

    .line 487
    invoke-virtual {p1}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    sget-object v1, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-ne v0, v1, :cond_b

    .line 488
    const-string p0, "DIRECT"

    return-object p0

    .line 490
    :cond_b
    invoke-virtual {p1}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object v0

    check-cast v0, Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getHostName()Ljava/lang/String;

    move-result-object v0

    .line 491
    invoke-virtual {p1}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object p1

    check-cast p1, Ljava/net/InetSocketAddress;

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    .line 489
    invoke-direct {p0, v0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->resolveProxyAddress(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getProxyAction(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;
    .registers 8

    .line 452
    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    if-nez v0, :cond_10

    .line 453
    const-string p2, "getProxyAction - NONE - DIRECT"

    sget-object v0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p2, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->convertToIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3e

    .line 457
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getProxyAction - MANUAL - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    iget-object p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyHost:Ljava/lang/String;

    iget p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyPort:I

    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->resolveProxyAddress(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3e
    const/4 p2, 0x2

    if-ne v0, p2, :cond_93

    .line 462
    sget-object p2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    const-string v0, "getProxyAction - AUTO_CONFIG"

    invoke-static {v0, p2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 465
    :try_start_4c
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 466
    invoke-static {}, Ljava/net/ProxySelector;->getDefault()Ljava/net/ProxySelector;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/net/ProxySelector;->select(Ljava/net/URI;)Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->parseProxyList(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 467
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getProxyAction - AUTO_CONFIG - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    const-string p2, "DIRECT"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->convertToIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, p2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_7b} :catch_81
    .catchall {:try_start_4c .. :try_end_7b} :catchall_7f

    .line 472
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_7f
    move-exception p0

    goto :goto_8f

    :catch_81
    move-exception p2

    .line 470
    :try_start_82
    sget-object v2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8b
    .catchall {:try_start_82 .. :try_end_8b} :catchall_7f

    .line 472
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_93

    :goto_8f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 473
    throw p0

    .line 475
    :cond_93
    :goto_93
    const-string p2, "getProxyAction - EXCEPTION - DIRECT"

    sget-object v0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p2, v0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->convertToIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleClient()V
    .registers 9

    const/4 v0, 0x0

    .line 344
    :try_start_1
    new-instance v1, Ljava/io/PrintWriter;

    iget-object v2, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalClient:Landroid/net/LocalSocket;

    invoke-virtual {v2}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;Z)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_d} :catch_94
    .catchall {:try_start_1 .. :try_end_d} :catchall_8f

    .line 345
    :try_start_d
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    iget-object v4, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalClient:Landroid/net/LocalSocket;

    invoke-virtual {v4}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_1d} :catch_8a
    .catchall {:try_start_d .. :try_end_1d} :catchall_85

    .line 347
    :try_start_1d
    const-string v0, "Waiting for message..."

    sget-object v3, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 350
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "uid: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    .line 354
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Message from client: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v5

    .line 356
    invoke-direct {p0, v4, v0, v5}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->isAllowedOrNotBlocked(Ljava/lang/String;Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 357
    invoke-direct {p0, v4, v5}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->getProxyAction(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_6f

    :catchall_66
    move-exception v0

    goto :goto_ab

    :catch_68
    move-exception v0

    goto :goto_98

    .line 359
    :cond_6a
    const-string v0, "DENY"

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 362
    :goto_6f
    const-string v0, "Disconnecting client..."

    invoke-static {v0, v3}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_74} :catch_68
    .catchall {:try_start_1d .. :try_end_74} :catchall_66

    .line 368
    :try_start_74
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 371
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 372
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalClient:Landroid/net/LocalSocket;

    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_74 .. :try_end_7f} :catch_80

    goto :goto_aa

    :catch_80
    move-exception p0

    .line 375
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_aa

    :catchall_85
    move-exception v2

    move-object v7, v2

    move-object v2, v0

    move-object v0, v7

    goto :goto_ab

    :catch_8a
    move-exception v2

    move-object v7, v2

    move-object v2, v0

    move-object v0, v7

    goto :goto_98

    :catchall_8f
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    goto :goto_ab

    :catch_94
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    .line 364
    :goto_98
    :try_start_98
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_66

    if-eqz v1, :cond_a0

    .line 368
    :try_start_9d
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    :cond_a0
    if-eqz v2, :cond_aa

    .line 371
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 372
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalClient:Landroid/net/LocalSocket;

    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_aa
    .catch Ljava/io/IOException; {:try_start_9d .. :try_end_aa} :catch_80

    :cond_aa
    :goto_aa
    return-void

    :goto_ab
    if-eqz v1, :cond_b3

    .line 368
    :try_start_ad
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    goto :goto_b3

    :catch_b1
    move-exception p0

    goto :goto_be

    :cond_b3
    :goto_b3
    if-eqz v2, :cond_c1

    .line 371
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 372
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalClient:Landroid/net/LocalSocket;

    invoke-virtual {p0}, Landroid/net/LocalSocket;->close()V
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_ad .. :try_end_bd} :catch_b1

    goto :goto_c1

    .line 375
    :goto_be
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 377
    :cond_c1
    :goto_c1
    throw v0
.end method

.method private isAllowedOrNotBlocked(Ljava/lang/String;Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 11

    .line 382
    iget-object v0, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlList:Ljava/lang/String;

    .line 383
    iget v1, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlFilterType:I

    const/4 v2, 0x0

    if-eqz p2, :cond_6c

    .line 384
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_6c

    sget-object v3, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->INVALID_UID_MSG:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6c

    .line 386
    :try_start_19
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 387
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    .line 388
    array-length p2, p0

    move v3, v2

    :goto_29
    if-ge v3, p2, :cond_73

    aget-object v4, p0, v3

    .line 389
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isAllowedOrNotBlocked - packageName - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    iget-object v5, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_69

    .line 391
    iget-object p0, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->getFilterType()I

    move-result v1

    .line 392
    iget-object p0, p3, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFirewallByUrlByApp:Ljava/util/Map;

    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;->getUrlList()Ljava/lang/String;

    move-result-object v0

    .line 393
    const-string p0, "isAllowedOrNotBlocked - using specific rule for package"

    invoke-static {p0, v6}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_68} :catch_73

    goto :goto_73

    :cond_69
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    .line 400
    :cond_6c
    invoke-static {p3}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smisFirewallByUrlByAppActive(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    if-eqz p0, :cond_73

    return v2

    :catch_73
    :cond_73
    :goto_73
    const/4 p0, 0x1

    if-nez v1, :cond_7e

    .line 405
    const-string p1, "isAllowedOrNotBlocked - policy disabled - true"

    sget-object p2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return p0

    :cond_7e
    if-eqz p1, :cond_f3

    .line 408
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_8b

    goto :goto_f3

    :cond_8b
    if-eqz v0, :cond_eb

    .line 412
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_98

    goto :goto_eb

    .line 416
    :cond_98
    const-string p2, "\\s*,\\s*"

    invoke-virtual {v0, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 417
    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 418
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_ac
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const-string v0, "isAllowedOrNotBlocked - firewallByUrlList - false"

    const-string v3, "isAllowedOrNotBlocked - firewallByUrlList - true"

    const/4 v4, 0x2

    if-eqz p3, :cond_dd

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 419
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    .line 420
    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_cf

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_ac

    :cond_cf
    if-ne v1, v4, :cond_d7

    .line 422
    sget-object p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v3, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return p0

    .line 425
    :cond_d7
    sget-object p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_dd
    if-ne v1, v4, :cond_e5

    .line 430
    sget-object p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 433
    :cond_e5
    sget-object p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v3, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return p0

    .line 413
    :cond_eb
    :goto_eb
    const-string p1, "isAllowedOrNotBlocked - empty firewallByUrlList - true"

    sget-object p2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return p0

    .line 409
    :cond_f3
    :goto_f3
    const-string p0, "isAllowedOrNotBlocked - empty url - false"

    sget-object p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method private static synthetic lambda$parseProxyList$0(Ljava/lang/String;)Z
    .registers 1

    .line 482
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private parseProxyList(Ljava/util/List;)Ljava/lang/String;
    .registers 3

    .line 480
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;)V

    .line 481
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer$$ExternalSyntheticLambda1;-><init>()V

    .line 482
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string p1, ","

    .line 483
    invoke-static {p1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private resolveProxyAddress(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 496
    :try_start_0
    new-instance p0, Ljava/net/Proxy;

    sget-object v0, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v1, Ljava/net/InetSocketAddress;

    invoke-direct {v1, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {p0, v0, v1}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    .line 497
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 498
    invoke-virtual {p0}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object p2

    check-cast p2, Ljava/net/InetSocketAddress;

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 499
    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    invoke-virtual {p0}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object p0

    check-cast p0, Ljava/net/InetSocketAddress;

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 501
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3c} :catch_3d

    return-object p0

    :catch_3d
    move-exception p0

    .line 503
    sget-object p1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not get Host And Port: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    const-string p0, "FAILURE"

    return-object p0
.end method


# virtual methods
.method public getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;
    .registers 1

    .line 254
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    return-object p0
.end method

.method public startServer()V
    .registers 5

    .line 264
    const-string v0, "Something terrible happened... "

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    .line 267
    :try_start_5
    const-string v1, "Trying to start SocketServer..."

    sget-object v2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    new-instance v1, Landroid/net/LocalServerSocket;

    const-string v3, "motoproxyd"

    invoke-direct {v1, v3}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    .line 269
    const-string v1, "SocketServer created successfully!"

    invoke-static {v1, v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    :goto_1a
    iget-object v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    if-eqz v1, :cond_49

    .line 272
    const-string v1, "Waiting for a client..."

    sget-object v2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    iget-object v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v1

    .line 274
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->checkCredentials(Landroid/net/LocalSocket;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 275
    const-string v3, "New client connected!"

    invoke-static {v3, v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    iput-object v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalClient:Landroid/net/LocalSocket;

    .line 277
    invoke-direct {p0}, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->handleClient()V

    goto :goto_1a

    :catchall_3c
    move-exception v1

    goto :goto_93

    :catch_3e
    move-exception v1

    goto :goto_69

    .line 279
    :cond_40
    const-string v3, "Close unauthorized client"

    invoke-static {v3, v2}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_48} :catch_3e
    .catchall {:try_start_5 .. :try_end_48} :catchall_3c

    goto :goto_1a

    :cond_49
    if-eqz v1, :cond_92

    .line 288
    :try_start_4b
    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->close()V
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_4e} :catch_4f

    goto :goto_92

    :catch_4f
    move-exception p0

    .line 290
    sget-object v1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_57
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_92

    .line 284
    :goto_69
    :try_start_69
    sget-object v2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_81
    .catchall {:try_start_69 .. :try_end_81} :catchall_3c

    .line 286
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    if-eqz p0, :cond_92

    .line 288
    :try_start_85
    invoke-virtual {p0}, Landroid/net/LocalServerSocket;->close()V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_88} :catch_89

    goto :goto_92

    :catch_89
    move-exception p0

    .line 290
    sget-object v1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_57

    :cond_92
    :goto_92
    return-void

    .line 286
    :goto_93
    iget-object p0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    if-eqz p0, :cond_b4

    .line 288
    :try_start_97
    invoke-virtual {p0}, Landroid/net/LocalServerSocket;->close()V
    :try_end_9a
    .catch Ljava/io/IOException; {:try_start_97 .. :try_end_9a} :catch_9b

    goto :goto_b4

    :catch_9b
    move-exception p0

    .line 290
    sget-object v2, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_b4
    :goto_b4
    throw v1
.end method

.method public stopServer()V
    .registers 4

    .line 310
    monitor-enter p0

    .line 311
    :try_start_1
    iget-object v0, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    const/4 v1, 0x0

    .line 312
    iput-object v1, p0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->mLocalServer:Landroid/net/LocalServerSocket;

    .line 313
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_44

    .line 316
    :try_start_7
    const-string p0, "Trying to stop server..."

    sget-object v1, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_18

    .line 318
    const-string p0, "Server is already stopped"

    invoke-static {p0, v1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_16
    move-exception p0

    goto :goto_29

    .line 321
    :cond_18
    invoke-virtual {v0}, Landroid/net/LocalServerSocket;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {p0, v2}, Landroid/system/Os;->shutdown(Ljava/io/FileDescriptor;I)V

    .line 322
    invoke-virtual {v0}, Landroid/net/LocalServerSocket;->close()V

    .line 323
    const-string p0, "Server stopped successfully"

    invoke-static {p0, v1}, Lcom/motorola/server/enterprise/controller/MotoProxyController;->-$$Nest$smlogIfDebuggable(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_28} :catch_16

    goto :goto_43

    .line 325
    :goto_29
    sget-object v0, Lcom/motorola/server/enterprise/controller/MotoProxyController$MotoProxySocketServer;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception while attempting close server: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_43
    return-void

    :catchall_44
    move-exception v0

    .line 313
    :try_start_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_44

    throw v0
.end method
