.class public Landroid/security/AndroidKeyStoreMaintenance;
.super Ljava/lang/Object;
.source "AndroidKeyStoreMaintenance.java"


# static fields
.field public static final blacklist INVALID_ARGUMENT:I = 0x14

.field public static final blacklist KEY_NOT_FOUND:I = 0x7

.field public static final blacklist PERMISSION_DENIED:I = 0x6

.field public static final blacklist SYSTEM_ERROR:I = 0x4

.field private static final blacklist TAG:Ljava/lang/String; = "AndroidKeyStoreMaintenance"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist clearNamespace(IJ)I
    .registers 6
    .param p0, "domain"    # I
    .param p1, "namespace"    # J

    .line 164
    const-string v0, "AndroidKeyStoreMaintenance"

    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 166
    :try_start_5
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v1

    invoke-interface {v1, p0, p1, p2}, Landroid/security/maintenance/IKeystoreMaintenance;->clearNamespace(IJ)V
    :try_end_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_c} :catch_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e

    .line 167
    const/4 v0, 0x0

    return v0

    .line 171
    :catch_e
    move-exception v1

    .line 172
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Can not connect to keystore"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 173
    const/4 v0, 0x4

    return v0

    .line 168
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_16
    move-exception v1

    .line 169
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const-string v2, "clearNamespace failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 170
    iget v0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    return v0
.end method

.method public static blacklist deleteAllKeys()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/security/KeyStoreException;
        }
    .end annotation

    .line 241
    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 243
    :try_start_3
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v0

    invoke-interface {v0}, Landroid/security/maintenance/IKeystoreMaintenance;->deleteAllKeys()V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_a} :catch_17
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_a} :catch_17
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_a} :catch_c

    .line 250
    nop

    .line 251
    return-void

    .line 247
    :catch_c
    move-exception v0

    .line 248
    .local v0, "e":Landroid/os/ServiceSpecificException;
    new-instance v1, Landroid/security/KeyStoreException;

    iget v2, v0, Landroid/os/ServiceSpecificException;->errorCode:I

    const-string v3, "Keystore error while trying to delete all keys."

    invoke-direct {v1, v2, v3}, Landroid/security/KeyStoreException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 244
    .end local v0    # "e":Landroid/os/ServiceSpecificException;
    :catch_17
    move-exception v0

    .line 245
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Landroid/security/KeyStoreException;

    const/4 v2, 0x4

    const-string v3, "Failure to connect to Keystore while trying to delete all keys."

    invoke-direct {v1, v2, v3}, Landroid/security/KeyStoreException;-><init>(ILjava/lang/String;)V

    throw v1
.end method

.method public static blacklist getAllAppUidsAffectedBySid(IJ)[J
    .registers 7
    .param p0, "userId"    # I
    .param p1, "userSecureId"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/security/KeyStoreException;
        }
    .end annotation

    .line 221
    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 223
    :try_start_3
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Landroid/security/maintenance/IKeystoreMaintenance;->getAppUidsAffectedBySid(IJ)[J

    move-result-object v0
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_b} :catch_17
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_b} :catch_17
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_b} :catch_c

    return-object v0

    .line 227
    :catch_c
    move-exception v0

    .line 228
    .local v0, "e":Landroid/os/ServiceSpecificException;
    new-instance v1, Landroid/security/KeyStoreException;

    iget v2, v0, Landroid/os/ServiceSpecificException;->errorCode:I

    const-string v3, "Keystore error while trying to get apps affected by SID."

    invoke-direct {v1, v2, v3}, Landroid/security/KeyStoreException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 224
    .end local v0    # "e":Landroid/os/ServiceSpecificException;
    :catch_17
    move-exception v0

    .line 225
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Landroid/security/KeyStoreException;

    const/4 v2, 0x4

    const-string v3, "Failure to connect to Keystore while trying to get apps affected by SID."

    invoke-direct {v1, v2, v3}, Landroid/security/KeyStoreException;-><init>(ILjava/lang/String;)V

    throw v1
.end method

