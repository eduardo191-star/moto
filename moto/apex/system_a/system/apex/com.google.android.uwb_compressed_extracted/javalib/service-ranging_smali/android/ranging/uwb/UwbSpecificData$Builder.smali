.class public final Landroid/ranging/uwb/UwbSpecificData$Builder;
.super Ljava/lang/Object;
.source "UwbSpecificData.java"


# instance fields
.field private mNonLineOfSight:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmNonLineOfSight(Landroid/ranging/uwb/UwbSpecificData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/uwb/UwbSpecificData$Builder;->mNonLineOfSight:I

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xff

    .line 136
    iput v0, p0, Landroid/ranging/uwb/UwbSpecificData$Builder;->mNonLineOfSight:I

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/uwb/UwbSpecificData;
    .registers 3

    .line 157
    new-instance v0, Landroid/ranging/uwb/UwbSpecificData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/uwb/UwbSpecificData;-><init>(Landroid/ranging/uwb/UwbSpecificData$Builder;Landroid/ranging/uwb/UwbSpecificData-IA;)V

    return-object v0
.end method

.method public setNonLineOfSight(I)Landroid/ranging/uwb/UwbSpecificData$Builder;
    .registers 2

    .line 146
    iput p1, p0, Landroid/ranging/uwb/UwbSpecificData$Builder;->mNonLineOfSight:I

    return-object p0
.end method
