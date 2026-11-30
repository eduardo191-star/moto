.class public final Landroid/ranging/RangingDevice$Builder;
.super Ljava/lang/Object;
.source "RangingDevice.java"


# instance fields
.field private mId:Ljava/util/UUID;


# direct methods
.method static bridge synthetic -$$Nest$fgetmId(Landroid/ranging/RangingDevice$Builder;)Ljava/util/UUID;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingDevice$Builder;->mId:Ljava/util/UUID;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/RangingDevice$Builder;->mId:Ljava/util/UUID;

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/RangingDevice;
    .registers 3

    .line 125
    new-instance v0, Landroid/ranging/RangingDevice;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/RangingDevice;-><init>(Landroid/ranging/RangingDevice$Builder;Landroid/ranging/RangingDevice-IA;)V

    return-object v0
.end method
