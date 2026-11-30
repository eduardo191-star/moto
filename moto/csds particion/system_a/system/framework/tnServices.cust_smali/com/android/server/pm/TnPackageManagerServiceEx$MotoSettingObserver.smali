.class Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;
.super Landroid/database/ContentObserver;
.source "TnPackageManagerServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/pm/TnPackageManagerServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MotoSettingObserver"
.end annotation


# instance fields
.field private final BUSINESS_EDITION_FLAG:Landroid/net/Uri;

.field private mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;


# direct methods
.method public constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/content/Context;)V
    .registers 3
    .param p2, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 510
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    .line 511
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 507
    const-string p1, "content://com.motorola.android.providers.settings/global/enterprise_edition"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->BUSINESS_EDITION_FLAG:Landroid/net/Uri;

    .line 512
    iput-object p2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->mContext:Landroid/content/Context;

    .line 513
    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 6
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 525
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 527
    :try_start_3
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->BUSINESS_EDITION_FLAG:Landroid/net/Uri;

    invoke-virtual {v0, p2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 528
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enterprise_edition"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/motorola/android/provider/MotorolaSettings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 530
    .local v0, "busnessEditionFlag":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_26

    .line 531
    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$mgetInstalledDisableAppsForBusinessEdition(Lcom/android/server/pm/TnPackageManagerServiceEx;)Ljava/util/Set;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$mforceDisablePackages(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/util/Set;)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_26} :catch_27

    .line 536
    .end local v0    # "busnessEditionFlag":I
    :cond_26
    goto :goto_2b

    .line 534
    :catch_27
    move-exception v0

    .line 535
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 537
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2b
    return-void
.end method

.method public register(Landroid/content/ContentResolver;)V
    .registers 4
    .param p1, "cr"    # Landroid/content/ContentResolver;

    .line 516
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$MotoSettingObserver;->BUSINESS_EDITION_FLAG:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 517
    return-void
.end method

.method public unregister(Landroid/content/ContentResolver;)V
    .registers 2
    .param p1, "cr"    # Landroid/content/ContentResolver;

    .line 520
    invoke-virtual {p1, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 521
    return-void
.end method
