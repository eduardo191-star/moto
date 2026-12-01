# Informe de seguridad — Motorola moto g06 (`lagos`, MT6768, Android 15 / API 35)

**Estado:** análisis estático de un volcado de firmware. **Ningún CVE asignado.**
**Alcance:** los ficheros de este repositorio, sin acceso al dispositivo.

## 1. Resumen ejecutivo

Este repositorio no es el sistema operativo completo. Es un volcado de solo
lectura de las partes del firmware que se pueden inspeccionar sin root: los 128
JAR del *boot classpath* del `system`, `system_ext`, `product` y `vendor` (más
sus 93 296 clases smali), los 42 APEX de actualización de módulos ya extraídos y
los 29 APK que contienen. Ver el inventario en `moto/` y el desglose que genera
`python3 tools/security-audit.py`.

No hay `AndroidManifest.xml`, ni SELinux (`*.te`), ni las particiones `vendor_dlkm`
o `odm` más allá de tres JAR, ni el kernel. Esa ausencia es la razón por la que
este documento **no puede asignar un CVE**: un CVE lo emite un CNA
(Motorola/Google para Android, MITRE en su defecto) después de validar un fallo
reproducible. Este informe aporta la parte que sí permite un volcado estático:
la ruta exacta (`fichero:línea`) de cada punto de entrada que merece revisión, el
mecanismo que lo protege o la ausencia de ese mecanismo, y el impacto esperado.
La asignación del identificador va dentro del propio proceso de divulgación
(sección 8).

Los cuatro hallazgos que un informe a Motorola debería abrir, por orden de
gravedad y de fuerza de la evidencia:

| # | Hallazgo | Componente | Tipo | Confianza en estático |
| --- | --- | --- | --- | --- |
| F1 | El control `SEND_SMS` de `imtksms` se desactiva en la ruta `sendData` | MediaTek Telephony (`MtkUiccSmsController`) | Bypass de permiso / SMS premium | Alta en el código, media en la alcanzabilidad |
| F2 | API de ingeniería del sensor de huellas sin control de llamante | FPC Ext (`FpcExtService`) | Abuso de HAL biométrico (inyección/subscripción de imágenes) | Alta en el código, media en la alcanzabilidad |
| F3 | Violación del *stub-only* de AIDL: el `Stub` no exporta transacciones | MediaTek Telephony (`IMtkSms`, `IMtkIccPhoneBook`, `IMtkTelephonyRegistryEx`) | Superficie oculta / inconsistencia de control | Alta |
| F4 | Servicios OEM con vida corta en los que el propio servicio hace la comprobación de permisos en lugar de la capa AIDL | MediaTek (`iphonesubinfoEx`, `imtksms`, `mtksimphonebook`) | Robustez / defensa en profundidad | Media |

Nota sobre el punto de partida: el repositorio ya contiene
`docs/security-report.md` con el mismo título y un borrador distinto. Se ha
reescrito aquí porque el problema real no era de redacción sino de **evidencia**:
el borrador anterior citaba líneas que no son las que producen los hallazgos y
afirmaba un impacto ("lectura/inyección de imágenes si el servicio es exported")
sin la cadena de llamada que lo sostiene. Este documento sustituye al anterior y
cada afirmación lleva su ruta y su número de línea.

Cómo regenerar los índices que se citan:

```bash
python3 tools/security-audit.py --repo .            # inventario y reglas estáticas
python3 tools/binder_surface.py --repo .            # servicios Binder publicados
python3 -m unittest discover -s tools -p 'test_*.py'
```

## 2. Inventario: qué frameworks contiene el repositorio

