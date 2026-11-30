.class public Lcom/mediatek/location/MtkLocationExt$LocationManagerService;
.super Ljava/lang/Object;
.source "MtkLocationExt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/location/MtkLocationExt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LocationManagerService"
.end annotation


# instance fields
.field private final blacklist mContext:Landroid/content/Context;


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    const-string v0, "MtkLocationExt"

    const-string v1, "MtkLocationExt LocationManagerService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    iput-object p1, p0, Lcom/mediatek/location/MtkLocationExt$LocationManagerService;->mContext:Landroid/content/Context;

    .line 278
    return-void
.end method


# virtual methods
.method public blacklist showNlpNotInstalledToast(Ljava/lang/String;)V
    .registers 6
    .param p1, "provider"    # Ljava/lang/String;

    .line 282
    const-string v0, "MtkLocationExt"

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "showNlpNotInstalledToast provider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    const-string v1, "network"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 284
    iget-object v1, p0, Lcom/mediatek/location/MtkLocationExt$LocationManagerService;->mContext:Landroid/content/Context;

    const-string v2, "No Network Location Provider is installed!NLP is necessary for network location fixes."

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 287
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2c} :catch_2d

    .line 291
    :cond_2c
    goto :goto_33

    .line 289
    :catch_2d
    move-exception v1

    .line 290
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "Failed to show toast "

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 292
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_33
    return-void
.end method
