.class public final Landroid/net/wifi/WifiKeystore;
.super Ljava/lang/Object;
.source "WifiKeystore.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "WifiKeystore"


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    return-void
.end method

.method public static whitelist get(Ljava/lang/String;)[B
    .registers 8
    .param p0, "alias"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 81
    const-string v0, "Failed to get blob."

    const-string v1, "WifiKeystore"

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 83
    .local v2, "identity":J
    :try_start_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "get blob. alias "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-static {}, Landroid/net/wifi/WifiBlobStore;->getInstance()Landroid/net/wifi/WifiBlobStore;

    move-result-object v4

    invoke-virtual {v4, p0}, Landroid/net/wifi/WifiBlobStore;->get(Ljava/lang/String;)[B

    move-result-object v4
    :try_end_26
    .catch Landroid/os/ServiceSpecificException; {:try_start_8 .. :try_end_26} :catch_48
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_26} :catch_42
    .catchall {:try_start_8 .. :try_end_26} :catchall_40

    .line 85
    .local v4, "blob":[B
    if-eqz v4, :cond_2d

    .line 86
    nop

    .line 97
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 86
    return-object v4

    .line 88
    :cond_2d
    :try_start_2d
    const-string v5, "Searching for blob in Legacy Keystore"

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    invoke-static {}, Landroid/net/wifi/WifiBlobStore;->getLegacyKeystore()Landroid/security/legacykeystore/ILegacyKeystore;

    move-result-object v5

    const/16 v6, 0x3f2

    invoke-interface {v5, p0, v6}, Landroid/security/legacykeystore/ILegacyKeystore;->get(Ljava/lang/String;I)[B

    move-result-object v0
    :try_end_3c
    .catch Landroid/os/ServiceSpecificException; {:try_start_2d .. :try_end_3c} :catch_48
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_3c} :catch_42
    .catchall {:try_start_2d .. :try_end_3c} :catchall_40

    .line 97
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 89
    return-object v0

    .line 97
    .end local v4    # "blob":[B
    :catchall_40
    move-exception v0

    goto :goto_5a

    .line 94
    :catch_42
    move-exception v4

    .line 95
    .local v4, "e":Ljava/lang/Exception;
    :try_start_43
    invoke-static {v1, v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    nop

    .end local v4    # "e":Ljava/lang/Exception;
    goto :goto_52

    .line 90
    :catch_48
    move-exception v4

    .line 91
    .local v4, "e":Landroid/os/ServiceSpecificException;
    iget v5, v4, Landroid/os/ServiceSpecificException;->errorCode:I

    const/4 v6, 0x7

    if-eq v5, v6, :cond_51

    .line 92
    invoke-static {v1, v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_51
    .catchall {:try_start_43 .. :try_end_51} :catchall_40

    .line 97
    .end local v4    # "e":Landroid/os/ServiceSpecificException;
    :cond_51
    nop

    :goto_52
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 98
    nop

    .line 99
    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0

    .line 97
    :goto_5a
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 98
    throw v0
.end method

.method public static whitelist list(Ljava/lang/String;)[Ljava/lang/String;
    .registers 8
    .param p0, "prefix"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 143
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 146
    .local v0, "identity":J
    :try_start_4
    invoke-static {}, Landroid/net/wifi/WifiBlobStore;->getInstance()Landroid/net/wifi/WifiBlobStore;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/net/wifi/WifiBlobStore;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 148
    .local v2, "blobStoreAliases":[Ljava/lang/String;
    invoke-static {}, Landroid/net/wifi/WifiBlobStore;->getLegacyKeystore()Landroid/security/legacykeystore/ILegacyKeystore;

    move-result-object v3

    const/16 v4, 0x3f2

    invoke-interface {v3, p0, v4}, Landroid/security/legacykeystore/ILegacyKeystore;->list(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 149
    .local v3, "legacyAliases":[Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_17
    array-length v5, v3

    if-ge v4, v5, :cond_29

    .line 150
    aget-object v5, v3, v4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 149
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 153
    .end local v4    # "i":I
    :cond_29
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 154
    .local v4, "uniqueAliases":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 155
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 156
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    .line 157
    .local v5, "uniqueAliasArray":[Ljava/lang/String;
    invoke-interface {v4, v5}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_48} :catch_4e
    .catchall {:try_start_4 .. :try_end_48} :catchall_4c

    .line 161
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 157
    return-object v6

    .line 161
    .end local v2    # "blobStoreAliases":[Ljava/lang/String;
    .end local v3    # "legacyAliases":[Ljava/lang/String;
    .end local v4    # "uniqueAliases":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v5    # "uniqueAliasArray":[Ljava/lang/String;
    :catchall_4c
    move-exception v2

    goto :goto_5f

    .line 158
    :catch_4e
    move-exception v2

    .line 159
    .local v2, "e":Ljava/lang/Exception;
    :try_start_4f
    const-string v3, "WifiKeystore"

    const-string v4, "Failed to list blobs."

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_56
    .catchall {:try_start_4f .. :try_end_56} :catchall_4c

    .line 161
    nop

    .end local v2    # "e":Ljava/lang/Exception;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 162
    nop

    .line 163
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    return-object v2

    .line 161
    :goto_5f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 162
    throw v2
.end method

.method public static whitelist put(Ljava/lang/String;[B)Z
    .registers 7
    .param p0, "alias"    # Ljava/lang/String;
    .param p1, "blob"    # [B
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 58
    const-string v0, "WifiKeystore"

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 60
    .local v1, "identity":J
    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "put blob. alias "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-static {}, Landroid/net/wifi/WifiBlobStore;->getInstance()Landroid/net/wifi/WifiBlobStore;

    move-result-object v3

    invoke-virtual {v3, p0, p1}, Landroid/net/wifi/WifiBlobStore;->put(Ljava/lang/String;[B)Z

    move-result v0
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_24} :catch_2a
    .catchall {:try_start_6 .. :try_end_24} :catchall_28

    .line 66
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 61
    return v0

    .line 66
    :catchall_28
    move-exception v0

    goto :goto_36

    .line 62
    :catch_2a
    move-exception v3

    .line 63
    .local v3, "e":Ljava/lang/Exception;
    :try_start_2b
    const-string v4, "Failed to put blob."

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_30
    .catchall {:try_start_2b .. :try_end_30} :catchall_28

    .line 64
    nop

    .line 66
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 64
    const/4 v0, 0x0

    return v0

    .line 66
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_36
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 67
    throw v0
.end method

.method public static whitelist remove(Ljava/lang/String;)Z
    .registers 10
    .param p0, "alias"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 111
    const-string v0, "Failed to remove blob."

    const-string v1, "WifiKeystore"

    const/4 v2, 0x0

    .line 112
    .local v2, "blobStoreSuccess":Z
    const/4 v3, 0x0

    .line 113
    .local v3, "legacyKsSuccess":Z
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 115
    .local v4, "identity":J
    :try_start_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "remove blob. alias "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-static {}, Landroid/net/wifi/WifiBlobStore;->getInstance()Landroid/net/wifi/WifiBlobStore;

    move-result-object v6

    invoke-virtual {v6, p0}, Landroid/net/wifi/WifiBlobStore;->remove(Ljava/lang/String;)Z

    move-result v6

    move v2, v6

    .line 118
    invoke-static {}, Landroid/net/wifi/WifiBlobStore;->getLegacyKeystore()Landroid/security/legacykeystore/ILegacyKeystore;

    move-result-object v6

    const/16 v7, 0x3f2

    invoke-interface {v6, p0, v7}, Landroid/security/legacykeystore/ILegacyKeystore;->remove(Ljava/lang/String;I)V
    :try_end_32
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_32} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_32} :catch_36
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    .line 119
    const/4 v3, 0x1

    goto :goto_45

    .line 127
    :catchall_34
    move-exception v0

    goto :goto_73

    .line 124
    :catch_36
    move-exception v6

    .line 125
    .local v6, "e":Ljava/lang/Exception;
    :try_start_37
    invoke-static {v1, v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    nop

    .end local v6    # "e":Ljava/lang/Exception;
    goto :goto_46

    .line 120
    :catch_3c
    move-exception v6

    .line 121
    .local v6, "e":Landroid/os/ServiceSpecificException;
    iget v7, v6, Landroid/os/ServiceSpecificException;->errorCode:I

    const/4 v8, 0x7

    if-eq v7, v8, :cond_45

    .line 122
    invoke-static {v1, v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_45
    .catchall {:try_start_37 .. :try_end_45} :catchall_34

    .line 127
    .end local v6    # "e":Landroid/os/ServiceSpecificException;
    :cond_45
    :goto_45
    nop

    :goto_46
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 128
    nop

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removal status: wifiBlobStore="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", legacyKeystore="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    if-nez v2, :cond_71

    if-eqz v3, :cond_6f

    goto :goto_71

    :cond_6f
    const/4 v0, 0x0

    goto :goto_72

    :cond_71
    :goto_71
    const/4 v0, 0x1

    :goto_72
    return v0

    .line 127
    :goto_73
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 128
    throw v0
.end method