| artefacto | contenido |
| --- | --- |
| `moto/csds particion/system_a` | `framework`, `services`, `telephony-common`, `service-wifi`, `monkey`, `am`, `uiautomator`… (67 JAR/smali) |
| `moto/csds particion/system_ext_a` | `mediatek-framework`, `mediatek-telephony-common`, `duraspeed`, `mediatek-services`, `mediatek-common`… |
| `moto/csds particion/product_a` | tres JAR de motorola |
| `moto/csds particion/vendor_a` | `com.fingerprints.extension` (cliente de la HAL de huellas) |
| `moto/apex/system_a` | APEX de Mainline (art, conscrypt, tethering, mediaprovider, statsd, adservices, **com.motorola.enterprise-signed**, **com.motorola.motosecure-signed**) |
| `moto/apex/system_ext_a` | `com.android.compos`, VNDK v31/v33/v34 |
| `moto/apex/vendor_a` | `com.android.hardware.cas`, `com.google.android.widevine.nonupdatable` |

Tamaños: 128 JAR, 42 APEX, 29 APK, 4 imágenes (`.img`), **698** entradas `.so`
(672 ficheros y 26 enlaces simbólicos; todas bajo `moto/apex/`) y 93 296 clases
smali. El JAR `com.fingerprints.extension.jar` sólo lleva `classes.dex`; el resto
de un `vendor/framework` normal (servicios de huellas, HALs) no está en el
volcado.

## 3. Metodología

1. **Inventario** por artefacto con `tools/security-audit.py`
   (`components`, `inventory`).
2. **Reglas estáticas** sobre el texto smali con anclaje a `fichero:línea`
   (`PATTERNS` en `security-audit.py`): `Runtime.exec`, `ProcessBuilder`,
   `Class.forName`, `PathClassLoader`, `AES/ECB`, logs de secretos…
3. **Superficie Binder** con `tools/binder_surface.py`: qué `ServiceManager.addService`
   publica el código del volcado, qué interfaz AIDL implementa cada servicio y
   cuántas de sus operaciones contienen una comprobación de identidad del
   llamante (`enforceCalling*` / `checkCalling*` / `getCallingUid`).
4. **Lectura manual de la cadena de llamada** en cada hallazgo, para separar el
   "no hay comprobación aquí" del "el permiso no se comprueba en ningún sitio".
5. **Nada de esto prueba explotabilidad.** Las afirmaciones de impacto se marcan
   como esperadas, no como demostradas. No se incluye PoC que no se haya podido
   validar contra el dispositivo.

Puntos ciegos explícitos:

- Sin `AndroidManifest.xml` no se puede saber si un `Service`/`Provider` es
  *exported* ni qué permiso tiene declarado. Un fallo en un servicio no exportado
  sólo es alcanzable desde el mismo UID o por un Binder filtrado.
- Sin SELinux no se puede excluir que una política de la imagen original impida
  al llamante llegar al servicio.
- Sin el `system_server` en ejecución no se puede confirmar el orden real con el
  que se registran los servicios ni si un servicio queda deshabilitado (`disabled`
  en un `.rc` no deshabilita un `addService` en Java).
- El análisis cubre el bytecode Java/smali; no cubre la HAL en C/C++ ni el kernel.

## 4. Hallazgos

Las categorías siguen la práctica de CVSS 3.1 pero **no se calcula una puntuación
definitiva** porque el vector de ataque (AV/PR) depende de la alcanzabilidad que
el volcado no permite confirmar.

### F1. Bypass del permiso `SEND_SMS` en la ruta `sendData` de `imtksms`

- **Componente:** MediaTek Telephony, `MtkUiccSmsController` (servicio Binder
  `imtksms`).
- **Identificador propuesto:** `MTK-IMTKSMS-SENDDATA-01` (nombre interno; ver
  sección 8 sobre CVE).
- **Severidad esperada:** alta. Escritura de SMS de datos (SMS-PP con puerto) sin
  `android.permission.SEND_SMS`; el vector clásico es el abuso de SMS premium.
