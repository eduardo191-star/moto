.class public Lcom/android/wifi/x/org/ksoap2/HeaderProperty;
.super Ljava/lang/Object;
.source "HeaderProperty.java"


# instance fields
.field private key:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->key:Ljava/lang/String;

    .line 13
    iput-object p2, p0, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .registers 1

    .line 17
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->key:Ljava/lang/String;

    return-object p0
.end method

.method public getValue()Ljava/lang/String;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/android/wifi/x/org/ksoap2/HeaderProperty;->value:Ljava/lang/String;

    return-object p0
.end method
