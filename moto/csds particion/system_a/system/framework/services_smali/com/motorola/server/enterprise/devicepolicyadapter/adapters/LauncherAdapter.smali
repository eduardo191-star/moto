.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;
.super Ljava/lang/Object;
.source "LauncherAdapter.java"


# static fields
.field private static final AUTHORITY_GRID_CONTROL:Ljava/lang/String; = "com.motorola.launcher3.grid_control"

.field private static final AUTHORITY_MOTO_LAUNCHER:Ljava/lang/String; = "com.motorola.launcher3.settings"

.field static final DISABLE_HOME_SETTINGS_LAYOUT_CONFIG:Ljava/lang/String; = "disable_setting"

.field private static final GRID_CONTROL_CONTENT_URI:Landroid/net/Uri;

.field static final HOME_SCREEN_COLUMNS:Ljava/lang/String; = "columns"

.field static final HOME_SCREEN_ROWS:Ljava/lang/String; = "rows"

.field static final HOT_SEAT_CONTAINER:I = -0x65

.field static final KEY_CONTAINER:Ljava/lang/String; = "container"

.field private static final KEY_NAME:Ljava/lang/String; = "name"

.field static final METHOD_ADD_FOLDER:Ljava/lang/String; = "add_folder"

.field static final METHOD_CREATE_APP_SHORTCUT:Ljava/lang/String; = "create_shortcut"

.field static final METHOD_CREATE_URL_SHORTCUT:Ljava/lang/String; = "create_url_shortcut"

.field static final METHOD_CREATE_WIDGET:Ljava/lang/String; = "create_widget"

.field static final METHOD_DELETE_SHORTCUT:Ljava/lang/String; = "delete_shortcut"

.field static final METHOD_DELETE_WIDGET:Ljava/lang/String; = "delete_widget"

.field static final METHOD_FOLDER_ADD:Ljava/lang/String; = "folder_add"

.field static final METHOD_GET_SCREEN_ROWS_COLUMNS:Ljava/lang/String; = "get_home_screen_rows_columns"

.field static final METHOD_LOCK_HOME_LAYOUT:Ljava/lang/String; = "lock_home_layout"

.field static final METHOD_SET_PROFILE_TAB_NAMES:Ljava/lang/String; = "set_profile_names"

.field static final METHOD_UNLOCK_HOME_LAYOUT:Ljava/lang/String; = "unlock_home_layout"

.field private static final MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    nop

    .line 21
    const-string v0, "content://com.motorola.launcher3.settings/favorites"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    .line 22
    nop

    .line 23
    const-string v0, "content://com.motorola.launcher3.grid_control/default_grid"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->GRID_CONTROL_CONTENT_URI:Landroid/net/Uri;

    .line 22
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    .line 47
    return-void
.end method


