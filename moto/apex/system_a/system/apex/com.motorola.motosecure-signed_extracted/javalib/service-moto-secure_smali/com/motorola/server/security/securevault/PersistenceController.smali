.class public Lcom/motorola/server/security/securevault/PersistenceController;
.super Ljava/lang/Object;
.source "PersistenceController.java"


# static fields
.field private static final KEY_FEATURES_BOOL_TYPE:Ljava/util/List;

.field private static final KEY_FEATURES_CHECKIN:Landroid/util/SparseArray;

.field private static final KEY_FEATURES_INT_TYPE:Ljava/util/List;

.field private static final KEY_FEATURES_STRING_TYPE:Ljava/util/List;

.field private static final KEY_LONG_FEATURES_CHECKIN:Ljava/util/List;

.field private static final KEY_POLICIES:Landroid/util/SparseArray;

.field private static final LOG_TAG:Ljava/lang/String; = "PersistenceController"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 53
    new-instance v0, Lcom/motorola/server/security/securevault/PersistenceController$1;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/PersistenceController$1;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    .line 102
    new-instance v0, Lcom/motorola/server/security/securevault/PersistenceController$2;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/PersistenceController$2;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_CHECKIN:Landroid/util/SparseArray;

    .line 115
    new-instance v0, Lcom/motorola/server/security/securevault/PersistenceController$3;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/PersistenceController$3;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_BOOL_TYPE:Ljava/util/List;

    .line 124
    new-instance v0, Lcom/motorola/server/security/securevault/PersistenceController$4;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/PersistenceController$4;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_INT_TYPE:Ljava/util/List;

    .line 134
    new-instance v0, Lcom/motorola/server/security/securevault/PersistenceController$5;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/PersistenceController$5;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_STRING_TYPE:Ljava/util/List;

    .line 144
    new-instance v0, Lcom/motorola/server/security/securevault/PersistenceController$6;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/PersistenceController$6;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_LONG_FEATURES_CHECKIN:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getCurrentLabel()Ljava/lang/String;
    .registers 5

    const/4 v0, 0x1

    .line 339
    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 341
    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_f

    return-object v2

    .line 345
    :cond_f
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 346
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 347
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2d

    .line 348
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_2d

    :cond_2b
    move-object v2, p0

    nop

    :cond_2d
    :goto_2d
    return-object v2
.end method

.method private putInt(II)Z
    .registers 4

    .line 180
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private putLong(IJ)Z
    .registers 5

    .line 184
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1, p2, p3}, Lcom/motorola/android/provider/MotorolaSettings$Global;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z

    move-result p0

    return p0
.end method

.method private putString(ILjava/lang/String;)Z
    .registers 4

    .line 176
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/motorola/android/provider/MotorolaSettings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method getBoolean(I)Z
    .registers 2

    .line 256
    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_8

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method getCheckinInt(I)I
    .registers 4

    .line 213
    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_CHECKIN:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2c

    .line 217
    :try_start_a
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_14
    .catch Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException; {:try_start_a .. :try_end_14} :catch_15

    return p0

    .line 219
    :catch_15
    sget-object p0, Lcom/motorola/server/security/securevault/PersistenceController;->LOG_TAG:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SettingNotFoundException: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_42

    .line 222
    :cond_2c
    sget-object p0, Lcom/motorola/server/security/securevault/PersistenceController;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid key: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_42
    const/4 p0, 0x0

    return p0
.end method

.method public getCheckinLong(I)J
    .registers 4

    .line 241
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_LONG_FEATURES_CHECKIN:Ljava/util/List;

    .line 242
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 241
    invoke-static {p0, v0}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;)J

    move-result-wide p0
    :try_end_12
    .catch Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException; {:try_start_0 .. :try_end_12} :catch_13

    return-wide p0

    .line 244
    :catch_13
    sget-object p0, Lcom/motorola/server/security/securevault/PersistenceController;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SettingNotFoundException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_LONG_FEATURES_CHECKIN:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method getCheckinValues()Landroid/os/Bundle;
    .registers 8

    .line 267
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 269
    :goto_7
    sget-object v3, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_CHECKIN:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v2, v4, :cond_23

    .line 270
    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 271
    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 272
    invoke-virtual {p0, v4}, Lcom/motorola/server/security/securevault/PersistenceController;->getCheckinInt(I)I

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 275
    :cond_23
    :goto_23
    sget-object v2, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_LONG_FEATURES_CHECKIN:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_3e

    .line 276
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getCheckinLong(I)J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_3e
    return-object v0
.end method

