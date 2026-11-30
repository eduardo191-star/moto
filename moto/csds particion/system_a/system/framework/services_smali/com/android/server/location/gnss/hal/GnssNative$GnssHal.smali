.class public Lcom/android/server/location/gnss/hal/GnssNative$GnssHal;
.super Ljava/lang/Object;
.source "GnssNative.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/location/gnss/hal/GnssNative;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GnssHal"
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 1355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected addGeofence(IDDDIIII)Z
    .registers 13
    .param p1, "geofenceId"    # I
    .param p2, "latitude"    # D
    .param p4, "longitude"    # D
    .param p6, "radius"    # D
    .param p8, "lastTransition"    # I
    .param p9, "monitorTransitions"    # I
    .param p10, "notificationResponsiveness"    # I
    .param p11, "unknownTimer"    # I

    .line 1524
    invoke-static/range {p1 .. p11}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_add_geofence(IDDDIIII)Z

    move-result v0

    return v0
.end method

.method protected classInitOnce()V
    .registers 1

    .line 1358
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_class_init_once()V

    .line 1359
    return-void
.end method

.method protected cleanup()V
    .registers 1

    .line 1374
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_cleanup()V

    .line 1375
    return-void
.end method

.method protected cleanupBatching()V
    .registers 1

    .line 1501
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_cleanup_batching()V

    .line 1502
    return-void
.end method

.method protected deleteAidingData(I)V
    .registers 2
    .param p1, "flags"    # I

    .line 1397
    invoke-static {p1}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_delete_aiding_data(I)V

    .line 1398
    return-void
.end method

.method protected flushBatch()V
    .registers 1

    .line 1510
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_flush_batch()V

    .line 1511
    return-void
.end method

.method protected getBatchSize()I
    .registers 2

    .line 1493
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_get_batch_size()I

    move-result v0

    return v0
.end method

.method protected getInternalState()Ljava/lang/String;
    .registers 2

    .line 1393
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_get_internal_state()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected init()Z
    .registers 2

    .line 1370
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_init()Z

    move-result v0

    return v0
.end method

.method protected initBatching()Z
    .registers 2

    .line 1497
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_init_batching()Z

    move-result v0

    return v0
.end method

.method protected initOnce(Lcom/android/server/location/gnss/hal/GnssNative;Z)V
    .registers 3
    .param p1, "gnssNative"    # Lcom/android/server/location/gnss/hal/GnssNative;
    .param p2, "reinitializeGnssServiceHandle"    # Z

    .line 1366
    invoke-static {p1, p2}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$mnative_init_once(Lcom/android/server/location/gnss/hal/GnssNative;Z)V

    .line 1367
    return-void
.end method

.method protected injectBestLocation(IDDDFFFFFFJIJD)V
    .registers 21
    .param p1, "gnssLocationFlags"    # I
    .param p2, "latitude"    # D
    .param p4, "longitude"    # D
    .param p6, "altitude"    # D
    .param p8, "speed"    # F
    .param p9, "bearing"    # F
    .param p10, "horizontalAccuracy"    # F
    .param p11, "verticalAccuracy"    # F
    .param p12, "speedAccuracy"    # F
    .param p13, "bearingAccuracy"    # F
    .param p14, "timestamp"    # J
    .param p16, "elapsedRealtimeFlags"    # I
    .param p17, "elapsedRealtimeNanos"    # J
    .param p19, "elapsedRealtimeUncertaintyNanos"    # D

    .line 1420
    invoke-static/range {p1 .. p20}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_inject_best_location(IDDDFFFFFFJIJD)V

    .line 1424
    return-void
.end method

.method protected injectLocation(IDDDFFFFFFJIJD)V
    .registers 21
    .param p1, "gnssLocationFlags"    # I
    .param p2, "latitude"    # D
    .param p4, "longitude"    # D
    .param p6, "altitude"    # D
    .param p8, "speed"    # F
    .param p9, "bearing"    # F
    .param p10, "horizontalAccuracy"    # F
    .param p11, "verticalAccuracy"    # F
    .param p12, "speedAccuracy"    # F
    .param p13, "bearingAccuracy"    # F
    .param p14, "timestamp"    # J
    .param p16, "elapsedRealtimeFlags"    # I
    .param p17, "elapsedRealtimeNanos"    # J
    .param p19, "elapsedRealtimeUncertaintyNanos"    # D

    .line 1409
    invoke-static/range {p1 .. p20}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_inject_location(IDDDFFFFFFJIJD)V

    .line 1413
    return-void