- **Evidencia:**
  - `MtkUiccSmsController` extiende `IMtkSms$Stub` y publica el servicio en su
    constructor:
    `moto/csds particion/system_ext_a/framework/mediatek-telephony-common_smali/com/mediatek/internal/telephony/MtkUiccSmsController.smali:11-27`
    (`const-string v0, "imtksms"` en la línea 18, `addService` en la 27).
  - El control de llamante **no** está en el controlador. Ninguno de sus 25
    métodos públicos contiene `enforceCalling*`, `checkCalling*` ni
    `getCallingUid` (`tools/binder_surface.py` lo marca `guarded 0/25`).
  - La parte delegada sí comprueba, y en esta ruta **se le pasa `false`**:

    | ruta | fichero:línea | comprobación de permiso |
    | --- | --- | --- |
    | `sendDataWithOriginalPortForSubscriber` | `MtkUiccSmsController.smali:1152` (`const/4 v10, 0x1`) | `MtkIccSmsInterfaceManager.smali:3711` `if-eqz p9, :cond_67` → sí, `SEND_SMS` en la línea 3720 |
    | `sendData` | `MtkUiccSmsController.smali:1113` (`const/4 v10, 0x0`) | salta el bloque `SEND_SMS` |

  - En `MtkIccSmsInterfaceManager.smali:3689-3824`
    (`sendDataWithOriginalPort(... Z)`): `p9` es el parámetro
    `checkPermission`. Con `p9 == false` el flujo salta `:cond_67` (línea 3816)
    directamente a `:cond_6c` (línea 3824) y llega al `AppOpsManager.noteOp`
    (línea 3806) que en caso de error devuelve en silencio (línea 3810-3814); no
    hay `enforceCallingPermission` en ese camino.
  - La ruta que sí comprueba (`p9 == true`) es la que expone la transacción AIDL
    pública `sendDataWithOriginalPortForSubscriber`
    (`IMtkSms.smali:179`, `TRANSACTION_sendDataWithOriginalPortForSubscriber = 0x3`).
- **Por qué es un fallo y no un detalle:** el mismo objeto Binder expone dos
  entradas al mismo efecto (`send Sms-PP`) y sólo una exige `SEND_SMS`. Si el
  servicio es alcanzable (manifest/SELinux, fuera del volcado), una app con
  `READ_SMS` o sin `SEND_SMS` puede disparar `sendData` si consigue el Binder de
  `imtksms`; si no lo es, sigue siendo una divergencia de control que complica
  la auditoría de Android y debe corregirse igualmente.
- **Impacto esperado:** envío de SMS de datos sin `SEND_SMS`. No se envía un
  SMS "normal" de texto por esta ruta; el payload lo elige el llamante
  (`destAddr`, `destPort`, `originalPort`, `data`).
- **Recomendación:** eliminar el parámetro `checkPermission` y exigir
  `SEND_SMS` (o `SmsPermissions.checkCallingOrSelfSendSms`) en toda ruta de
  `MtkUiccSmsController`. No confiar en `AppOpsManager.noteOp` como control de
  seguridad; es un registro de uso.

### F2. API de ingeniería del sensor de huellas sin control de llamante

- **Componente:** cliente FPC (Fingerprint Cards) embarcado en
  `com.fingerprints.extension.jar`.
- **Identificador propuesto:** `FPC-ENGINEERING-HAL-01`.
- **Severidad esperada:** media-alta (depende de quién pueda enlazar el JAR y de
  si la HAL `IFpcExtension` está expuesta).
