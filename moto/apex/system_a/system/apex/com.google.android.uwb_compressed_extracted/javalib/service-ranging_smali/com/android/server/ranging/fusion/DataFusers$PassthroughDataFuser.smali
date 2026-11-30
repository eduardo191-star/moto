.class public Lcom/android/server/ranging/fusion/DataFusers$PassthroughDataFuser;
.super Ljava/lang/Object;
.source "DataFusers.java"

# interfaces
.implements Lcom/android/server/ranging/fusion/FusionEngine$DataFuser;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public fuse(Landroid/ranging/RangingData;Ljava/util/Set;)Ljava/util/Optional;
    .registers 3

    .line 42
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method
