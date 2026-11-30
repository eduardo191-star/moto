.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AdvertiserMetrics"
.end annotation


# instance fields
.field public final mConflictAfterProbingCount:I

.field public final mConflictDuringProbingCount:I

.field public final mRepliedRequestsCount:I

.field public final mSentPacketCount:I


# direct methods
.method public constructor <init>(IIII)V
    .registers 5

    .line 881
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 882
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mRepliedRequestsCount:I

    .line 883
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mSentPacketCount:I

    .line 884
    iput p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mConflictDuringProbingCount:I

    .line 885
    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;->mConflictAfterProbingCount:I

    return-void
.end method
