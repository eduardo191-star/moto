.class Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;
.super Landroid/view/OrientationEventListener;
.source "TnGestureLauncherServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/gesture/TnGestureLauncherServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlbumOrientationEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;


# direct methods
.method public constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/content/Context;)V
    .registers 3
    .param p2, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 706
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    .line 707
    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    .line 708
    return-void
.end method

.method public constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/content/Context;I)V
    .registers 4
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "rate"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 710
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    .line 711
    invoke-direct {p0, p2, p3}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;I)V

    .line 712
    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .registers 6
    .param p1, "orientation"    # I

    .line 716
    const/4 v0, -0x1

    if-ne p1, v0, :cond_4

    .line 717
    return-void

    .line 719
    :cond_4
    div-int/lit8 v0, p1, 0x5a

    mul-int/lit8 v0, v0, 0x5a

    rem-int/lit16 v0, v0, 0x168

    .line 721
    .local v0, "newOrientation":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "orientation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; newOrientation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnGestureLauncherServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmOrientationEarliest(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v1

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmOrientationEarlier(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v3

    if-ne v1, v3, :cond_5d

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmOrientationEarliest(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v1

    if-ne v1, v0, :cond_5d

    .line 725
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "change mOrientation"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1, v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmOrientation(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V

    .line 729
    :cond_5d
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmOrientationEarlier(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmOrientationEarliest(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V

    .line 730
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$AlbumOrientationEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1, v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmOrientationEarlier(Lcom/android/server/gesture/TnGestureLauncherServiceEx;I)V

    .line 731
    return-void
.end method
