.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiCallingAdapter;
.super Ljava/lang/Object;
.source "WifiCallingAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getWifiCallingTilesToBeHidden()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .local v0, "componentNameList":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    return-object v0
.end method
