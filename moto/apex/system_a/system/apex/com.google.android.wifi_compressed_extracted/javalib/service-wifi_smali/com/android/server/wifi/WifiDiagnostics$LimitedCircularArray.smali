.class Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;
.super Ljava/lang/Object;
.source "WifiDiagnostics.java"


# instance fields
.field private mArrayList:Ljava/util/ArrayList;

.field private mMax:I


# direct methods
.method constructor <init>(I)V
    .registers 3

    .line 468
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 469
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mArrayList:Ljava/util/ArrayList;

    .line 470
    iput p1, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mMax:I

    return-void
.end method


# virtual methods
.method public final addLast(Ljava/lang/Object;)V
    .registers 4

    .line 474
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mMax:I

    if-lt v0, v1, :cond_10

    .line 475
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mArrayList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 476
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 2

    .line 484
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final size()I
    .registers 1

    .line 480
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$LimitedCircularArray;->mArrayList:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method
