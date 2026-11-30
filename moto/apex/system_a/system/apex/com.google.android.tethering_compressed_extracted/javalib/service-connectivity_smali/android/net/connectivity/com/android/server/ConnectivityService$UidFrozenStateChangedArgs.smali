.class final Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UidFrozenStateChangedArgs"
.end annotation


# instance fields
.field final mFrozenStates:[I

.field final mUids:[I


# direct methods
.method constructor <init>([I[I)V
    .registers 3

    .line 3835
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3836
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;->mUids:[I

    .line 3837
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;->mFrozenStates:[I

    return-void
.end method
