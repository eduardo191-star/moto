.class public final Landroid/location/Geocoder;
.super Ljava/lang/Object;
.source "Geocoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/location/Geocoder$SynchronousGeocoder;,
        Landroid/location/Geocoder$GeocodeListener;,
        Landroid/location/Geocoder$GeocodeCallbackImpl;
    }
.end annotation


# static fields
.field private static final blacklist TIMEOUT_MS:J = 0x3a98L


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mLocale:Ljava/util/Locale;

.field private final greylist-max-o mService:Landroid/location/ILocationManager;


# direct methods
.method public constructor whitelist <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 97
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    .line 98
    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Ljava/util/Locale;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "locale"    # Ljava/util/Locale;

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iput-object v0, p0, Landroid/location/Geocoder;->mContext:Landroid/content/Context;

    .line 107
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Locale;

    iput-object v0, p0, Landroid/location/Geocoder;->mLocale:Ljava/util/Locale;

    .line 108
    nop

    .line 109
    const-string v0, "location"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 108
    invoke-static {v0}, Landroid/location/ILocationManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/location/ILocationManager;

    move-result-object v0

    iput-object v0, p0, Landroid/location/Geocoder;->mService:Landroid/location/ILocationManager;

    .line 110
    return-void
.end method

.method public static whitelist isPresent()Z
    .registers 3

    .line 86
    nop

    .line 87
    const-string v0, "location"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 86
    invoke-static {v0}, Landroid/location/ILocationManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/location/ILocationManager;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/ILocationManager;

    .line 89
    .local v0, "lm":Landroid/location/ILocationManager;
    :try_start_11
    invoke-interface {v0}, Landroid/location/ILocationManager;->isGeocodeAvailable()Z

    move-result v1
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_15} :catch_16

    return v1

    .line 90
    :catch_16
    move-exception v1

    .line 91
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method


