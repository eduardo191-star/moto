.class public Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;
.super Ljava/util/AbstractList;
.source "Internal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/Internal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<F:",
        "Ljava/lang/Object;",
        "T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractList<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final blacklist converter:Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter<",
            "TF;TT;>;"
        }
    .end annotation
.end field

.field private final blacklist fromList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TF;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/List;Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TF;>;",
            "Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter<",
            "TF;TT;>;)V"
        }
    .end annotation

    .line 418
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;, "Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter<TF;TT;>;"
    .local p1, "fromList":Ljava/util/List;, "Ljava/util/List<TF;>;"
    .local p2, "converter":Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter;, "Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter<TF;TT;>;"
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 419
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;->fromList:Ljava/util/List;

    .line 420
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;->converter:Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter;

    .line 421
    return-void
.end method


# virtual methods
.method public whitelist test-api get(I)Ljava/lang/Object;
    .registers 4
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 425
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;, "Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter<TF;TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;->converter:Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;->fromList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter$Converter;->convert(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 430
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;, "Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter<TF;TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Internal$ListAdapter;->fromList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