- **Evidencia:**
  - `FpcExtService.smali:434-449` (`request(I[B)I`) reenvía **cualquier**
    comando y payload a la HAL: `invoke-interface {v1, p1, p2},
    Lcom/fingerprints/fpc/extension/IFpcExtension;->request(I[B)I` (línea 447).
    No hay comprobación de UID, de paquete ni de firma en el método ni en el
    fichero (0 llamadas a `enforceCalling*`, `checkCalling*` o `getCallingUid`
    en todo el `_smali`).
  - `FpcExtService.smali:479-490` (`setCallback`) inserta el callback del
    llamante en un `Map` sin validación (línea 487).
  - Las operaciones de ingeniería se exponen como métodos públicos de una
    clase accesible al llamante, con sus códigos de petición:
    `FingerprintEngineering.smali:1412` `startCapture` (`0x6a`, líneas 1450-1452),
    `:1516` `startImageInjection` (`0x68`, líneas 1536-1540), `:1552`
    `startImageSubscription` (`0x66`, líneas 1572-1576), `:1381`
    `setEnrollToken` (`0x6c`, líneas 1398-1400), `:1588` `startVerify`
    (`0x6a`, líneas 1626-1628). Los códigos están declarados en
    `FpcRequest.smali:52-72` (`ENGINEER = 0x64` y derivados).
  - `startImageSubscription` entrega las imágenes del sensor al callback del
    llamante (`FingerprintEngineering$ImageSubscriptionCallback.smali:18`,
    `onImage(Lcom/.../ImageData;)`; invocación en
    `FingerprintEngineering.smali:325`).
  - `setEnrollToken` no valida el token (`FingerprintEngineering.smali:1381-1400`);
    se lo entrega tal cual a la HAL.
- **Por qué es un fallo:** la HAL de huellas está detrás de permisos de sistema
  (`USE_BIOMETRIC`, `MANAGE_FINGERPRINT`) y de SELinux; este JAR es un
  *framework* de `vendor` que ofrece un canal genérico (`request(cmd, bytes)`)
  hacia ella. Las funciones de ingeniería permiten capturar imágenes del sensor,
  inyectarlas, suscribirse a ellas y fijar el token de enrolamiento. Si el
  servicio (o la HAL) sólo confía en el UID del proceso `system_server`, la
  exposición real depende de quién pueda cargar el JAR y obtener el Binder
  `com$fingerprints$fpc$extension$IFpcExtension/default`
  (`IFpcExtension.smali:19-41`).
- **Impacto esperado:** lectura de la imagen del dedo (evidencia biométrica),
  inyección de una imagen y enrolamiento no autorizado — i.e. *spoofing* del
  sensor. Confirmar en dispositivo si la HAL valida el llamante con
  `android.permission.MANAGE_BIOMETRIC`/`USE_BIOMETRIC`; si no lo hace, el
  hallazgo sube a crítico.
- **Recomendación:** que la HAL `IFpcExtension` exija
  `android.permission.MANAGE_BIOMETRIC` (o un permiso de *signature*) en
  `request()` y `setCallback()`; retirar del build de producción las clases de
  `com/fingerprints/extension/engineering` y `sensortest`.

### F3. Violación del *stub-only* de AIDL: el `Stub` no exporta transacciones

- **Componente:** tres interfaces MediaTek de `mediatek-telephony-base` y
  `mediatek-telephony-common`.
- **Identificador propuesto:** `MTK-AIDL-STUB-01`.
- **Severidad esperada:** media (robustez/hardening); alta si se confirma que en
  el dispositivo real el `Stub` sí tiene el `onTransact` completo y el volcado
  sólo omitió la parte generada.
- **Evidencia:**
  - `IMtkSms$Stub` declara 25 constantes `TRANSACTION_*`
    (`IMtkSms$Stub.smali:27-…`, p. ej.
    `TRANSACTION_sendDataWithOriginalPortForSubscriber = 0x3` en la línea 57) y
    su `onTransact` (línea 147) despacha a los métodos del `Stub`. Pero la
    interfaz `IMtkSms.smali:179` declara
    `sendDataWithOriginalPortForSubscriber(...)` como `public abstract` y el
    `Stub` **no** la implementa con cuerpo (no aparece en el `.smali` del Stub).
  - `IMtkIccPhoneBook` (37 operaciones, `getAdnRecordsInEf` en la línea 47) y
    `IMtkTelephonyRegistryEx` (interfaz sin ninguna operación declarada y un
    `Stub` que sólo contiene el *plumbing* de Binder) tienen la misma forma: el
    `Stub` no reproduce la superficie que la interfaz expone.
  - La regla del compilador AIDL es que todas las transacciones de la interfaz
    tienen que estar implementadas en el `Stub`; que falten en el `.smali` puede
    ser un defecto del decompilador **o** un `Stub` escrito a mano/deprecado. En
    el segundo caso un cliente que llame a la operación por `onTransact`
    atraviesa una capa que el proveedor no está controlando.
