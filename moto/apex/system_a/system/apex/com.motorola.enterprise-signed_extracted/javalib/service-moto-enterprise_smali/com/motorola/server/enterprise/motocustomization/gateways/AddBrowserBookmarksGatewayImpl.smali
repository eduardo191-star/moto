.class public Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;
.super Ljava/lang/Object;
.source "AddBrowserBookmarksGatewayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/AddBrowserBookmarksGateway;


# static fields
.field private static final AUTHORITY_URI:Landroid/net/Uri;

.field private static final CONTENT_URI:Landroid/net/Uri;

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 18
    const-string v0, "content://com.android.partnerbookmarks"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->AUTHORITY_URI:Landroid/net/Uri;

    .line 19
    const-string v1, "bookmarks"

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->CONTENT_URI:Landroid/net/Uri;

    .line 21
    const-class v0, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getContentResolver()Landroid/content/ContentResolver;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public execute(Landroid/os/Bundle;)V
    .registers 7

    .line 30
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 32
    :try_start_4
    invoke-direct {p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v2, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "add_bookmarks"

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4, p1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_10} :catch_16
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 36
    :goto_10
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_1f

    :catchall_14
    move-exception p0

    goto :goto_20

    :catch_16
    move-exception p0

    .line 34
    :try_start_17
    sget-object p1, Lcom/motorola/server/enterprise/motocustomization/gateways/AddBrowserBookmarksGatewayImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Failed to create bookmark: "

    invoke-static {p1, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_14

    goto :goto_10

    :goto_1f
    return-void

    .line 36
    :goto_20
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 37
    throw p0
.end method
