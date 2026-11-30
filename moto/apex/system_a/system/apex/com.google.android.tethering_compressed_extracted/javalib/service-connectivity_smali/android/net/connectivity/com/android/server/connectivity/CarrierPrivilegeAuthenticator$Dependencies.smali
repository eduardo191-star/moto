.class public Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$Dependencies;
.super Ljava/lang/Object;
.source "CarrierPrivilegeAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public makeHandlerThread()Landroid/os/HandlerThread;
    .registers 2

    .line 153
    new-instance p0, Landroid/os/HandlerThread;

    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-object p0
.end method
