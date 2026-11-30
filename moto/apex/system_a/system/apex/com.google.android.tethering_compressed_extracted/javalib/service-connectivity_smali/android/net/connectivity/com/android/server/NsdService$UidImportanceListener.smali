.class Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;
.super Ljava/lang/Object;
.source "NsdService.java"

# interfaces
.implements Landroid/app/ActivityManager$OnUidImportanceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UidImportanceListener"
.end annotation


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method public static synthetic $r8$lambda$Woajdg7IlNp5HuyxNXskT0SzxSY(Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;->lambda$onUidImportance$0(II)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/os/Handler;)V
    .registers 3

    .line 725
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 726
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;-><init>(Landroid/net/connectivity/com/android/server/NsdService;Landroid/os/Handler;)V

    return-void
.end method

.method private synthetic lambda$onUidImportance$0(II)V
    .registers 3

    .line 731
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$mhandleUidImportanceChanged(Landroid/net/connectivity/com/android/server/NsdService;II)V

    return-void
.end method


# virtual methods
.method public onUidImportance(II)V
    .registers 5

    .line 731
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/NsdService$UidImportanceListener;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
