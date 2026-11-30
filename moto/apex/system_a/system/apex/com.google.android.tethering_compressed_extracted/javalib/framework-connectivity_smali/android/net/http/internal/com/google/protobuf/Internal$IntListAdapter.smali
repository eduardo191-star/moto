.class public Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;
.super Ljava/util/AbstractList;
.source "Internal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/Internal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IntListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractList<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final blacklist converter:Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final blacklist fromList:Landroid/net/http/internal/com/google/protobuf/Internal$IntList;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/Internal$IntList;Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter;)V
    .registers 3
    .param p1, "fromList"    # Landroid/net/http/internal/com/google/protobuf/Internal$IntList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/com/google/protobuf/Internal$IntList;",
            "Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter<",
            "TT;>;)V"
        }
    .end annotation

    .line 388
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;, "Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter<TT;>;"
    .local p2, "converter":Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter;, "Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter<TT;>;"
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 389
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;->fromList:Landroid/net/http/internal/com/google/protobuf/Internal$IntList;

    .line 390
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;->converter:Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter;

    .line 391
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

    .line 395
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;, "Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;->converter:Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter;

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;->fromList:Landroid/net/http/internal/com/google/protobuf/Internal$IntList;

    invoke-interface {v1, p1}, Landroid/net/http/internal/com/google/protobuf/Internal$IntList;->getInt(I)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter$IntConverter;->convert(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 400
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;, "Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter<TT;>;"
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/Internal$IntListAdapter;->fromList:Landroid/net/http/internal/com/google/protobuf/Internal$IntList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/Internal$IntList;->size()I

    move-result v0

    return v0
.end method