# virtual methods
.method public whitelist getFromLocation(DDI)Ljava/util/List;
    .registers 13
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D
    .param p5, "maxResults"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DDI)",
            "Ljava/util/List<",
            "Landroid/location/Address;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 143
    new-instance v6, Landroid/location/Geocoder$SynchronousGeocoder;

    invoke-direct {v6}, Landroid/location/Geocoder$SynchronousGeocoder;-><init>()V

    .line 144
    .local v6, "listener":Landroid/location/Geocoder$SynchronousGeocoder;
    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Landroid/location/Geocoder;->getFromLocation(DDILandroid/location/Geocoder$GeocodeListener;)V

    .line 145
    invoke-virtual {v6}, Landroid/location/Geocoder$SynchronousGeocoder;->getResults()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getFromLocation(DDILandroid/location/Geocoder$GeocodeListener;)V
    .registers 18
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D
    .param p5, "maxResults"    # I
    .param p6, "listener"    # Landroid/location/Geocoder$GeocodeListener;

    .line 169
    move-object v1, p0

    new-instance v0, Landroid/location/provider/ReverseGeocodeRequest$Builder;

    iget-object v8, v1, Landroid/location/Geocoder;->mLocale:Ljava/util/Locale;

    .line 175
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v9

    iget-object v2, v1, Landroid/location/Geocoder;->mContext:Landroid/content/Context;

    .line 176
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    move-object v2, v0

    move-wide v3, p1

    move-wide v5, p3

    move/from16 v7, p5

    invoke-direct/range {v2 .. v10}, Landroid/location/provider/ReverseGeocodeRequest$Builder;-><init>(DDILjava/util/Locale;ILjava/lang/String;)V

    .line 177
    .local v2, "b":Landroid/location/provider/ReverseGeocodeRequest$Builder;
    iget-object v0, v1, Landroid/location/Geocoder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 178
    iget-object v0, v1, Landroid/location/Geocoder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/location/provider/ReverseGeocodeRequest$Builder;->setCallingAttributionTag(Ljava/lang/String;)Landroid/location/provider/ReverseGeocodeRequest$Builder;

    .line 181
    :cond_28
    :try_start_28
    iget-object v0, v1, Landroid/location/Geocoder;->mService:Landroid/location/ILocationManager;

    invoke-virtual {v2}, Landroid/location/provider/ReverseGeocodeRequest$Builder;->build()Landroid/location/provider/ReverseGeocodeRequest;

    move-result-object v3

    new-instance v4, Landroid/location/Geocoder$GeocodeCallbackImpl;
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_30} :catch_3c

    move-object/from16 v5, p6

    :try_start_32
    invoke-direct {v4, v5}, Landroid/location/Geocoder$GeocodeCallbackImpl;-><init>(Landroid/location/Geocoder$GeocodeListener;)V

    invoke-interface {v0, v3, v4}, Landroid/location/ILocationManager;->reverseGeocode(Landroid/location/provider/ReverseGeocodeRequest;Landroid/location/provider/IGeocodeCallback;)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_38} :catch_3a

    .line 184
    nop

    .line 185
    return-void

    .line 182
    :catch_3a
    move-exception v0

    goto :goto_3f

    :catch_3c
    move-exception v0

    move-object/from16 v5, p6

    .line 183
    .local v0, "e":Landroid/os/RemoteException;
    :goto_3f
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method public whitelist getFromLocationName(Ljava/lang/String;I)Ljava/util/List;
    .registers 14
    .param p1, "locationName"    # Ljava/lang/String;
    .param p2, "maxResults"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Landroid/location/Address;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 215
    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v10}, Landroid/location/Geocoder;->getFromLocationName(Ljava/lang/String;IDDDD)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getFromLocationName(Ljava/lang/String;IDDDD)Ljava/util/List;
    .registers 23
    .param p1, "locationName"    # Ljava/lang/String;
    .param p2, "maxResults"    # I
    .param p3, "lowerLeftLatitude"    # D
    .param p5, "lowerLeftLongitude"    # D
    .param p7, "upperRightLatitude"    # D
    .param p9, "upperRightLongitude"    # D
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "IDDDD)",
            "Ljava/util/List<",
            "Landroid/location/Address;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 283
    new-instance v11, Landroid/location/Geocoder$SynchronousGeocoder;

    invoke-direct {v11}, Landroid/location/Geocoder$SynchronousGeocoder;-><init>()V

    .line 284
    .local v11, "listener":Landroid/location/Geocoder$SynchronousGeocoder;
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-wide v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move-wide/from16 v9, p9

    invoke-virtual/range {v0 .. v11}, Landroid/location/Geocoder;->getFromLocationName(Ljava/lang/String;IDDDDLandroid/location/Geocoder$GeocodeListener;)V

    .line 286
    invoke-virtual {v11}, Landroid/location/Geocoder$SynchronousGeocoder;->getResults()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public whitelist getFromLocationName(Ljava/lang/String;IDDDDLandroid/location/Geocoder$GeocodeListener;)V
    .registers 28
    .param p1, "locationName"    # Ljava/lang/String;
    .param p2, "maxResults"    # I
    .param p3, "lowerLeftLatitude"    # D
    .param p5, "lowerLeftLongitude"    # D
    .param p7, "upperRightLatitude"    # D
    .param p9, "upperRightLongitude"    # D
    .param p11, "listener"    # Landroid/location/Geocoder$GeocodeListener;

    .line 321
    move-object/from16 v1, p0

    new-instance v0, Landroid/location/provider/ForwardGeocodeRequest$Builder;

    iget-object v13, v1, Landroid/location/Geocoder;->mLocale:Ljava/util/Locale;

    .line 330
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v14

    iget-object v2, v1, Landroid/location/Geocoder;->mContext:Landroid/content/Context;

    .line 331
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v15

    move-object v2, v0

    move-object/from16 v3, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    move/from16 v12, p2

    invoke-direct/range {v2 .. v15}, Landroid/location/provider/ForwardGeocodeRequest$Builder;-><init>(Ljava/lang/String;DDDDILjava/util/Locale;ILjava/lang/String;)V

    .line 332
    .local v2, "b":Landroid/location/provider/ForwardGeocodeRequest$Builder;
    iget-object v0, v1, Landroid/location/Geocoder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_31

    .line 333
    iget-object v0, v1, Landroid/location/Geocoder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/location/provider/ForwardGeocodeRequest$Builder;->setCallingAttributionTag(Ljava/lang/String;)Landroid/location/provider/ForwardGeocodeRequest$Builder;

    .line 336
    :cond_31
    :try_start_31
    iget-object v0, v1, Landroid/location/Geocoder;->mService:Landroid/location/ILocationManager;

    invoke-virtual {v2}, Landroid/location/provider/ForwardGeocodeRequest$Builder;->build()Landroid/location/provider/ForwardGeocodeRequest;

    move-result-object v3

    new-instance v4, Landroid/location/Geocoder$GeocodeCallbackImpl;
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_39} :catch_45

    move-object/from16 v5, p11

    :try_start_3b
    invoke-direct {v4, v5}, Landroid/location/Geocoder$GeocodeCallbackImpl;-><init>(Landroid/location/Geocoder$GeocodeListener;)V

    invoke-interface {v0, v3, v4}, Landroid/location/ILocationManager;->forwardGeocode(Landroid/location/provider/ForwardGeocodeRequest;Landroid/location/provider/IGeocodeCallback;)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_41} :catch_43

    .line 339
    nop

    .line 340
    return-void

    .line 337
    :catch_43
    move-exception v0

    goto :goto_48

    :catch_45
    move-exception v0

    move-object/from16 v5, p11

    .line 338
    .local v0, "e":Landroid/os/RemoteException;
    :goto_48
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method public whitelist getFromLocationName(Ljava/lang/String;ILandroid/location/Geocoder$GeocodeListener;)V
    .registers 16
    .param p1, "locationName"    # Ljava/lang/String;
    .param p2, "maxResults"    # I
    .param p3, "listener"    # Landroid/location/Geocoder$GeocodeListener;

    .line 238
    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v11, p3

    invoke-virtual/range {v0 .. v11}, Landroid/location/Geocoder;->getFromLocationName(Ljava/lang/String;IDDDDLandroid/location/Geocoder$GeocodeListener;)V

    .line 239
    return-void
.end method
