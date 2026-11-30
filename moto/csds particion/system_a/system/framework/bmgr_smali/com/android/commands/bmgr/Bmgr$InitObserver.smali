.class Lcom/android/commands/bmgr/Bmgr$InitObserver;
.super Lcom/android/commands/bmgr/Bmgr$Observer;
.source "Bmgr.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/commands/bmgr/Bmgr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "InitObserver"
.end annotation


# instance fields
.field public result:I

.field final synthetic this$0:Lcom/android/commands/bmgr/Bmgr;


# direct methods
.method constructor <init>(Lcom/android/commands/bmgr/Bmgr;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/commands/bmgr/Bmgr;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 653
    iput-object p1, p0, Lcom/android/commands/bmgr/Bmgr$InitObserver;->this$0:Lcom/android/commands/bmgr/Bmgr;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/commands/bmgr/Bmgr$Observer;-><init>(Lcom/android/commands/bmgr/Bmgr$Observer-IA;)V

    .line 654
    const/16 v0, -0x3e8

    iput v0, p0, Lcom/android/commands/bmgr/Bmgr$InitObserver;->result:I

    return-void
.end method


# virtual methods
.method public backupFinished(I)V
    .registers 2
    .param p1, "status"    # I

    .line 658
    invoke-super {p0, p1}, Lcom/android/commands/bmgr/Bmgr$Observer;->backupFinished(I)V

    .line 659
    iput p1, p0, Lcom/android/commands/bmgr/Bmgr$InitObserver;->result:I

    .line 660
    return-void
.end method
