.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;
.super Ljava/lang/Object;
.source "EnhancedDataRoamingAdapter.java"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/EnhancedDataRoamingAdapter;->mContext:Landroid/content/Context;

    .line 19
    return-void
.end method


# virtual methods
.method public getDomesticDataRoamingProperty()Ljava/lang/String;
    .registers 2

    .line 32
    const-string v0, "domestic_data_roaming"

    return-object v0
.end method

.method public getInternationalDataRoamingProperty()Ljava/lang/String;
    .registers 2

    .line 36
    const-string v0, "international_data_roaming"

    return-object v0
.end method

.method public isEnhancedDataRoamingEnabled()Z
    .registers 2

    .line 28
    const/4 v0, 0x0

    return v0
.end method