- **Por qué merece reporte:** la documentación de AIDL describe el `Stub` como
  la superficie que acepta transacciones de un proceso ajeno. Aquí una de las
  tres (`imtksms`) es además la del hallazgo F1, así que una superficie no
  auditada y una comprobación de permiso incompleta caen en la misma interfaz.
- **Impacto esperado:** superficie no auditada y posibles discrepancias de
  comportamiento entre el `Stub` compilado a mano y el generado por AIDL.
- **Recomendación:** regenerar los tres `Stub` con la herramienta AIDL del SDK
  de Android del mismo *release* y confirmar que ninguna operación queda fuera
  del `Stub`. Añadir un test de integración que recorra
  `TRANSACTION_*` y verifique que cada valor está manejado por `onTransact`.

### F4. Comprobación de permisos en el servicio y no en la capa AIDL

- **Componente:** `iphonesubinfoEx` (`MtkPhoneSubInfoControllerEx`),
  `imtksms` (`MtkUiccSmsController`), `mtksimphonebook`
  (`MtkUiccPhoneBookController`).
- **Identificador propuesto:** `MTK-BINDER-GUARD-01`.
- **Severidad esperada:** baja-media. No es un bypass demostrado; es una
  desviación de la práctica de AOSP que amplía la superficie en la que un error
  de un método se convierte en una fuga.
- **Evidencia:**
  - `MtkPhoneSubInfoControllerEx` sí comprueba en 7 de sus 10 operaciones
    (`getIsimImpiForSubscriber` → `READ_PRIVILEGED_PHONE_STATE` en
    `MtkPhoneSubInfoControllerEx.smali:362-379`; `getLine1PhoneNumberForSubscriber`
    → `TelephonyPermissions.checkCallingOrSelfReadPhoneNumber` en la línea 668),
    pero tres no contienen `enforceCalling*`/`checkCalling*`/`getCallingUid`:
    `getMncLength()` (`:736-742`), `getUsimService(...)` (`:808-820`) y
    `getUsimServiceForSubscriber(...)` (`:825-905`). Las dos primeras delegan
    en la tercera y en `getMncLengthForSubscriber` (`:751`), que sí comprueban
    (`READ_PRIVILEGED_PHONE_STATE` en la línea 758 y `checkReadPhoneState` en la
    845), así que **el flujo es correcto**.
  - `MtkUiccPhoneBookController` **no** comprueba nada (0 de 37) y delega en
    `MtkIccPhoneBookInterfaceManager`, que repite `checkCallingOrSelfPermission`
    34 veces (`:329-331` para `WRITE_CONTACTS`, `:482-510` para `READ_CONTACTS`
    en `getAdnRecordsInEf`). El control existe, pero no en la capa que expone el
    Binder.
  - `MtkUiccSmsController` delega igual: 0 comprobaciones en el controlador y
    `enforceCallingOrSelfPermission`/`enforceCallingPermission` en
    `MtkIccSmsInterfaceManager` (por ejemplo `:3689-3720` para `SEND_SMS`). En
    esta interfaz el control *es* correcto salvo en la ruta de F1.
- **Por qué merece reporte:** el patrón correcto de AOSP es que el servicio
  (`TelephonyRegistry`, `IccSmsInterfaceManager`, `TelephonyPermissions`) sea el
  único punto de control; aquí el control está repartido y un nuevo método
  añadido al controlador sin pasar por el *manager* quedaría sin permiso. F1 es
  exactamente el caso en que el reparto falla.
