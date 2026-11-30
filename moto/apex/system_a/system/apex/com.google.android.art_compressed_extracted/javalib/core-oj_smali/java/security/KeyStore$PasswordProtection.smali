.class public Ljava/security/KeyStore$PasswordProtection;
.super Ljava/lang/Object;
.source "KeyStore.java"

# interfaces
.implements Ljava/security/KeyStore$ProtectionParameter;
.implements Ljavax/security/auth/Destroyable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/security/KeyStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PasswordProtection"
.end annotation


# instance fields
.field private volatile greylist-max-o destroyed:Z

.field private final greylist-max-o password:[C

.field private final greylist-max-o protectionAlgorithm:Ljava/lang/String;

.field private final greylist-max-o protectionParameters:Ljava/security/spec/AlgorithmParameterSpec;


# direct methods
.method public constructor whitelist test-api <init>([C)V
    .registers 4
    .param p1, "password"    # [C

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/security/KeyStore$PasswordProtection;->destroyed:Z

    .line 315
    const/4 v0, 0x0

    if-nez p1, :cond_b

    move-object v1, v0

    goto :goto_11

    :cond_b
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [C

    :goto_11
    iput-object v1, p0, Ljava/security/KeyStore$PasswordProtection;->password:[C

    .line 316
    iput-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->protectionAlgorithm:Ljava/lang/String;

    .line 317
    iput-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->protectionParameters:Ljava/security/spec/AlgorithmParameterSpec;

    .line 318
    return-void
.end method

.method public constructor whitelist test-api <init>([CLjava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V
    .registers 6
    .param p1, "password"    # [C
    .param p2, "protectionAlgorithm"    # Ljava/lang/String;
    .param p3, "protectionParameters"    # Ljava/security/spec/AlgorithmParameterSpec;

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/security/KeyStore$PasswordProtection;->destroyed:Z

    .line 343
    if-eqz p2, :cond_19

    .line 346
    if-nez p1, :cond_c

    const/4 v0, 0x0

    goto :goto_12

    :cond_c
    invoke-virtual {p1}, [C->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    :goto_12
    iput-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->password:[C

    .line 347
    iput-object p2, p0, Ljava/security/KeyStore$PasswordProtection;->protectionAlgorithm:Ljava/lang/String;

    .line 348
    iput-object p3, p0, Ljava/security/KeyStore$PasswordProtection;->protectionParameters:Ljava/security/spec/AlgorithmParameterSpec;

    .line 349
    return-void

    .line 344
    :cond_19
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "invalid null input"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized whitelist test-api destroy()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/security/auth/DestroyFailedException;
        }
    .end annotation

    monitor-enter p0

    .line 410
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Ljava/security/KeyStore$PasswordProtection;->destroyed:Z

    .line 411
    iget-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->password:[C

    if-eqz v0, :cond_12

    .line 412
    iget-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->password:[C

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([CC)V
    :try_end_f
    .catchall {:try_start_2 .. :try_end_f} :catchall_10

    goto :goto_12

    .line 409
    .end local p0    # "this":Ljava/security/KeyStore$PasswordProtection;
    :catchall_10
    move-exception v0

    goto :goto_14

    .line 414
    :cond_12
    :goto_12
    monitor-exit p0

    return-void

    .line 409
    :goto_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_10

    throw v0
.end method

.method public declared-synchronized whitelist test-api getPassword()[C
    .registers 3

    monitor-enter p0

    .line 397
    :try_start_1
    iget-boolean v0, p0, Ljava/security/KeyStore$PasswordProtection;->destroyed:Z

    if-nez v0, :cond_b

    .line 400
    iget-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->password:[C
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    .line 396
    .end local p0    # "this":Ljava/security/KeyStore$PasswordProtection;
    :catchall_9
    move-exception v0

    goto :goto_13

    .line 398
    :cond_b
    :try_start_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "password has been cleared"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 396
    :goto_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_9

    throw v0
.end method

.method public whitelist test-api getProtectionAlgorithm()Ljava/lang/String;
    .registers 2

    .line 368
    iget-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->protectionAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api getProtectionParameters()Ljava/security/spec/AlgorithmParameterSpec;
    .registers 2

    .line 380
    iget-object v0, p0, Ljava/security/KeyStore$PasswordProtection;->protectionParameters:Ljava/security/spec/AlgorithmParameterSpec;

    return-object v0
.end method

.method public declared-synchronized whitelist test-api isDestroyed()Z
    .registers 2

    monitor-enter p0

    .line 422
    :try_start_1
    iget-boolean v0, p0, Ljava/security/KeyStore$PasswordProtection;->destroyed:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .end local p0    # "this":Ljava/security/KeyStore$PasswordProtection;
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method
