.class public Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;
.super Ljava/lang/Object;
.source "DispatchResponse.java"


# instance fields
.field public final data:[B

.field public final target:I


# direct methods
.method private constructor <init>(I[B)V
    .registers 3

    .line 398
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 399
    iput p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->target:I

    .line 400
    iput-object p2, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;->data:[B

    return-void
.end method

.method synthetic constructor <init>(I[BLcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;-><init>(I[B)V

    return-void
.end method