# virtual methods
.method public addFolderToAppTray(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "folderBundle"    # Landroid/os/Bundle;

    .line 201
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v2, "add_folder"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 203
    return-void
.end method

.method public createAppShortcut(Ljava/lang/String;IIIZZI)V
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "cellX"    # I
    .param p3, "cellY"    # I
    .param p4, "screenIndex"    # I
    .param p5, "isHotSeat"    # Z
    .param p6, "replace"    # Z
    .param p7, "profileId"    # I

    .line 88
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 89
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "package_name"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string v1, "cellX"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 91
    const-string v1, "cellY"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 92
    const-string v1, "screen"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 93
    const-string v1, "shortcut_replace"

    invoke-virtual {v0, v1, p6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 94
    const-string v1, "profileId"

    invoke-virtual {v0, v1, p7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 95
    if-eqz p5, :cond_2c

    .line 96
    const-string v1, "container"

    const/16 v2, -0x65

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 98
    :cond_2c
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "create_shortcut"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 100
    return-void
.end method

.method public createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V
    .registers 13
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "cellX"    # I
    .param p4, "cellY"    # I
    .param p5, "screenIndex"    # I
    .param p6, "replace"    # Z
    .param p7, "profileId"    # I

    .line 115
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 116
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "url"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    const-string v1, "title"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const-string v1, "cellX"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 119
    const-string v1, "cellY"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 120
    const-string v1, "screen"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 121
    const-string v1, "shortcut_replace"

    invoke-virtual {v0, v1, p6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 122
    const-string v1, "profileId"

    invoke-virtual {v0, v1, p7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 124
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "create_url_shortcut"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 126
    return-void
.end method

.method public createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V
    .registers 12
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "cellX"    # I
    .param p3, "cellY"    # I
    .param p4, "screenIndex"    # I
    .param p5, "items"    # Ljava/lang/String;
    .param p6, "replace"    # Z

    .line 177
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 178
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "title"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string v1, "cellX"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 180
    const-string v1, "cellY"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 181
    const-string v1, "screen"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 182
    const-string v1, "folder_items"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    const-string v1, "shortcut_replace"

    invoke-virtual {v0, v1, p6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 185
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "folder_add"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 187
    return-void
.end method

.method public createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "cellX"    # I
    .param p4, "cellY"    # I
    .param p5, "spanX"    # I
    .param p6, "spanY"    # I
    .param p7, "screenIndex"    # I

    .line 152
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 153
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "package_name"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    const-string v1, "class_name"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    const-string v1, "cellX"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 156
    const-string v1, "cellY"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 157
    const-string v1, "spanX"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 158
    const-string v1, "spanY"

    invoke-virtual {v0, v1, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 159
    const-string v1, "screen"

    invoke-virtual {v0, v1, p7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 161
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "create_widget"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 163
    return-void
.end method

.method public deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "profileId"    # I

    .line 104
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 105
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "package_name"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const-string v1, "class_name"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    const-string v1, "profileId"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 109
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "delete_shortcut"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 111
    return-void
.end method

.method public deleteBookmarkShortcut(Ljava/lang/String;I)V
    .registers 8
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "profileId"    # I

    .line 129
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 130
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "url"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    const-string v1, "profileId"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 133
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "delete_shortcut"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 135
    return-void
.end method

.method public deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "profileId"    # I

    .line 166
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 167
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "package_name"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const-string v1, "profileId"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 169
    const-string v1, "class_name"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "delete_widget"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 173
    return-void
.end method

.method public getDefaultCell()I
    .registers 2

    .line 71
    const/4 v0, 0x0

    return v0
.end method

.method public getDefaultHotSeatIndex()I
    .registers 2

    .line 83
    const/4 v0, 0x0

    return v0
.end method

.method public getDefaultScreen()I
    .registers 2

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public getDefaultSpan()I
    .registers 2

    .line 67
    const/4 v0, 0x1

    return v0
.end method

.method public getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
    .registers 7

    .line 50
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v2, "get_home_screen_rows_columns"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 53
    .local v0, "bundleResult":Landroid/os/Bundle;
    if-nez v0, :cond_12

    return-object v3

    .line 55
    :cond_12
    const-string v1, "columns"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    .line 56
    .local v2, "isColumnsFieldPresent":Z
    const-string v4, "rows"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    .line 58
    .local v5, "isRowsFieldPresent":Z
    if-eqz v2, :cond_22

    if-nez v5, :cond_23

    :cond_22
    goto :goto_31

    .line 60
    :cond_23
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 61
    .local v3, "rows":I
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 63
    .local v1, "columns":I
    new-instance v4, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    invoke-direct {v4, v3, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;-><init>(II)V

    return-object v4

    .line 58
    .end local v1    # "columns":I
    .end local v3    # "rows":I
    :goto_31
    return-object v3
.end method

.method public getInvalidCell()I
    .registers 2

    .line 75
    const/4 v0, -0x1

    return v0
.end method

.method public setGridLayout(Ljava/lang/String;)V
    .registers 6
    .param p1, "gridName"    # Ljava/lang/String;

    .line 195
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 196
    .local v0, "values":Landroid/content/ContentValues;
    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->GRID_CONTROL_CONTENT_URI:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 198
    return-void
.end method

.method public setHomeScreenLock(Z)V
    .registers 7
    .param p1, "state"    # Z

    .line 138
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 139
    .local v0, "extras":Landroid/os/Bundle;
    const-string v1, "disable_setting"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 141
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_1c

    .line 142
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v3, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v4, "lock_home_layout"

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    goto :goto_29

    .line 145
    :cond_1c
    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v3, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v4, "unlock_home_layout"

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 148
    :goto_29
    return-void
.end method

.method public setProfileTabNames(Landroid/os/Bundle;)V
    .registers 6
    .param p1, "profileTabNames"    # Landroid/os/Bundle;

    .line 190
    iget-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/LauncherAdapter;->MOTO_LAUNCHER3_CONTENT_URI:Landroid/net/Uri;

    const-string v2, "set_profile_names"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 192
    return-void
.end method
