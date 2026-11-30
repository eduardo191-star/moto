.class Lcom/android/x/ranging/com/google/common/collect/Maps$2;
.super Lcom/android/x/ranging/com/google/common/collect/TransformedIterator;
.source "Maps.java"


# direct methods
.method constructor <init>(Ljava/util/Iterator;)V
    .registers 2

    .line 133
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/TransformedIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method bridge synthetic transform(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 133
    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/Maps$2;->transform(Ljava/util/Map$Entry;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method transform(Ljava/util/Map$Entry;)Ljava/lang/Object;
    .registers 2

    .line 137
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
