.class public final synthetic Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/migration/MigrationStateManager;


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 2
    .line 3
    check-cast p1, Landroid/content/pm/Signature;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mMigrationUtils:Lcom/android/server/healthconnect/migration/MigrationUtils;

    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/content/pm/Signature;->toByteArray()[B

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    :try_start_d
    const-string p0, "SHA256"

    .line 15
    .line 16
    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 17
    .line 18
    .line 19
    move-result-object p0
    :try_end_13
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_d .. :try_end_13} :catch_20

    .line 20
    invoke-virtual {p0, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const/4 p1, 0x1

    .line 28
    invoke-static {p0, p1}, Llibcore/util/HexEncoding;->encodeToString([BZ)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0

    .line 33
    :catch_20
    const/4 p0, 0x0

    .line 34
    return-object p0
.end method
