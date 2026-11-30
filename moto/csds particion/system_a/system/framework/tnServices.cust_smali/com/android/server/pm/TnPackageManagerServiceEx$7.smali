.class Lcom/android/server/pm/TnPackageManagerServiceEx$7;
.super Ljava/lang/Thread;
.source "TnPackageManagerServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/pm/TnPackageManagerServiceEx;->enablePackagesRRO(Ljava/lang/String;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

.field final synthetic val$expectedCarrier:Ljava/lang/String;

.field final synthetic val$overlayPackageNames:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/pm/TnPackageManagerServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1448
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    iput-object p2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->val$expectedCarrier:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->val$overlayPackageNames:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method private waitOverlayEnabled(Ljava/lang/String;)Z
    .registers 8
    .param p1, "overlayPackageName"    # Ljava/lang/String;

    .line 1466
    const/4 v0, 0x0

    .line 1467
    .local v0, "curWait":I
    const/16 v1, 0x28

    .line 1469
    .local v1, "maxWait":I
    :cond_3
    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v2, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$menableOverlay(Lcom/android/server/pm/TnPackageManagerServiceEx;Ljava/lang/String;)Z

    move-result v2

    const-string v3, "TnPackageManagerServiceEx"

    if-eqz v2, :cond_2f

    .line 1470
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAI Home - wait "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Overlay enabled: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1471
    const/4 v2, 0x1

    return v2

    .line 1474
    :cond_2f
    const-wide/16 v4, 0x1f4

    :try_start_31
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_34
    .catch Ljava/lang/InterruptedException; {:try_start_31 .. :try_end_34} :catch_35

    .line 1477
    goto :goto_36

    .line 1475
    :catch_35
    move-exception v2

    .line 1478
    :goto_36
    add-int/lit8 v0, v0, 0x1

    .line 1479
    const/16 v2, 0x28

    if-lt v0, v2, :cond_3

    .line 1481
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAI Home - Failed to enable overlay package: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1482
    const/4 v2, 0x0

    return v2
.end method

.method private waitPackageReady(Ljava/lang/String;)Z
    .registers 8
    .param p1, "overlayPackageName"    # Ljava/lang/String;

    .line 1486
    const/4 v0, 0x0

    .line 1487
    .local v0, "curWait":I
    const/16 v1, 0x14

    .line 1489
    .local v1, "maxWait":I
    :cond_3
    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/pm/TnPackageManagerServiceEx;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$smisOverlayPackageAvailable(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    const-string v3, "TnPackageManagerServiceEx"

    if-eqz v2, :cond_33

    .line 1490
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAI Home - wait "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Overlay package installed: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    const/4 v2, 0x1

    return v2

    .line 1494
    :cond_33
    const-wide/16 v4, 0x190

    :try_start_35
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_38
    .catch Ljava/lang/InterruptedException; {:try_start_35 .. :try_end_38} :catch_39

    .line 1497
    goto :goto_3a

    .line 1495
    :catch_39
    move-exception v2

    .line 1498
    :goto_3a
    add-int/lit8 v0, v0, 0x1

    .line 1499
    const/16 v2, 0x14

    if-lt v0, v2, :cond_3

    .line 1501
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PAI Home - Failed to install overlay package: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1502
    const/4 v2, 0x0

    return v2
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 1451
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->val$expectedCarrier:Ljava/lang/String;

    const-string v1, "TnPackageManagerServiceEx"

    if-eqz v0, :cond_2c

    .line 1452
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PAI Home - enablePackageRRO -- carrier: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$smgetPropCarrier()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", expected: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->val$expectedCarrier:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1454
    :cond_2c
    iget-object v0, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->val$overlayPackageNames:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_30
    if-ge v3, v2, :cond_7a

    aget-object v4, v0, v3

    .line 1455
    .local v4, "packageName":Ljava/lang/String;
    invoke-direct {p0, v4}, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->waitPackageReady(Ljava/lang/String;)Z

    move-result v5

    const-string v6, "\'."

    if-nez v5, :cond_57

    .line 1456
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PAI Home - Please check why package NOT ready \'"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1457
    goto :goto_77

    .line 1459
    :cond_57
    invoke-direct {p0, v4}, Lcom/android/server/pm/TnPackageManagerServiceEx$7;->waitOverlayEnabled(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_77

    .line 1460
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PAI Home - Please check why overlay NOT enabled \'"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1454
    .end local v4    # "packageName":Ljava/lang/String;
    :cond_77
    :goto_77
    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    .line 1463
    :cond_7a
    return-void
.end method
