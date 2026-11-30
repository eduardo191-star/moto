.class final Landroid/net/connectivity/android/stats/connectivity/NsdEventType$NsdEventTypeVerifier;
.super Ljava/lang/Object;
.source "NsdEventType.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/stats/connectivity/NsdEventType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NsdEventTypeVerifier"
.end annotation


# static fields
.field static final INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 105
    new-instance v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType$NsdEventTypeVerifier;

    invoke-direct {v0}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType$NsdEventTypeVerifier;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/stats/connectivity/NsdEventType$NsdEventTypeVerifier;->INSTANCE:Landroid/net/connectivity/com/google/protobuf/Internal$EnumVerifier;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isInRange(I)Z
    .registers 2

    .line 108
    invoke-static {p1}, Landroid/net/connectivity/android/stats/connectivity/NsdEventType;->forNumber(I)Landroid/net/connectivity/android/stats/connectivity/NsdEventType;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
