.class public Landroid/ranging/RangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "RangingCapabilities.java"


# instance fields
.field private final mAvailabilities:Ljava/util/HashMap;

.field private final mCapabilities:Ljava/util/HashMap;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAvailabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingCapabilities$Builder;->mAvailabilities:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCapabilities(Landroid/ranging/RangingCapabilities$Builder;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/RangingCapabilities$Builder;->mCapabilities:Ljava/util/HashMap;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 293
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/ranging/RangingCapabilities$Builder;->mCapabilities:Ljava/util/HashMap;

    .line 294
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/ranging/RangingCapabilities$Builder;->mAvailabilities:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public addAvailability(II)Landroid/ranging/RangingCapabilities$Builder;
    .registers 4

    .line 304
    iget-object v0, p0, Landroid/ranging/RangingCapabilities$Builder;->mAvailabilities:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public addCapabilities(Landroid/ranging/RangingCapabilities$TechnologyCapabilities;)Landroid/ranging/RangingCapabilities$Builder;
    .registers 4

    .line 297
    iget-object v0, p0, Landroid/ranging/RangingCapabilities$Builder;->mCapabilities:Ljava/util/HashMap;

    invoke-interface {p1}, Landroid/ranging/RangingCapabilities$TechnologyCapabilities;->getTechnology()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public build()Landroid/ranging/RangingCapabilities;
    .registers 3

    .line 309
    new-instance v0, Landroid/ranging/RangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/RangingCapabilities;-><init>(Landroid/ranging/RangingCapabilities$Builder;Landroid/ranging/RangingCapabilities-IA;)V

    return-object v0
.end method
