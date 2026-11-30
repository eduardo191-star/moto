.class Lcom/android/server/wm/ActivityTaskManagerService$3;
.super Ljava/lang/Object;
.source "ActivityTaskManagerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/wm/ActivityTaskManagerService;->updateRefreshRateAuto(Landroid/content/ContentResolver;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/wm/ActivityTaskManagerService;

.field final synthetic val$contentResolver:Landroid/content/ContentResolver;

.field final synthetic val$curPackage:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/wm/ActivityTaskManagerService;Landroid/content/ContentResolver;Ljava/lang/String;)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/wm/ActivityTaskManagerService;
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5130
    iput-object p1, p0, Lcom/android/server/wm/ActivityTaskManagerService$3;->this$0:Lcom/android/server/wm/ActivityTaskManagerService;

    iput-object p2, p0, Lcom/android/server/wm/ActivityTaskManagerService$3;->val$contentResolver:Landroid/content/ContentResolver;

    iput-object p3, p0, Lcom/android/server/wm/ActivityTaskManagerService$3;->val$curPackage:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 5133
    iget-object v0, p0, Lcom/android/server/wm/ActivityTaskManagerService$3;->this$0:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, p0, Lcom/android/server/wm/ActivityTaskManagerService$3;->val$contentResolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/android/server/wm/ActivityTaskManagerService$3;->val$curPackage:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wm/ActivityTaskManagerService;->-$$Nest$mupdatePackageRefreshRate(Lcom/android/server/wm/ActivityTaskManagerService;Landroid/content/ContentResolver;Ljava/lang/String;Z)V

    .line 5134
    return-void
.end method
