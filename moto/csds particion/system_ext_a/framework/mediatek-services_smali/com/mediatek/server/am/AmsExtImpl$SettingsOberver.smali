.class Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;
.super Landroid/database/ContentObserver;
.source "AmsExtImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/am/AmsExtImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsOberver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/am/AmsExtImpl;


# direct methods
.method public constructor <init>(Lcom/mediatek/server/am/AmsExtImpl;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 336
    iput-object p1, p0, Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;->this$0:Lcom/mediatek/server/am/AmsExtImpl;

    .line 337
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 338
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3
    .param p1, "selfChange"    # Z

    .line 342
    iget-object v0, p0, Lcom/mediatek/server/am/AmsExtImpl$SettingsOberver;->this$0:Lcom/mediatek/server/am/AmsExtImpl;

    invoke-static {v0}, Lcom/mediatek/server/am/AmsExtImpl;->-$$Nest$monNotifyAnimationStatus(Lcom/mediatek/server/am/AmsExtImpl;)V

    .line 343
    return-void
.end method
