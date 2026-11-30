.class Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$4;
.super Landroid/database/ContentObserver;
.source "TnAutomaticBrightnessControllerExImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;-><init>(Landroid/content/Context;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;


# direct methods
.method constructor <init>(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;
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

    .line 122
    iput-object p1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$4;->this$0:Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 4
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 125
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 126
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$4;->this$0:Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;

    invoke-static {v0}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->-$$Nest$mpreUpdateExtraBriStatus(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)V

    .line 127
    return-void
.end method
