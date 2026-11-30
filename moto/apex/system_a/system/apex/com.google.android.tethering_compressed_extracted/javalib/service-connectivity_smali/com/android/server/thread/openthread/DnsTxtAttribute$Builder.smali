.class public final Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;
.super Ljava/lang/Object;
.source "DnsTxtAttribute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/DnsTxtAttribute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private value:[B


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/thread/openthread/DnsTxtAttribute;
    .registers 3

    .line 29
    new-instance v0, Lcom/android/server/thread/openthread/DnsTxtAttribute;

    iget-object v1, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->name:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->value:[B

    invoke-direct {v0, v1, p0}, Lcom/android/server/thread/openthread/DnsTxtAttribute;-><init>(Ljava/lang/String;[B)V

    return-object v0
.end method

.method public setName(Ljava/lang/String;)Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->name:Ljava/lang/String;

    return-object p0
.end method

.method public setValue([B)Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/android/server/thread/openthread/DnsTxtAttribute$Builder;->value:[B

    return-object p0
.end method
