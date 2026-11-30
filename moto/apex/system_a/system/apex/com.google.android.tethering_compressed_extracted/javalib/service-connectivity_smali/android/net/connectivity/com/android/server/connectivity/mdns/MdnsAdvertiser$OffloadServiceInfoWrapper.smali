.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OffloadServiceInfoWrapper"
.end annotation


# instance fields
.field public final mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

.field public final mServiceId:I


# direct methods
.method public constructor <init>(ILandroid/net/nsd/OffloadServiceInfo;)V
    .registers 3

    .line 708
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 709
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

    .line 710
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mServiceId:I

    return-void
.end method