.method private static blacklist getService()Landroid/security/maintenance/IKeystoreMaintenance;
    .registers 1

    .line 44
    nop

    .line 45
    const-string v0, "android.security.maintenance"

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 44
    invoke-static {v0}, Landroid/security/maintenance/IKeystoreMaintenance$Stub;->asInterface(Landroid/os/IBinder;)Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist initUserSuperKeys(I[BZ)I
    .registers 6
    .param p0, "userId"    # I
    .param p1, "password"    # [B
    .param p2, "allowExisting"    # Z

    .line 80
    const-string v0, "AndroidKeyStoreMaintenance"

    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 82
    :try_start_5
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v1

    invoke-interface {v1, p0, p1, p2}, Landroid/security/maintenance/IKeystoreMaintenance;->initUserSuperKeys(I[BZ)V
    :try_end_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_c} :catch_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e

    .line 83
    const/4 v0, 0x0

    return v0

    .line 87
    :catch_e
    move-exception v1

    .line 88
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Can not connect to keystore"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    const/4 v0, 0x4

    return v0

    .line 84
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_16
    move-exception v1

    .line 85
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const-string/jumbo v2, "initUserSuperKeys failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    iget v0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    return v0
.end method

.method public static blacklist migrateKeyNamespace(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;)I
    .registers 5
    .param p0, "source"    # Landroid/system/keystore2/KeyDescriptor;
    .param p1, "destination"    # Landroid/system/keystore2/KeyDescriptor;

    .line 196
    const-string v0, "AndroidKeyStoreMaintenance"

    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 198
    :try_start_5
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v1

    invoke-interface {v1, p0, p1}, Landroid/security/maintenance/IKeystoreMaintenance;->migrateKeyNamespace(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;)V
    :try_end_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_c} :catch_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e

    .line 199
    const/4 v0, 0x0

    return v0

    .line 203
    :catch_e
    move-exception v1

    .line 204
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Can not connect to keystore"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 205
    const/4 v0, 0x4

    return v0

    .line 200
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_16
    move-exception v1

    .line 201
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const-string/jumbo v2, "migrateKeyNamespace failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 202
    iget v0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    return v0
.end method

.method public static blacklist onUserAdded(I)I
    .registers 4
    .param p0, "userId"    # I

    .line 56
    const-string v0, "AndroidKeyStoreMaintenance"

    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 58
    :try_start_5
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v1

    invoke-interface {v1, p0}, Landroid/security/maintenance/IKeystoreMaintenance;->onUserAdded(I)V
    :try_end_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_c} :catch_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e

    .line 59
    const/4 v0, 0x0

    return v0

    .line 63
    :catch_e
    move-exception v1

    .line 64
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Can not connect to keystore"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    const/4 v0, 0x4

    return v0

    .line 60
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_16
    move-exception v1

    .line 61
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const-string/jumbo v2, "onUserAdded failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 62
    iget v0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    return v0
.end method

.method public static blacklist onUserLskfRemoved(I)I
    .registers 4
    .param p0, "userId"    # I

    .line 146
    const-string v0, "AndroidKeyStoreMaintenance"

    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 148
    :try_start_5
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v1

    invoke-interface {v1, p0}, Landroid/security/maintenance/IKeystoreMaintenance;->onUserLskfRemoved(I)V
    :try_end_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_c} :catch_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e

    .line 149
    const/4 v0, 0x0

    return v0

    .line 153
    :catch_e
    move-exception v1

    .line 154
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Can not connect to keystore"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 155
    const/4 v0, 0x4

    return v0

    .line 150
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_16
    move-exception v1

    .line 151
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const-string/jumbo v2, "onUserLskfRemoved failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    iget v0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    return v0
.end method

.method public static blacklist onUserPasswordChanged(I[B)I
    .registers 5
    .param p0, "userId"    # I
    .param p1, "password"    # [B

    .line 124
    const-string v0, "AndroidKeyStoreMaintenance"

    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 126
    :try_start_5
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v1

    invoke-interface {v1, p0, p1}, Landroid/security/maintenance/IKeystoreMaintenance;->onUserPasswordChanged(I[B)V
    :try_end_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_c} :catch_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e

    .line 127
    const/4 v0, 0x0

    return v0

    .line 131
    :catch_e
    move-exception v1

    .line 132
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Can not connect to keystore"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    const/4 v0, 0x4

    return v0

    .line 128
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_16
    move-exception v1

    .line 129
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const-string/jumbo v2, "onUserPasswordChanged failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 130
    iget v0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    return v0
.end method

.method public static blacklist onUserRemoved(I)I
    .registers 4
    .param p0, "userId"    # I

    .line 101
    const-string v0, "AndroidKeyStoreMaintenance"

    invoke-static {}, Landroid/os/StrictMode;->noteDiskWrite()V

    .line 103
    :try_start_5
    invoke-static {}, Landroid/security/AndroidKeyStoreMaintenance;->getService()Landroid/security/maintenance/IKeystoreMaintenance;

    move-result-object v1

    invoke-interface {v1, p0}, Landroid/security/maintenance/IKeystoreMaintenance;->onUserRemoved(I)V
    :try_end_c
    .catch Landroid/os/ServiceSpecificException; {:try_start_5 .. :try_end_c} :catch_16
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_c} :catch_e

    .line 104
    const/4 v0, 0x0

    return v0

    .line 108
    :catch_e
    move-exception v1

    .line 109
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Can not connect to keystore"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 110
    const/4 v0, 0x4

    return v0

    .line 105
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_16
    move-exception v1

    .line 106
    .local v1, "e":Landroid/os/ServiceSpecificException;
    const-string/jumbo v2, "onUserRemoved failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    iget v0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    return v0
.end method
