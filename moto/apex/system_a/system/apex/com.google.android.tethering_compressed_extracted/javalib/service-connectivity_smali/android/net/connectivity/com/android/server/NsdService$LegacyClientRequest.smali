.class Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;
.super Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LegacyClientRequest"
.end annotation


# instance fields
.field private final mRequestCode:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmRequestCode(Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;->mRequestCode:I

    return p0
.end method

.method private constructor <init>(IIJ)V
    .registers 11

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p3

    .line 3492
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;-><init>(IJZLandroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 3493
    iput p2, v0, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;->mRequestCode:I

    return-void
.end method

.method synthetic constructor <init>(IIJLandroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;-><init>(IIJ)V

    return-void
.end method


# virtual methods
.method protected getRequestDescriptor()Ljava/lang/String;
    .registers 3

    .line 3499
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Legacy ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/server/NsdService$LegacyClientRequest;->mRequestCode:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected usingLocalNetworkPermission()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method
