.class public final Lcom/android/org/conscrypt/Conscrypt;
.super Ljava/lang/Object;
.source "Conscrypt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/Conscrypt$Version;,
        Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;
    }
.end annotation


# static fields
.field private static final blacklist VERSION:Lcom/android/org/conscrypt/Conscrypt$Version;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 7

    .line 107
    const-string v0, "-1"

    const/4 v1, -0x1

    .line 108
    .local v1, "major":I
    const/4 v2, -0x1

    .line 109
    .local v2, "minor":I
    const/4 v3, -0x1

    .line 110
    .local v3, "patch":I
    const/4 v4, 0x0

    .line 112
    .local v4, "stream":Ljava/io/InputStream;
    :try_start_6
    const-class v5, Lcom/android/org/conscrypt/Conscrypt;

    const-string v6, "conscrypt.properties"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    move-object v4, v5

    .line 113
    if-eqz v4, :cond_41

    .line 114
    new-instance v5, Ljava/util/Properties;

    invoke-direct {v5}, Ljava/util/Properties;-><init>()V

    .line 115
    .local v5, "props":Ljava/util/Properties;
    invoke-virtual {v5, v4}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 116
    const-string v6, "com.android.org.conscrypt.version.major"

    invoke-virtual {v5, v6, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    move v1, v6

    .line 117
    const-string v6, "com.android.org.conscrypt.version.minor"

    invoke-virtual {v5, v6, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    move v2, v6

    .line 118
    const-string v6, "com.android.org.conscrypt.version.patch"

    invoke-virtual {v5, v6, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_39} :catch_40
    .catchall {:try_start_6 .. :try_end_39} :catchall_3b

    move v3, v0

    .end local v3    # "patch":I
    .local v0, "patch":I
    goto :goto_41

    .line 123
    .end local v0    # "patch":I
    .end local v5    # "props":Ljava/util/Properties;
    .restart local v3    # "patch":I
    :catchall_3b
    move-exception v0

    invoke-static {v4}, Lcom/android/org/conscrypt/io/IoUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 124
    throw v0

    .line 120
    :catch_40
    move-exception v0

    .line 123
    :cond_41
    :goto_41
    invoke-static {v4}, Lcom/android/org/conscrypt/io/IoUtils;->closeQuietly(Ljava/io/Closeable;)V

    .line 124
    nop

    .line 125
    const/4 v0, 0x0

    if-ltz v1, :cond_54

    if-ltz v2, :cond_54

    if-ltz v3, :cond_54

    .line 126
    new-instance v5, Lcom/android/org/conscrypt/Conscrypt$Version;

    invoke-direct {v5, v1, v2, v3, v0}, Lcom/android/org/conscrypt/Conscrypt$Version;-><init>(IIILcom/android/org/conscrypt/Conscrypt-IA;)V

    sput-object v5, Lcom/android/org/conscrypt/Conscrypt;->VERSION:Lcom/android/org/conscrypt/Conscrypt$Version;

    goto :goto_56

    .line 128
    :cond_54
    sput-object v0, Lcom/android/org/conscrypt/Conscrypt;->VERSION:Lcom/android/org/conscrypt/Conscrypt$Version;

    .line 130
    .end local v1    # "major":I
    .end local v2    # "minor":I
    .end local v3    # "patch":I
    .end local v4    # "stream":Ljava/io/InputStream;
    :goto_56
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist checkAvailability()V
    .registers 0

    .line 146
    invoke-static {}, Lcom/android/org/conscrypt/NativeCrypto;->checkAvailability()V

    .line 147
    return-void
.end method

.method public static blacklist exportKeyingMaterial(Ljavax/net/ssl/SSLEngine;Ljava/lang/String;[BI)[B
    .registers 5
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "context"    # [B
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 813
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->exportKeyingMaterial(Ljava/lang/String;[BI)[B

    move-result-object v0

    return-object v0
.end method

.method public static blacklist exportKeyingMaterial(Ljavax/net/ssl/SSLSocket;Ljava/lang/String;[BI)[B
    .registers 5
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "context"    # [B
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 549
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->exportKeyingMaterial(Ljava/lang/String;[BI)[B

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getApplicationProtocol(Ljavax/net/ssl/SSLEngine;)Ljava/lang/String;
    .registers 4
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;

    .line 779
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->isConscrypt(Ljavax/net/ssl/SSLEngine;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 780
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->getApplicationProtocol()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 782
    :cond_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "conscrypt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 786
    const-string v0, "getApplicationProtocol"

    invoke-static {p0, v0}, Lcom/android/org/conscrypt/Conscrypt;->invokeConscryptMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 783
    :cond_26
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a conscrypt engine: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 784
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist getApplicationProtocol(Ljavax/net/ssl/SSLSocket;)Ljava/lang/String;
    .registers 4
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;

    .line 479
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->isConscrypt(Ljavax/net/ssl/SSLSocket;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 480
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->getApplicationProtocol()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 482
    :cond_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "conscrypt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 486
    const-string v0, "getApplicationProtocol"

    invoke-static {p0, v0}, Lcom/android/org/conscrypt/Conscrypt;->invokeConscryptMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 483
    :cond_26
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a conscrypt socket: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 484
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist getApplicationProtocols(Ljavax/net/ssl/SSLEngine;)[Ljava/lang/String;
    .registers 2
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;

    .line 756
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->getApplicationProtocols()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getApplicationProtocols(Ljavax/net/ssl/SSLSocket;)[Ljava/lang/String;
    .registers 2
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;

    .line 522
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->getApplicationProtocols()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getChannelId(Ljavax/net/ssl/SSLEngine;)[B
    .registers 2
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 659
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->getChannelId()[B

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getChannelId(Ljavax/net/ssl/SSLSocket;)[B
    .registers 2
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 450
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->getChannelId()[B

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized blacklist getDefaultHostnameVerifier(Ljavax/net/ssl/TrustManager;)Lcom/android/org/conscrypt/ConscryptHostnameVerifier;
    .registers 3
    .param p0, "trustManager"    # Ljavax/net/ssl/TrustManager;

    const-class v0, Lcom/android/org/conscrypt/Conscrypt;

    monitor-enter v0

    .line 849
    :try_start_3
    invoke-static {}, Lcom/android/org/conscrypt/TrustManagerImpl;->getDefaultHostnameVerifier()Lcom/android/org/conscrypt/ConscryptHostnameVerifier;

    move-result-object v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_9

    monitor-exit v0

    return-object v1

    .line 849
    .end local p0    # "trustManager":Ljavax/net/ssl/TrustManager;
    :catchall_9
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p0
.end method

.method public static blacklist test-api getDefaultX509TrustManager()Ljavax/net/ssl/X509TrustManager;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/KeyManagementException;
        }
    .end annotation

    .line 259
    invoke-static {}, Lcom/android/org/conscrypt/Conscrypt;->checkAvailability()V

    .line 260
    invoke-static {}, Lcom/android/org/conscrypt/SSLParametersImpl;->getDefaultX509TrustManager()Ljavax/net/ssl/X509TrustManager;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getHostname(Ljavax/net/ssl/SSLEngine;)Ljava/lang/String;
    .registers 2
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;

    .line 617
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->getHostname()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getHostname(Ljavax/net/ssl/SSLSocket;)Ljava/lang/String;
    .registers 2
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;

    .line 392
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->getHostname()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getHostnameOrIP(Ljavax/net/ssl/SSLSocket;)Ljava/lang/String;
    .registers 2
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;

    .line 400
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->getHostnameOrIP()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getHostnameVerifier(Ljavax/net/ssl/TrustManager;)Lcom/android/org/conscrypt/ConscryptHostnameVerifier;
    .registers 2
    .param p0, "trustManager"    # Ljavax/net/ssl/TrustManager;

    .line 875
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/TrustManager;)Lcom/android/org/conscrypt/TrustManagerImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/TrustManagerImpl;->getHostnameVerifier()Lcom/android/org/conscrypt/ConscryptHostnameVerifier;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getTlsUnique(Ljavax/net/ssl/SSLEngine;)[B
    .registers 2
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;

    .line 795
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->getTlsUnique()[B

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getTlsUnique(Ljavax/net/ssl/SSLSocket;)[B
    .registers 2
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;

    .line 531
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->getTlsUnique()[B

    move-result-object v0

    return-object v0
.end method

.method private static blacklist invokeConscryptMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p0, "instance"    # Ljava/lang/Object;
    .param p1, "methodName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 907
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 908
    .local v0, "method":Ljava/lang/reflect/Method;
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 909
    .local v1, "result":Ljava/lang/Object;
    move-object v2, v1

    check-cast v2, Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_14} :catch_4f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    return-object v2

    .line 927
    .end local v0    # "method":Ljava/lang/reflect/Method;
    .end local v1    # "result":Ljava/lang/Object;
    :catch_15
    move-exception v0

    .line 928
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 929
    .local v1, "className":Ljava/lang/String;
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed reflection fallback for method \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' on class \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", message: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 931
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 933
    .local v2, "wrapped":Ljava/lang/IllegalArgumentException;
    throw v2

    .line 910
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "className":Ljava/lang/String;
    .end local v2    # "wrapped":Ljava/lang/IllegalArgumentException;
    :catch_4f
    move-exception v0

    .line 911
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 912
    .local v1, "cause":Ljava/lang/Throwable;
    instance-of v2, v1, Ljavax/net/ssl/SSLException;

    const-string v3, "Reflected method \'"

    if-nez v2, :cond_93

    instance-of v2, v1, Ljava/io/IOException;

    if-nez v2, :cond_93

    .line 916
    instance-of v2, v1, Ljava/lang/IllegalStateException;

    if-nez v2, :cond_8f

    .line 918
    instance-of v2, v1, Ljava/lang/RuntimeException;

    if-nez v2, :cond_8b

    .line 920
    instance-of v2, v1, Ljava/lang/Error;

    if-eqz v2, :cond_6e

    .line 921
    move-object v2, v1

    check-cast v2, Ljava/lang/Error;

    throw v2

    .line 923
    :cond_6e
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' threw an unexpected exception"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 919
    :cond_8b
    move-object v2, v1

    check-cast v2, Ljava/lang/RuntimeException;

    throw v2

    .line 917
    :cond_8f
    move-object v2, v1

    check-cast v2, Ljava/lang/IllegalStateException;

    throw v2

    .line 913
    :cond_93
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' threw a checked exception."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 915
    .restart local v2    # "wrapped":Ljava/lang/IllegalArgumentException;
    throw v2
.end method

.method public static blacklist isAvailable()Z
    .registers 2

    .line 61
    :try_start_0
    invoke-static {}, Lcom/android/org/conscrypt/Conscrypt;->checkAvailability()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_5

    .line 62
    const/4 v0, 0x1

    return v0

    .line 63
    :catchall_5
    move-exception v0

    .line 64
    .local v0, "e":Ljava/lang/Throwable;
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist isBoringSslFIPSBuild()Z
    .registers 2

    .line 73
    :try_start_0
    invoke-static {}, Lcom/android/org/conscrypt/NativeCrypto;->usesBoringSsl_FIPS_mode()Z

    move-result v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return v0

    .line 74
    :catchall_5
    move-exception v0

    .line 75
    .local v0, "e":Ljava/lang/Throwable;
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist isConscrypt(Ljava/security/Provider;)Z
    .registers 2
    .param p0, "provider"    # Ljava/security/Provider;

    .line 153
    instance-of v0, p0, Lcom/android/org/conscrypt/OpenSSLProvider;

    return v0
.end method

.method public static blacklist isConscrypt(Ljavax/net/ssl/SSLContext;)Z
    .registers 2
    .param p0, "context"    # Ljavax/net/ssl/SSLContext;

    .line 267
    invoke-virtual {p0}, Ljavax/net/ssl/SSLContext;->getProvider()Ljava/security/Provider;

    move-result-object v0

    instance-of v0, v0, Lcom/android/org/conscrypt/OpenSSLProvider;

    return v0
.end method

.method public static blacklist isConscrypt(Ljavax/net/ssl/SSLEngine;)Z
    .registers 2
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;

    .line 556
    instance-of v0, p0, Lcom/android/org/conscrypt/AbstractConscryptEngine;

    return v0
.end method

.method public static blacklist isConscrypt(Ljavax/net/ssl/SSLServerSocketFactory;)Z
    .registers 2
    .param p0, "factory"    # Ljavax/net/ssl/SSLServerSocketFactory;

    .line 340
    instance-of v0, p0, Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;

    return v0
.end method

.method public static blacklist isConscrypt(Ljavax/net/ssl/SSLSocket;)Z
    .registers 2
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;

    .line 363
    instance-of v0, p0, Lcom/android/org/conscrypt/AbstractConscryptSocket;

    return v0
.end method

.method public static blacklist isConscrypt(Ljavax/net/ssl/SSLSocketFactory;)Z
    .registers 2
    .param p0, "factory"    # Ljavax/net/ssl/SSLSocketFactory;

    .line 307
    instance-of v0, p0, Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;

    return v0
.end method

.method public static blacklist isConscrypt(Ljavax/net/ssl/TrustManager;)Z
    .registers 2
    .param p0, "trustManager"    # Ljavax/net/ssl/TrustManager;

    .line 821
    instance-of v0, p0, Lcom/android/org/conscrypt/TrustManagerImpl;

    return v0
.end method

.method public static blacklist maxEncryptedPacketLength()I
    .registers 1

    .line 250
    const/16 v0, 0x4145

    return v0
.end method

.method public static blacklist maxSealOverhead(Ljavax/net/ssl/SSLEngine;)I
    .registers 2
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;

    .line 624
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->maxSealOverhead()I

    move-result v0

    return v0
.end method

.method public static blacklist newPreferredSSLContextSpi()Ljavax/net/ssl/SSLContextSpi;
    .registers 1

    .line 274
    invoke-static {}, Lcom/android/org/conscrypt/Conscrypt;->checkAvailability()V

    .line 275
    invoke-static {}, Lcom/android/org/conscrypt/OpenSSLContextImpl;->getPreferred()Lcom/android/org/conscrypt/OpenSSLContextImpl;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newProvider()Ljava/security/Provider;
    .registers 1

    .line 160
    invoke-static {}, Lcom/android/org/conscrypt/Conscrypt;->checkAvailability()V

    .line 161
    new-instance v0, Lcom/android/org/conscrypt/OpenSSLProvider;

    invoke-direct {v0}, Lcom/android/org/conscrypt/OpenSSLProvider;-><init>()V

    return-object v0
.end method

.method public static blacklist newProvider(Ljava/lang/String;)Ljava/security/Provider;
    .registers 2
    .param p0, "providerName"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 171
    invoke-static {}, Lcom/android/org/conscrypt/Conscrypt;->checkAvailability()V

    .line 172
    invoke-static {}, Lcom/android/org/conscrypt/Conscrypt;->newProviderBuilder()Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;->setName(Ljava/lang/String;)Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;->build()Ljava/security/Provider;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newProviderBuilder()Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;
    .registers 2

    .line 243
    new-instance v0, Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/Conscrypt$ProviderBuilder;-><init>(Lcom/android/org/conscrypt/Conscrypt-IA;)V

    return-object v0
.end method

.method public static blacklist setApplicationProtocolSelector(Ljavax/net/ssl/SSLEngine;Lcom/android/org/conscrypt/ApplicationProtocolSelector;)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "selector"    # Lcom/android/org/conscrypt/ApplicationProtocolSelector;

    .line 768
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setApplicationProtocolSelector(Lcom/android/org/conscrypt/ApplicationProtocolSelector;)V

    .line 769
    return-void
.end method

.method public static blacklist setApplicationProtocolSelector(Ljavax/net/ssl/SSLSocket;Lcom/android/org/conscrypt/ApplicationProtocolSelector;)V
    .registers 3
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "selector"    # Lcom/android/org/conscrypt/ApplicationProtocolSelector;

    .line 498
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->setApplicationProtocolSelector(Lcom/android/org/conscrypt/ApplicationProtocolSelector;)V

    .line 499
    return-void
.end method

.method public static blacklist setApplicationProtocols(Ljavax/net/ssl/SSLEngine;[Ljava/lang/String;)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "protocols"    # [Ljava/lang/String;

    .line 745
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setApplicationProtocols([Ljava/lang/String;)V

    .line 746
    return-void
.end method

.method public static blacklist setApplicationProtocols(Ljavax/net/ssl/SSLSocket;[Ljava/lang/String;)V
    .registers 3
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "protocols"    # [Ljava/lang/String;

    .line 511
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->setApplicationProtocols([Ljava/lang/String;)V

    .line 512
    return-void
.end method

.method public static blacklist setBufferAllocator(Ljavax/net/ssl/SSLEngine;Lcom/android/org/conscrypt/BufferAllocator;)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "bufferAllocator"    # Lcom/android/org/conscrypt/BufferAllocator;

    .line 574
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setBufferAllocator(Lcom/android/org/conscrypt/BufferAllocator;)V

    .line 575
    return-void
.end method

.method public static blacklist setBufferAllocator(Ljavax/net/ssl/SSLSocket;Lcom/android/org/conscrypt/BufferAllocator;)V
    .registers 4
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "bufferAllocator"    # Lcom/android/org/conscrypt/BufferAllocator;

    .line 585
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    .line 586
    .local v0, "s":Lcom/android/org/conscrypt/AbstractConscryptSocket;
    instance-of v1, v0, Lcom/android/org/conscrypt/ConscryptEngineSocket;

    if-eqz v1, :cond_e

    .line 587
    move-object v1, v0

    check-cast v1, Lcom/android/org/conscrypt/ConscryptEngineSocket;

    invoke-virtual {v1, p1}, Lcom/android/org/conscrypt/ConscryptEngineSocket;->setBufferAllocator(Lcom/android/org/conscrypt/BufferAllocator;)V

    .line 589
    :cond_e
    return-void
.end method

.method public static blacklist setChannelIdEnabled(Ljavax/net/ssl/SSLEngine;Z)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "enabled"    # Z

    .line 645
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setChannelIdEnabled(Z)V

    .line 646
    return-void
.end method

.method public static blacklist setChannelIdEnabled(Ljavax/net/ssl/SSLSocket;Z)V
    .registers 3
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "enabled"    # Z

    .line 436
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->setChannelIdEnabled(Z)V

    .line 437
    return-void
.end method

.method public static blacklist setChannelIdPrivateKey(Ljavax/net/ssl/SSLEngine;Ljava/security/PrivateKey;)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "privateKey"    # Ljava/security/PrivateKey;

    .line 676
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setChannelIdPrivateKey(Ljava/security/PrivateKey;)V

    .line 677
    return-void
.end method

.method public static blacklist setChannelIdPrivateKey(Ljavax/net/ssl/SSLSocket;Ljava/security/PrivateKey;)V
    .registers 3
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "privateKey"    # Ljava/security/PrivateKey;

    .line 468
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->setChannelIdPrivateKey(Ljava/security/PrivateKey;)V

    .line 469
    return-void
.end method

.method public static blacklist setClientSessionCache(Ljavax/net/ssl/SSLContext;Lcom/android/org/conscrypt/SSLClientSessionCache;)V
    .registers 6
    .param p0, "context"    # Ljavax/net/ssl/SSLContext;
    .param p1, "cache"    # Lcom/android/org/conscrypt/SSLClientSessionCache;

    .line 282
    invoke-virtual {p0}, Ljavax/net/ssl/SSLContext;->getClientSessionContext()Ljavax/net/ssl/SSLSessionContext;

    move-result-object v0

    .line 283
    .local v0, "clientContext":Ljavax/net/ssl/SSLSessionContext;
    instance-of v1, v0, Lcom/android/org/conscrypt/ClientSessionContext;

    if-eqz v1, :cond_f

    .line 287
    move-object v1, v0

    check-cast v1, Lcom/android/org/conscrypt/ClientSessionContext;

    invoke-virtual {v1, p1}, Lcom/android/org/conscrypt/ClientSessionContext;->setPersistentCache(Lcom/android/org/conscrypt/SSLClientSessionCache;)V

    .line 288
    return-void

    .line 284
    :cond_f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not a conscrypt client context: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 285
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist setDefaultBufferAllocator(Lcom/android/org/conscrypt/BufferAllocator;)V
    .registers 1
    .param p0, "bufferAllocator"    # Lcom/android/org/conscrypt/BufferAllocator;

    .line 597
    invoke-static {p0}, Lcom/android/org/conscrypt/ConscryptEngine;->setDefaultBufferAllocator(Lcom/android/org/conscrypt/BufferAllocator;)V

    .line 598
    return-void
.end method

.method public static declared-synchronized blacklist setDefaultHostnameVerifier(Lcom/android/org/conscrypt/ConscryptHostnameVerifier;)V
    .registers 2
    .param p0, "verifier"    # Lcom/android/org/conscrypt/ConscryptHostnameVerifier;

    const-class v0, Lcom/android/org/conscrypt/Conscrypt;

    monitor-enter v0

    .line 839
    :try_start_3
    invoke-static {p0}, Lcom/android/org/conscrypt/TrustManagerImpl;->setDefaultHostnameVerifier(Lcom/android/org/conscrypt/ConscryptHostnameVerifier;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 840
    monitor-exit v0

    return-void

    .line 838
    .end local p0    # "verifier":Lcom/android/org/conscrypt/ConscryptHostnameVerifier;
    :catchall_8
    move-exception p0

    :try_start_9
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p0
.end method

.method public static blacklist setEchConfigList(Ljavax/net/ssl/SSLEngine;[B)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "echConfigList"    # [B

    .line 732
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setEchConfigList([B)V

    .line 733
    return-void
.end method

.method public static blacklist setEchConfigList(Ljavax/net/ssl/SSLSocket;[B)V
    .registers 3
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "echConfigList"    # [B

    .line 422
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->setEchConfigList([B)V

    .line 423
    return-void
.end method

.method public static blacklist setHandshakeListener(Ljavax/net/ssl/SSLEngine;Lcom/android/org/conscrypt/HandshakeListener;)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "handshakeListener"    # Lcom/android/org/conscrypt/HandshakeListener;

    .line 631
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setHandshakeListener(Lcom/android/org/conscrypt/HandshakeListener;)V

    .line 632
    return-void
.end method

.method public static blacklist setHostname(Ljavax/net/ssl/SSLEngine;Ljava/lang/String;)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "hostname"    # Ljava/lang/String;

    .line 608
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setHostname(Ljava/lang/String;)V

    .line 609
    return-void
.end method

.method public static blacklist setHostname(Ljavax/net/ssl/SSLSocket;Ljava/lang/String;)V
    .registers 3
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "hostname"    # Ljava/lang/String;

    .line 383
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->setHostname(Ljava/lang/String;)V

    .line 384
    return-void
.end method

.method public static blacklist setHostnameVerifier(Ljavax/net/ssl/TrustManager;Lcom/android/org/conscrypt/ConscryptHostnameVerifier;)V
    .registers 3
    .param p0, "trustManager"    # Ljavax/net/ssl/TrustManager;
    .param p1, "verifier"    # Lcom/android/org/conscrypt/ConscryptHostnameVerifier;

    .line 863
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/TrustManager;)Lcom/android/org/conscrypt/TrustManagerImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/TrustManagerImpl;->setHostnameVerifier(Lcom/android/org/conscrypt/ConscryptHostnameVerifier;)V

    .line 864
    return-void
.end method

.method public static blacklist setServerSessionCache(Ljavax/net/ssl/SSLContext;Lcom/android/org/conscrypt/SSLServerSessionCache;)V
    .registers 6
    .param p0, "context"    # Ljavax/net/ssl/SSLContext;
    .param p1, "cache"    # Lcom/android/org/conscrypt/SSLServerSessionCache;

    .line 294
    invoke-virtual {p0}, Ljavax/net/ssl/SSLContext;->getServerSessionContext()Ljavax/net/ssl/SSLSessionContext;

    move-result-object v0

    .line 295
    .local v0, "serverContext":Ljavax/net/ssl/SSLSessionContext;
    instance-of v1, v0, Lcom/android/org/conscrypt/ServerSessionContext;

    if-eqz v1, :cond_f

    .line 299
    move-object v1, v0

    check-cast v1, Lcom/android/org/conscrypt/ServerSessionContext;

    invoke-virtual {v1, p1}, Lcom/android/org/conscrypt/ServerSessionContext;->setPersistentCache(Lcom/android/org/conscrypt/SSLServerSessionCache;)V

    .line 300
    return-void

    .line 296
    :cond_f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not a conscrypt client context: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 297
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist setUseEngineSocket(Ljavax/net/ssl/SSLServerSocketFactory;Z)V
    .registers 3
    .param p0, "factory"    # Ljavax/net/ssl/SSLServerSocketFactory;
    .param p1, "useEngineSocket"    # Z

    .line 356
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLServerSocketFactory;)Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;->setUseEngineSocket(Z)V

    .line 357
    return-void
.end method

.method public static blacklist setUseEngineSocket(Ljavax/net/ssl/SSLSocketFactory;Z)V
    .registers 3
    .param p0, "factory"    # Ljavax/net/ssl/SSLSocketFactory;
    .param p1, "useEngineSocket"    # Z

    .line 332
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocketFactory;)Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;->setUseEngineSocket(Z)V

    .line 333
    return-void
.end method

.method public static blacklist setUseEngineSocketByDefault(Z)V
    .registers 1
    .param p0, "useEngineSocket"    # Z

    .line 323
    invoke-static {p0}, Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;->setUseEngineSocketByDefault(Z)V

    .line 324
    invoke-static {p0}, Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;->setUseEngineSocketByDefault(Z)V

    .line 325
    return-void
.end method

.method public static blacklist setUseSessionTickets(Ljavax/net/ssl/SSLEngine;Z)V
    .registers 3
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "useSessionTickets"    # Z

    .line 720
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->setUseSessionTickets(Z)V

    .line 721
    return-void
.end method

.method public static blacklist setUseSessionTickets(Ljavax/net/ssl/SSLSocket;Z)V
    .registers 3
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;
    .param p1, "useSessionTickets"    # Z

    .line 410
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/AbstractConscryptSocket;->setUseSessionTickets(Z)V

    .line 411
    return-void
.end method

.method private static blacklist toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;
    .registers 4
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;

    .line 560
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->isConscrypt(Ljavax/net/ssl/SSLEngine;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 564
    move-object v0, p0

    check-cast v0, Lcom/android/org/conscrypt/AbstractConscryptEngine;

    return-object v0

    .line 561
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a conscrypt engine: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 562
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist toConscrypt(Ljavax/net/ssl/SSLSocket;)Lcom/android/org/conscrypt/AbstractConscryptSocket;
    .registers 4
    .param p0, "socket"    # Ljavax/net/ssl/SSLSocket;

    .line 367
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->isConscrypt(Ljavax/net/ssl/SSLSocket;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 371
    move-object v0, p0

    check-cast v0, Lcom/android/org/conscrypt/AbstractConscryptSocket;

    return-object v0

    .line 368
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a conscrypt socket: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 369
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist toConscrypt(Ljavax/net/ssl/SSLServerSocketFactory;)Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;
    .registers 4
    .param p0, "factory"    # Ljavax/net/ssl/SSLServerSocketFactory;

    .line 344
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->isConscrypt(Ljavax/net/ssl/SSLServerSocketFactory;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 348
    move-object v0, p0

    check-cast v0, Lcom/android/org/conscrypt/OpenSSLServerSocketFactoryImpl;

    return-object v0

    .line 345
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a conscrypt server socket factory: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 346
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist toConscrypt(Ljavax/net/ssl/SSLSocketFactory;)Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;
    .registers 4
    .param p0, "factory"    # Ljavax/net/ssl/SSLSocketFactory;

    .line 311
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->isConscrypt(Ljavax/net/ssl/SSLSocketFactory;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 315
    move-object v0, p0

    check-cast v0, Lcom/android/org/conscrypt/OpenSSLSocketFactoryImpl;

    return-object v0

    .line 312
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a conscrypt socket factory: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 313
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist toConscrypt(Ljavax/net/ssl/TrustManager;)Lcom/android/org/conscrypt/TrustManagerImpl;
    .registers 4
    .param p0, "trustManager"    # Ljavax/net/ssl/TrustManager;

    .line 825
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->isConscrypt(Ljavax/net/ssl/TrustManager;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 829
    move-object v0, p0

    check-cast v0, Lcom/android/org/conscrypt/TrustManagerImpl;

    return-object v0

    .line 826
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not a Conscrypt trust manager: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 827
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist unwrap(Ljavax/net/ssl/SSLEngine;[Ljava/nio/ByteBuffer;II[Ljava/nio/ByteBuffer;II)Ljavax/net/ssl/SSLEngineResult;
    .registers 14
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "srcs"    # [Ljava/nio/ByteBuffer;
    .param p2, "srcsOffset"    # I
    .param p3, "srcsLength"    # I
    .param p4, "dsts"    # [Ljava/nio/ByteBuffer;
    .param p5, "dstsOffset"    # I
    .param p6, "dstsLength"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 709
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "srcsOffset":I
    .end local p3    # "srcsLength":I
    .end local p4    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p5    # "dstsOffset":I
    .end local p6    # "dstsLength":I
    .local v1, "srcs":[Ljava/nio/ByteBuffer;
    .local v2, "srcsOffset":I
    .local v3, "srcsLength":I
    .local v4, "dsts":[Ljava/nio/ByteBuffer;
    .local v5, "dstsOffset":I
    .local v6, "dstsLength":I
    invoke-virtual/range {v0 .. v6}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->unwrap([Ljava/nio/ByteBuffer;II[Ljava/nio/ByteBuffer;II)Ljavax/net/ssl/SSLEngineResult;

    move-result-object p1

    return-object p1
.end method

.method public static blacklist unwrap(Ljavax/net/ssl/SSLEngine;[Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;
    .registers 4
    .param p0, "engine"    # Ljavax/net/ssl/SSLEngine;
    .param p1, "srcs"    # [Ljava/nio/ByteBuffer;
    .param p2, "dsts"    # [Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/net/ssl/SSLException;
        }
    .end annotation

    .line 690
    invoke-static {p0}, Lcom/android/org/conscrypt/Conscrypt;->toConscrypt(Ljavax/net/ssl/SSLEngine;)Lcom/android/org/conscrypt/AbstractConscryptEngine;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/org/conscrypt/AbstractConscryptEngine;->unwrap([Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist version()Lcom/android/org/conscrypt/Conscrypt$Version;
    .registers 1

    .line 137
    sget-object v0, Lcom/android/org/conscrypt/Conscrypt;->VERSION:Lcom/android/org/conscrypt/Conscrypt$Version;

    return-object v0
.end method

.method public static blacklist wrapHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lcom/android/org/conscrypt/ConscryptHostnameVerifier;
    .registers 2
    .param p0, "verifier"    # Ljavax/net/ssl/HostnameVerifier;

    .line 882
    new-instance v0, Lcom/android/org/conscrypt/Conscrypt$1;

    invoke-direct {v0, p0}, Lcom/android/org/conscrypt/Conscrypt$1;-><init>(Ljavax/net/ssl/HostnameVerifier;)V

    return-object v0
.end method
