.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/NameConflictException;
.super Ljava/lang/Exception;
.source "NameConflictException.java"


# instance fields
.field public final conflictingServiceId:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 28
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/NameConflictException;->conflictingServiceId:I

    return-void
.end method
