.class Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "LaunchDataCheckinHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/wm/LaunchDataCheckinHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LaunchDbHelper"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 348
    const/4 v0, 0x0

    const/4 v1, 0x7

    const-string v2, "/data/system/launch_data.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 349
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 5
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 353
    :try_start_0
    const-string v0, "CREATE TABLE launch_info (id INTEGER PRIMARY KEY AUTOINCREMENT, package TEXT, time INTEGER, type TEXT, duration INTEGER)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 357
    const-string v0, "CREATE INDEX idx_package_type ON launch_info(package, type)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 358
    const-string v0, "CREATE INDEX idx_time ON launch_info(time)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    .line 361
    goto :goto_18

    .line 359
    :catch_10
    move-exception v0

    .line 360
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "LaunchDataCheckinHandler"

    const-string v2, "Error creating DB"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 362
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_18
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 5
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldV"    # I
    .param p3, "newV"    # I

    .line 367
    const/4 v0, 0x7

    if-ge p2, v0, :cond_10

    .line 368
    const-string v0, "DROP INDEX IF EXISTS idx_package_type"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 369
    const-string v0, "DROP INDEX IF EXISTS idx_time"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 370
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LaunchDataCheckinHandler$LaunchDbHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 372
    :cond_10
    return-void
.end method
