.class public Lcom/android/server/net/ct/DownloadHelper;
.super Ljava/lang/Object;
.source "DownloadHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;
    }
.end annotation


# instance fields
.field private final mDownloadManager:Landroid/app/DownloadManager;


# direct methods
.method constructor <init>(Landroid/app/DownloadManager;)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/android/server/net/ct/DownloadHelper;->mDownloadManager:Landroid/app/DownloadManager;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 41
    const-class v0, Landroid/app/DownloadManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/DownloadManager;

    invoke-direct {p0, p1}, Lcom/android/server/net/ct/DownloadHelper;-><init>(Landroid/app/DownloadManager;)V

    return-void
.end method

.method private isUrlAlreadyScheduled(Ljava/lang/String;)J
    .registers 8

    .line 63
    iget-object p0, p0, Lcom/android/server/net/ct/DownloadHelper;->mDownloadManager:Landroid/app/DownloadManager;

    new-instance v0, Landroid/app/DownloadManager$Query;

    invoke-direct {v0}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v1, 0x7

    .line 66
    invoke-virtual {v0, v1}, Landroid/app/DownloadManager$Query;->setFilterByStatus(I)Landroid/app/DownloadManager$Query;

    move-result-object v0

    .line 64
    invoke-virtual {p0, v0}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object p0

    const-wide/16 v0, -0x1

    if-nez p0, :cond_1a

    if-eqz p0, :cond_19

    .line 85
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_19
    return-wide v0

    .line 73
    :cond_1a
    :try_start_1a
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_1d
    invoke-interface {p0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v2

    if-nez v2, :cond_4d

    .line 74
    const-string v2, "_id"

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 75
    const-string v3, "uri"

    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v2, v4, :cond_49

    if-ne v3, v4, :cond_35

    goto :goto_49

    .line 79
    :cond_35
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 80
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 81
    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_41
    .catchall {:try_start_1a .. :try_end_41} :catchall_47

    if-eqz v2, :cond_49

    .line 85
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-wide v4

    :catchall_47
    move-exception p1

    goto :goto_51

    .line 73
    :cond_49
    :goto_49
    :try_start_49
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_47

    goto :goto_1d

    .line 85
    :cond_4d
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-wide v0

    .line 63
    :goto_51
    :try_start_51
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_55

    goto :goto_59

    :catchall_55
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_59
    throw p1
.end method


# virtual methods
.method public getDownloadStatus(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;
    .registers 7

    .line 96
    invoke-static {}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;->builder()Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;->setDownloadId(J)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;

    move-result-object v0

    .line 97
    iget-object p0, p0, Lcom/android/server/net/ct/DownloadHelper;->mDownloadManager:Landroid/app/DownloadManager;

    new-instance v1, Landroid/app/DownloadManager$Query;

    invoke-direct {v1}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide p1, v2, v3

    invoke-virtual {v1, v2}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_4a

    .line 98
    :try_start_1f
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 99
    const-string p1, "status"

    .line 100
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    .line 99
    invoke-virtual {v0, p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;->setStatus(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;

    .line 101
    const-string p1, "reason"

    .line 102
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    .line 101
    invoke-virtual {v0, p1}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;->setReason(I)Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;
    :try_end_3f
    .catchall {:try_start_1f .. :try_end_3f} :catchall_40

    goto :goto_4a

    :catchall_40
    move-exception p1

    .line 97
    :try_start_41
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    goto :goto_49

    :catchall_45
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_49
    throw p1

    :cond_4a
    :goto_4a
    if-eqz p0, :cond_4f

    .line 104
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 105
    :cond_4f
    invoke-virtual {v0}, Lcom/android/server/net/ct/DownloadHelper$DownloadStatus$Builder;->build()Lcom/android/server/net/ct/DownloadHelper$DownloadStatus;

    move-result-object p0

    return-object p0
.end method

.method public getUri(J)Landroid/net/Uri;
    .registers 5

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 119
    :cond_8
    iget-object p0, p0, Lcom/android/server/net/ct/DownloadHelper;->mDownloadManager:Landroid/app/DownloadManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public startDownload(Ljava/lang/String;)J
    .registers 6

    .line 51
    invoke-direct {p0, p1}, Lcom/android/server/net/ct/DownloadHelper;->isUrlAlreadyScheduled(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_b

    return-wide v0

    .line 55
    :cond_b
    iget-object p0, p0, Lcom/android/server/net/ct/DownloadHelper;->mDownloadManager:Landroid/app/DownloadManager;

    new-instance v0, Landroid/app/DownloadManager$Request;

    .line 56
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    const/4 p1, 0x0

    .line 57
    invoke-virtual {v0, p1}, Landroid/app/DownloadManager$Request;->setAllowedOverRoaming(Z)Landroid/app/DownloadManager$Request;

    move-result-object p1

    const/4 v0, 0x2

    .line 58
    invoke-virtual {p1, v0}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    move-result-object p1

    const/4 v0, 0x1

    .line 59
    invoke-virtual {p1, v0}, Landroid/app/DownloadManager$Request;->setRequiresCharging(Z)Landroid/app/DownloadManager$Request;

    move-result-object p1

    .line 55
    invoke-virtual {p0, p1}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide p0

    return-wide p0
.end method
