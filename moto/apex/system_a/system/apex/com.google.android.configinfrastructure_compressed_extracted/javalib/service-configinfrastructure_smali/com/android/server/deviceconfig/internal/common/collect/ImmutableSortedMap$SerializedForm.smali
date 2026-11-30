.class Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$SerializedForm;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap$SerializedForm;
.source "ImmutableSortedMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SerializedForm"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap$SerializedForm<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J


# instance fields
.field private final comparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "-TK;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;)V
    .registers 2

    .line 1188
    invoke-direct {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap$SerializedForm;-><init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;)V

    .line 1189
    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap;->comparator()Ljava/util/Comparator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$SerializedForm;->comparator:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method bridge synthetic makeBuilder(I)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap$Builder;
    .registers 2

    .line 1183
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$SerializedForm;->makeBuilder(I)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$Builder;

    move-result-object p0

    return-object p0
.end method

.method makeBuilder(I)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$Builder;
    .registers 2

    .line 1194
    new-instance p1, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$Builder;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$SerializedForm;->comparator:Ljava/util/Comparator;

    invoke-direct {p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedMap$Builder;-><init>(Ljava/util/Comparator;)V

    return-object p1
.end method
