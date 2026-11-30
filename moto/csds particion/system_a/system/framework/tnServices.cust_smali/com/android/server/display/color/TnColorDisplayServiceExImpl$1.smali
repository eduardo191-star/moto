.class Lcom/android/server/display/color/TnColorDisplayServiceExImpl$1;
.super Landroid/database/ContentObserver;
.source "TnColorDisplayServiceExImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->initContentObserver(Landroid/content/Context;Lcom/android/server/display/color/DisplayTransformManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/color/TnColorDisplayServiceExImpl;


# direct methods
.method constructor <init>(Lcom/android/server/display/color/TnColorDisplayServiceExImpl;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/display/color/TnColorDisplayServiceExImpl;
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

    .line 74
    iput-object p1, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl$1;->this$0:Lcom/android/server/display/color/TnColorDisplayServiceExImpl;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 4
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 77
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 78
    iget-object v0, p0, Lcom/android/server/display/color/TnColorDisplayServiceExImpl$1;->this$0:Lcom/android/server/display/color/TnColorDisplayServiceExImpl;

    invoke-static {v0}, Lcom/android/server/display/color/TnColorDisplayServiceExImpl;->-$$Nest$mreadColorTemperatureFromDB(Lcom/android/server/display/color/TnColorDisplayServiceExImpl;)V

    .line 79
    return-void
.end method