.method getInt(I)I
    .registers 4

    .line 194
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_12
    .catch Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException; {:try_start_0 .. :try_end_12} :catch_13

    return p0

    .line 196
    :catch_13
    sget-object p0, Lcom/motorola/server/security/securevault/PersistenceController;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SettingNotFoundException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method getLong(I)J
    .registers 4

    .line 204
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getLong(Landroid/content/ContentResolver;Ljava/lang/String;)J

    move-result-wide p0
    :try_end_12
    .catch Lcom/motorola/android/provider/MotorolaSettings$SettingNotFoundException; {:try_start_0 .. :try_end_12} :catch_13

    return-wide p0

    .line 206
    :catch_13
    sget-object p0, Lcom/motorola/server/security/securevault/PersistenceController;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SettingNotFoundException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method getPreferenceValues()Landroid/os/Bundle;
    .registers 6

    .line 307
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 309
    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_INT_TYPE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 310
    sget-object v3, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v2

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_b

    .line 312
    :cond_2b
    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_BOOL_TYPE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 313
    sget-object v3, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/motorola/server/security/securevault/PersistenceController;->getBoolean(I)Z

    move-result v2

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_31

    .line 315
    :cond_51
    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_STRING_TYPE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_57
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_7a

    .line 317
    sget-object v3, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_57

    .line 320
    :cond_7a
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/PersistenceController;->getCurrentLabel()Ljava/lang/String;

    move-result-object v3

    .line 321
    sget-object v4, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v3, :cond_89

    goto :goto_8b

    .line 322
    :cond_89
    const-string v3, "0"

    .line 321
    :goto_8b
    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_57

    :cond_8f
    return-object v0
.end method

.method getString(I)Ljava/lang/String;
    .registers 3

    .line 188
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_15

    goto :goto_17

    .line 189
    :cond_15
    const-string p0, "0"

    :goto_17
    return-object p0
.end method

.method put(II)Z
    .registers 3

    .line 164
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/PersistenceController;->putInt(II)Z

    move-result p0

    return p0
.end method

.method put(IJ)Z
    .registers 4

    .line 168
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/PersistenceController;->putLong(IJ)Z

    move-result p0

    return p0
.end method

.method put(ILjava/lang/String;)Z
    .registers 3

    .line 160
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/PersistenceController;->putString(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method put(IZ)Z
    .registers 3

    .line 172
    invoke-virtual {p0, p1, p2}, Lcom/motorola/server/security/securevault/PersistenceController;->put(II)Z

    move-result p0

    return p0
.end method

.method public putCheckinInt(II)Z
    .registers 4

    .line 229
    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_CHECKIN:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_15

    .line 232
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v0, p2}, Lcom/motorola/android/provider/MotorolaSettings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0

    return p0

    .line 234
    :cond_15
    sget-object p0, Lcom/motorola/server/security/securevault/PersistenceController;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid key: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public putCheckinLong(IJ)Z
    .registers 5

    .line 251
    iget-object p0, p0, Lcom/motorola/server/security/securevault/PersistenceController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_LONG_FEATURES_CHECKIN:Ljava/util/List;

    .line 252
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 251
    invoke-static {p0, p1, p2, p3}, Lcom/motorola/android/provider/MotorolaSettings$Global;->putLong(Landroid/content/ContentResolver;Ljava/lang/String;J)Z

    move-result p0

    return p0
.end method

.method public registerEventToCheckinAnalytics(I)V
    .registers 3

    .line 156
    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->getCheckinInt(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->putCheckinInt(II)Z

    return-void
.end method

.method resetCheckinValuesToDefault()V
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 283
    :goto_2
    sget-object v2, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_FEATURES_CHECKIN:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_14

    .line 284
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p0, v2, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->putCheckinInt(II)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_14
    const/4 v0, 0x1

    .line 287
    :goto_15
    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_LONG_FEATURES_CHECKIN:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_25

    const-wide/16 v1, 0x0

    .line 288
    invoke-virtual {p0, v0, v1, v2}, Lcom/motorola/server/security/securevault/PersistenceController;->putCheckinLong(IJ)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_25
    return-void
.end method

.method resetToDefaults()V
    .registers 4

    const/4 v0, 0x0

    .line 260
    :goto_1
    sget-object v1, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_15

    .line 261
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 262
    const-string v2, "0"

    invoke-virtual {p0, v1, v2}, Lcom/motorola/server/security/securevault/PersistenceController;->put(ILjava/lang/String;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_15
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 295
    const-string v0, "Policies: "

    const/4 v1, 0x0

    :goto_3
    sget-object v2, Lcom/motorola/server/security/securevault/PersistenceController;->KEY_POLICIES:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_39

    .line 296
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "["

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_39
    return-object v0
.end method
