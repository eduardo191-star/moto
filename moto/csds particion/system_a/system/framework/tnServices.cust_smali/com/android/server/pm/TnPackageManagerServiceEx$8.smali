.class Lcom/android/server/pm/TnPackageManagerServiceEx$8;
.super Landroid/database/ContentObserver;
.source "TnPackageManagerServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/pm/TnPackageManagerServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/pm/TnPackageManagerServiceEx;
    .param p2, "arg0"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1643
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 12
    .param p1, "selfChange"    # Z

    .line 1646
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 1647
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mFirstBootObserverUserSetupComplete.USER_SETUP_COMPLETE--->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v1

    .line 1648
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1647
    const-string v2, "user_setup_complete"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnPackageManagerServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1649
    const-string v0, "onChange start"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1650
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_d4

    .line 1651
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v2

    const-string v4, "appops"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AppOpsManager;

    invoke-static {v0, v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fputmAppOpsManager(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/app/AppOpsManager;)V

    .line 1652
    const-string v0, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-static {v0}, Landroid/app/AppOpsManager;->permissionToOpCode(Ljava/lang/String;)I

    move-result v0

    .line 1653
    .local v0, "opCode":I
    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 1655
    .local v2, "pm":Landroid/content/pm/PackageManager;
    :try_start_65
    const-string v4, "com.motorola.demo"

    invoke-virtual {v2, v4, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 1656
    .local v4, "pkgInfo":Landroid/content/pm/PackageInfo;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "pkgInfo = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1657
    if-eqz v4, :cond_bc

    .line 1658
    iget-object v5, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 1659
    .local v5, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "applicationInfo = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1660
    if-nez v5, :cond_a3

    .line 1661
    const-string v3, "Demo apk not exist!!"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1662
    return-void

    .line 1664
    :cond_a3
    const-string v6, "demomode onChange if true"

    invoke-static {v1, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1665
    iget-object v6, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v6}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmAppOpsManager(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/app/AppOpsManager;

    move-result-object v6

    iget v7, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v8, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/16 v9, 0x18

    invoke-virtual {v6, v9, v7, v8, v3}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    .line 1666
    const-string v3, "demomode onChange if true write sucess"

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_bc
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_65 .. :try_end_bc} :catch_bd

    .line 1670
    .end local v4    # "pkgInfo":Landroid/content/pm/PackageInfo;
    .end local v5    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    :cond_bc
    goto :goto_d4

    .line 1668
    :catch_bd
    move-exception v3

    .line 1669
    .local v3, "pkgNotFound":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setDemoModePermission error = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1672
    .end local v0    # "opCode":I
    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    .end local v3    # "pkgNotFound":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_d4
    :goto_d4
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$8;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 1673
    return-void
.end method