- **Recomendación:** mover/duplicar las comprobaciones a los controladores
  (`MtkUiccSmsController`, `MtkUiccPhoneBookController`) o encapsular el
  permiso en un helper único que no se pueda olvidar.

### Hallazgos de menor entidad (contexto, no reporte)

Estas coincidencias de `tools/security-audit.py` se revisaron y **no** son
vulnerabilidades; se listan para que quien repita la auditoría no las vuelva a
abrir:

- `reflective-dex` (25): cargas de JAR del `system`/`vendor` por
  `OperatorCustomizationFactoryLoader` (`SYSTEM_JAR_PATH = "/system/operator/libs/"`
  en la línea 44, `PathClassLoader` en la 1282) y por
  `MtkTelephonyComponentFactory`. La ruta es fija y de sólo lectura; no hay
  entrada de usuario. Los nombres de JAR por operador (`OP01Telephony.jar`,
  `OpTelephonyCustomizationUtils.smali:41-60`) sí son un buen ejemplo de
  extensibilidad a revisar si algún día la ruta se hace escribible.
- `shell-exec` (14): `duraspeed` ejecuta literalmente `cat /proc/meminfo`
  (`com/mediatek/duraspeed/utils/c.smali:2681-2706`); el resto son `monkey`,
  `am` y las herramientas de test, no servicios de producción.
- `log-sensitive` (122): todos son cadenas de diagnóstico (`"GetRegisterToken
  failed"` en `MbrainDebugManagerImpl.smali:1224`, `"Inserting
  imsiEncryptionInfo into db"` en `CarrierInfoManager.smali:1149`,
  `"Initialized lock password salt for user: "` en `LockPatternUtils.smali:761`).
  No se ha encontrado ningún `const-string` con forma de credencial real
  (`AIza…`, `AKIA…`, `ghp_…`, `-----BEGIN … PRIVATE KEY-----`, `http://user:pass@`).
- `crypto-ecb` (2): registro del proveedor de `conscrypt`
  (`OpenSSLProvider.smali:2631,2640`), no uso propio del modo ECB.
- `trust-all` / `webview-js` / `world-mode`: cero coincidencias en el volcado.

## 5. Tabla de superficie Binder

Generada por `tools/binder_surface.py` (salida completa en
`docs/binder-surface.md`). Sólo se listan los servicios donde el volcado
identifica interfaz o implementación; el resto son servicios de AOSP con su
`addService` fuera del volcado (el volcado no trae el código que los publica).

| servicio | tipo | interfaz | transacciones | con control |
| --- | --- | --- | ---: | ---: |
| `imtksms` | OEM | `IMtkSms` | 25 | **0** |
| `mtksimphonebook` | OEM | `IMtkIccPhoneBook` | 37 | **0** |
| `iphonesubinfoEx` | OEM | `IMtkPhoneSubInfoEx` | 10 | 7 |
| `telephony.mtkregistry` | OEM | `IMtkTelephonyRegistryEx` | 0 | 0 |
| `activity` | AOSP | `IActivityManager` | 281 | 124 |
| `procstats` | AOSP | `IProcessStats` | 6 | 0 (ninguno de los 6 métodos de `ProcessStatsService` comprueba al llamante) |
| `legacy_permission` | AOSP | `ILegacyPermissionManager` | 9 | 6 |

Los valores `0` significan "ninguna operación de la implementación contiene una
llamada de comprobación directa", no "no hay permiso": F1 y F4 muestran cómo el
control puede estar en la capa delegada. Por eso el único hallazgo que se
sostiene como bypass es F1, donde la delegación recibe explícitamente el flag
`false`.

## 6. Limitaciones (lo que este informe NO puede afirmar)

