.class public abstract Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;
.super Ljava/lang/Object;
.source "AuthParam.java"


# instance fields
.field private final mAuthTypeID:I


# direct methods
.method protected constructor <init>(I)V
    .registers 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;->mAuthTypeID:I

    return-void
.end method


# virtual methods
.method public getAuthTypeID()I
    .registers 1

    .line 39
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;->mAuthTypeID:I

    return p0
.end method
