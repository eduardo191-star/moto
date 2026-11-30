.class public final Landroid/ranging/DataNotificationConfig$Builder;
.super Ljava/lang/Object;
.source "DataNotificationConfig.java"


# instance fields
.field private mNotificationConfigType:I

.field private mProximityFarCm:I

.field private mProximityNearCm:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmNotificationConfigType(Landroid/ranging/DataNotificationConfig$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/DataNotificationConfig$Builder;->mNotificationConfigType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmProximityFarCm(Landroid/ranging/DataNotificationConfig$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/DataNotificationConfig$Builder;->mProximityFarCm:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmProximityNearCm(Landroid/ranging/DataNotificationConfig$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/DataNotificationConfig$Builder;->mProximityNearCm:I

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 143
    iput v0, p0, Landroid/ranging/DataNotificationConfig$Builder;->mNotificationConfigType:I

    const/4 v0, 0x0

    .line 145
    iput v0, p0, Landroid/ranging/DataNotificationConfig$Builder;->mProximityNearCm:I

    const/16 v0, 0x4e20

    .line 146
    iput v0, p0, Landroid/ranging/DataNotificationConfig$Builder;->mProximityFarCm:I

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/DataNotificationConfig;
    .registers 3

    .line 195
    new-instance v0, Landroid/ranging/DataNotificationConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/DataNotificationConfig;-><init>(Landroid/ranging/DataNotificationConfig$Builder;Landroid/ranging/DataNotificationConfig-IA;)V

    return-object v0
.end method

.method public setNotificationConfigType(I)Landroid/ranging/DataNotificationConfig$Builder;
    .registers 2

    .line 157
    iput p1, p0, Landroid/ranging/DataNotificationConfig$Builder;->mNotificationConfigType:I

    return-object p0
.end method