- **No hay CVE en este documento.** Un CVE se asigna a un fallo concreto y
  validado, no a un informe de auditoría. Los identificadores `MTK-…` / `FPC-…`
  son nombres internos para que Motorola los use como referencia; el CVE se
  solicita en la sección 8.
- **No hay PoC.** Cualquier PoC aquí sería una llamada Binder construida a mano
  contra un dispositivo; sin `AndroidManifest.xml` no se puede saber si el
  servicio es *exported* ni con qué permiso, y construirla sin ese dato sería
  especular. La sección 9 lista lo que falta para poder hacerla.
- **No se han revisado** los binarios `.so` (672 ficheros bajo `moto/apex/`), la
  HAL en C/C++ ni el kernel.
- **No se ha verificado** la firma de los APK ni la cadena de actualización de
  los APEX (`com.motorola.enterprise-signed`, `com.motorola.motosecure-signed`).
- **El decompilador puede omitir** trozos de `Stub` (ver F3); la ausencia de una
  transacción en el `.smali` no prueba que falte en el dispositivo.

## 7. Prioridad recomendada para Motorola

1. **F1** — es el único con una ruta de bypass explícita en el código. Revisar
   `MtkUiccSmsController.sendData` y exigir `SEND_SMS` siempre.
2. **F2** — decidir si la HAL `IFpcExtension` valida el llamante; si no, es
   crítico (biometría).
3. **F3** — regenerar los `Stub` desde AIDL; barato y elimina una clase entera
   de dudas de alcance.
4. **F4** — mover las comprobaciones a la capa del controlador.

## 8. Disclosure y solicitud de CVE

El CVE no se autoasigna. Para Android la vía correcta es el *Product Security
Incident Response Team* de Motorola, que es CNA para sus productos:

- `security@motorola.com` — Motorola PSIRT;
- para código que sólo existe en AOSP, el Android Security Bulletin
  (`security@android.com`, CNA de Google).

El correo debe incluir, por hallazgo: identificador interno, dispositivo y build
(`lagos`, MT6768, Android 15 / API 35, build `VVOBS35.78-158-6`), `fichero:línea`
de la evidencia, ruta de llamada, impacto esperado, ausencia de PoC si aplica y
la petición expresa de CVE en el momento en que el equipo lo confirme. Motorola
decide si corresponde a Android o a su propio producto y asigna el CVE.

## 9. Reproducir en dispositivo (lo que falta en el volcado)

Estos comandos, ejecutados en el dispositivo (o en una imagen de ingeniería),
convierten los hallazgos en una prueba:

```bash
# ¿Está el servicio registrado y desde qué UID?
adb shell dumpsys -l | grep -E 'imtksms|mtksimphonebook|iphonesubinfoEx|fingerprints'
adb shell service list | grep -E 'imtksms|mtksimphonebook|iphonesubinfoEx'

# F1: ¿la app puede llamar a sendData por Binder sin SEND_SMS?
#      generar el cliente AIDL del Stub del volcado y comparar el resultado de
#      sendDataWithOriginalPortForSubscriber (0x3, comprueba) con la ruta
#      sendData; capturar logcat y `dumpsys activity services` mientras tanto.
adb shell dumpsys package com.android.shell | grep -E 'SEND_SMS|READ_SMS'

# F2: ¿quién puede abrir el binder de la HAL de huellas?
adb shell service list | grep -i fingerprint
adb shell getprop | grep -i fingerprint
#      si no hay servicio listado, comprobar en los .rc del vendor el usuario/grupo
#      y el seclabel del proceso que publica IFpcExtension.

# F3: ¿el Stub del dispositivo coincide con el del volcado?
#      `dexdump -d` del JAR original y comparar TRANSACTION_* con el volcado.
```

Si el servicio no aparece en `service list`, el hallazgo queda como problema de
código (debe corregirse de todas formas) pero no como vulnerabilidad explotable
en este build.