.end method

.method protected injectMeasurementCorrections(Landroid/location/GnssMeasurementCorrections;)Z
    .registers 3
    .param p1, "corrections"    # Landroid/location/GnssMeasurementCorrections;

    .line 1473
    invoke-static {p1}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_inject_measurement_corrections(Landroid/location/GnssMeasurementCorrections;)Z

    move-result v0

    return v0
.end method

.method protected injectNiSuplMessageData([BII)V
    .registers 4
    .param p1, "data"    # [B
    .param p2, "length"    # I
    .param p3, "slotIndex"    # I

    .line 1570
    invoke-static {p1, p2, p3}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_inject_ni_supl_message_data([BII)V

    .line 1571
    return-void
.end method

.method protected injectPsdsData([BII)V
    .registers 4
    .param p1, "data"    # [B
    .param p2, "length"    # I
    .param p3, "psdsType"    # I

    .line 1566
    invoke-static {p1, p2, p3}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_inject_psds_data([BII)V

    .line 1567
    return-void
.end method

.method protected injectTime(JJI)V
    .registers 6
    .param p1, "time"    # J
    .param p3, "timeReference"    # J
    .param p5, "uncertainty"    # I

    .line 1427
    invoke-static {p1, p2, p3, p4, p5}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_inject_time(JJI)V

    .line 1428
    return-void
.end method

.method protected isAntennaInfoSupported()Z
    .registers 2

    .line 1443
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_is_antenna_info_supported()Z

    move-result v0

    return v0
.end method

.method protected isGeofencingSupported()Z
    .registers 2

    .line 1518
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_is_geofence_supported()Z

    move-result v0

    return v0
.end method

.method protected isGnssVisibilityControlSupported()Z
    .registers 2

    .line 1541
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_is_gnss_visibility_control_supported()Z

    move-result v0

    return v0
.end method

.method protected isMeasurementCorrectionsSupported()Z
    .registers 2

    .line 1469
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_is_measurement_corrections_supported()Z

    move-result v0

    return v0
.end method

.method protected isMeasurementSupported()Z
    .registers 2

    .line 1455
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_is_measurement_supported()Z

    move-result v0

    return v0
.end method

.method protected isNavigationMessageCollectionSupported()Z
    .registers 2

    .line 1431
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_is_navigation_message_supported()Z

    move-result v0

    return v0
.end method

.method protected isPsdsSupported()Z
    .registers 2

    .line 1562
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_supports_psds()Z

    move-result v0

    return v0
.end method

.method protected isSupported()Z
    .registers 2

    .line 1362
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_is_supported()Z

    move-result v0

    return v0
.end method

.method protected pauseGeofence(I)Z
    .registers 3
    .param p1, "geofenceId"    # I

    .line 1533
    invoke-static {p1}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_pause_geofence(I)Z

    move-result v0

    return v0
.end method

.method protected readNmea([BI)I
    .registers 4
    .param p1, "buffer"    # [B
    .param p2, "bufferSize"    # I

    .line 1401
    invoke-static {p1, p2}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_read_nmea([BI)I

    move-result v0

    return v0
.end method

.method protected removeGeofence(I)Z
    .registers 3
    .param p1, "geofenceId"    # I

    .line 1537
    invoke-static {p1}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_remove_geofence(I)Z

    move-result v0

    return v0
.end method

.method protected requestPowerStats()V
    .registers 1

    .line 1545
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_request_power_stats()V

    .line 1546
    return-void
.end method

.method protected resumeGeofence(II)Z
    .registers 4
    .param p1, "geofenceId"    # I
    .param p2, "monitorTransitions"    # I

    .line 1529
    invoke-static {p1, p2}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_resume_geofence(II)Z

    move-result v0

    return v0
.end method

.method protected setAgpsReferenceLocationCellId(IIIIJIII)V
    .registers 10
    .param p1, "type"    # I
    .param p2, "mcc"    # I
    .param p3, "mnc"    # I
    .param p4, "lac"    # I
    .param p5, "cid"    # J
    .param p7, "tac"    # I
    .param p8, "pcid"    # I
    .param p9, "arfcn"    # I

    .line 1558
    invoke-static/range {p1 .. p9}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_agps_set_ref_location_cellid(IIIIJIII)V

    .line 1559
    return-void
.end method

.method protected setAgpsServer(ILjava/lang/String;I)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "hostname"    # Ljava/lang/String;
    .param p3, "port"    # I

    .line 1549
    invoke-static {p1, p2, p3}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_set_agps_server(ILjava/lang/String;I)V

    .line 1550
    return-void
.end method

.method protected setAgpsSetId(ILjava/lang/String;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "setId"    # Ljava/lang/String;

    .line 1553
    invoke-static {p1, p2}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_agps_set_id(ILjava/lang/String;)V

    .line 1554
    return-void
.end method

.method protected setPositionMode(IIIIIZ)Z
    .registers 8
    .param p1, "mode"    # I
    .param p2, "recurrence"    # I
    .param p3, "minInterval"    # I
    .param p4, "preferredAccuracy"    # I
    .param p5, "preferredTime"    # I
    .param p6, "lowPowerMode"    # Z

    .line 1388
    invoke-static/range {p1 .. p6}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_set_position_mode(IIIIIZ)Z

    move-result v0

    return v0
.end method

.method protected start()Z
    .registers 2

    .line 1378
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_start()Z

    move-result v0

    return v0
.end method

.method protected startAntennaInfoListening()Z
    .registers 2

    .line 1447
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_start_antenna_info_listening()Z

    move-result v0

    return v0
.end method

.method protected startBatch(JFZ)Z
    .registers 6
    .param p1, "periodNanos"    # J
    .param p3, "minUpdateDistanceMeters"    # F
    .param p4, "wakeOnFifoFull"    # Z

    .line 1506
    invoke-static {p1, p2, p3, p4}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_start_batch(JFZ)Z

    move-result v0

    return v0
.end method

.method protected startMeasurementCollection(ZZI)Z
    .registers 5
    .param p1, "enableFullTracking"    # Z
    .param p2, "enableCorrVecOutputs"    # Z
    .param p3, "intervalMillis"    # I

    .line 1460
    invoke-static {p1, p2, p3}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_start_measurement_collection(ZZI)Z

    move-result v0

    return v0
.end method

.method protected startNavigationMessageCollection()Z
    .registers 2

    .line 1435
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_start_navigation_message_collection()Z

    move-result v0

    return v0
.end method

.method protected startNmeaMessageCollection()Z
    .registers 2

    .line 1485
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_start_nmea_message_collection()Z

    move-result v0

    return v0
.end method

.method protected startSvStatusCollection()Z
    .registers 2

    .line 1477
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_start_sv_status_collection()Z

    move-result v0

    return v0
.end method

.method protected stop()Z
    .registers 2

    .line 1382
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_stop()Z

    move-result v0

    return v0
.end method

.method protected stopAntennaInfoListening()Z
    .registers 2

    .line 1451
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_stop_antenna_info_listening()Z

    move-result v0

    return v0
.end method

.method protected stopBatch()V
    .registers 1

    .line 1514
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_stop_batch()Z

    .line 1515
    return-void
.end method

.method protected stopMeasurementCollection()Z
    .registers 2

    .line 1465
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_stop_measurement_collection()Z

    move-result v0

    return v0
.end method

.method protected stopNavigationMessageCollection()Z
    .registers 2

    .line 1439
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_stop_navigation_message_collection()Z

    move-result v0

    return v0
.end method

.method protected stopNmeaMessageCollection()Z
    .registers 2

    .line 1489
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_stop_nmea_message_collection()Z

    move-result v0

    return v0
.end method

.method protected stopSvStatusCollection()Z
    .registers 2

    .line 1481
    invoke-static {}, Lcom/android/server/location/gnss/hal/GnssNative;->-$$Nest$smnative_stop_sv_status_collection()Z

    move-result v0

    return v0
.end method
