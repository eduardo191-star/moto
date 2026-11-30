.class interface abstract Landroid/app/appsearch/aidl/AppSearchAttributionSource$Compat;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/aidl/AppSearchAttributionSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Compat"
.end annotation


# virtual methods
.method public abstract blacklist getAttributionSource()Landroid/content/AttributionSource;
.end method

.method public abstract blacklist getPackageName()Ljava/lang/String;
.end method

.method public abstract blacklist getPid()I
.end method

.method public abstract blacklist getUid()I
.end method
