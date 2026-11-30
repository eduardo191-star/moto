.class Lcom/android/server/wifi/AfcManager$1;
.super Ljava/lang/Object;
.source "AfcManager.java"

# interfaces
.implements Landroid/location/LocationListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/AfcManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/AfcManager;)V
    .registers 2

    .line 80
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager$1;->this$0:Lcom/android/server/wifi/AfcManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 3

    .line 83
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager$1;->this$0:Lcom/android/server/wifi/AfcManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/AfcManager;->onLocationChange(Landroid/location/Location;Z)V

    return-void
.end method
