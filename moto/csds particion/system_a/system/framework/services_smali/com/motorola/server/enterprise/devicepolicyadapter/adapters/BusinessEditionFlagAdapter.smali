.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/BusinessEditionFlagAdapter;
.super Ljava/lang/Object;
.source "BusinessEditionFlagAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 13
    const-string v0, "enterprise_edition"

    return-object v0
.end method
