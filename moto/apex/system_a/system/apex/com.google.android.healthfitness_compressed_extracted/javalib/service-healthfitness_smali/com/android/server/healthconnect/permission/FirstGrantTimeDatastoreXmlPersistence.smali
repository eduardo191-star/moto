.class public final Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mEnvironmentDataDirectory:Ljava/io/File;

.field public mGrantTimeXmlHelper:Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;


# virtual methods
.method public final writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V
    .registers 5

    .line 1
    if-nez p3, :cond_5

    .line 2
    .line 3
    const-string p3, "health-permissions-first-grant-times.xml"

    .line 4
    .line 5
    goto :goto_7

    .line 6
    :cond_5
    const-string p3, "staged-health-permissions-first-grant-times.xml"

    .line 7
    .line 8
    :goto_7
    new-instance v0, Ljava/io/File;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 11
    .line 12
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 13
    .line 14
    .line 15
    move-result p2

    .line 16
    invoke-static {p0, p2}, Lcom/android/server/healthconnect/utils/FilesUtil;->getDataSystemCeHCDirectoryForUser(Ljava/io/File;I)Ljava/io/File;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-direct {v0, p0, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-static {v0, p1}, Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;->serializeGrantTimes(Ljava/io/File;Lcom/android/server/healthconnect/permission/UserGrantTimeState;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method
