.class public final Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchActionGenericDocument;
.super Lcom/android/server/appsearch/external/localstorage/usagereporting/TakenActionGenericDocument;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public constructor <init>(Landroid/app/appsearch/GenericDocument;)V
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-object v0, p1

    .line 5
    check-cast v0, Landroid/app/appsearch/GenericDocument;

    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
