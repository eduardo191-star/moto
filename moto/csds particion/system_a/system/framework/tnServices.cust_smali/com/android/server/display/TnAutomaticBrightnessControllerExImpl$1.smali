.class Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$1;
.super Ljava/lang/Object;
.source "TnAutomaticBrightnessControllerExImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;


# direct methods
.method constructor <init>(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$1;->this$0:Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 75
    iget-object v0, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$1;->this$0:Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;

    iget-object v1, p0, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl$1;->this$0:Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;

    invoke-static {v1}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->-$$Nest$fgetmHbmValue(Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/display/TnAutomaticBrightnessControllerExImpl;->switchHBM(Ljava/lang/String;)V

    .line 76
    return-void
.end method
