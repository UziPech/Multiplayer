# Guía de Configuración de Firestore para Multijugador

## Problema: El juego multijugador no se refleja

### Pasos para verificar y solucionar:

## 1. Verificar Reglas de Seguridad de Firestore

**IMPORTANTE:** Las reglas de Firestore deben permitir lectura y escritura para pruebas.

### Ir a Firebase Console:
1. Abre https://console.firebase.google.com/
2. Selecciona tu proyecto: **game-cards-ade8c**
3. En el menú lateral, selecciona **Firestore Database**
4. Ve a la pestaña **Reglas** (Rules)

### Reglas necesarias para modo de prueba:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Permitir lectura y escritura para todos los documentos (SOLO PARA PRUEBAS)
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

**ADVERTENCIA:** Estas reglas son SOLO para desarrollo/pruebas. Para producción, necesitarás reglas más restrictivas.

### Reglas más seguras (para producción futura):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /matches/{matchId} {
      allow read, write: if true;
      
      match /areas/{areaId} {
        allow read, write: if true;
      }
    }
  }
}
```

## 2. Verificar que la base de datos esté creada

1. En Firebase Console > Firestore Database
2. Asegúrate de que la base de datos esté en modo **Firestore** (no Realtime Database)
3. La ubicación debería estar configurada (ej: us-central1)

## 3. Probar el Multijugador

### Pasos para probar:

1. **Abre dos ventanas del juego:**
   - Ejecuta: `flutter run -d chrome`
   - Abre otra ventana de Chrome en modo incógnito con la misma URL

2. **Arrastra cartas en una ventana:**
   - Las cartas deberían aparecer automáticamente en la otra ventana

3. **Verifica los logs:**
   - Abre la consola de Chrome (F12)
   - Busca mensajes del `FirestoreController`
   - Deberías ver: "Initialized", "Updating Firestore...", "Received new data..."

## 4. Verificar en Firebase Console

1. Ve a Firestore Database > Datos
2. Deberías ver una colección llamada `matches`
3. Dentro de `matches`, un documento llamado `match_1`
4. Dentro de `match_1`, una subcolección `areas`
5. En `areas`, deberías ver `area_one` y `area_two`

## 5. Comandos útiles para debugging

### Ver logs detallados:
```bash
flutter run -d chrome --verbose
```

### Limpiar y reconstruir:
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

## 6. Problemas comunes

### Problema: "Permission denied"
**Solución:** Verifica las reglas de Firestore (ver paso 1)

### Problema: No se ve nada en Firestore Console
**Solución:** 
- Verifica que Firebase esté inicializado correctamente
- Revisa la consola de Chrome para errores
- Asegúrate de que `firebase_options.dart` tenga el proyecto correcto

### Problema: Las cartas no se sincronizan
**Solución:**
- Verifica que estés arrastrando cartas a las áreas superiores
- Abre dos ventanas para ver la sincronización
- Revisa los logs del FirestoreController

## 7. Estructura esperada en Firestore

```
matches (colección)
  └── match_1 (documento)
      └── areas (subcolección)
          ├── area_one (documento)
          │   └── cards: Array de objetos con {suit, value}
          └── area_two (documento)
              └── cards: Array de objetos con {suit, value}
```

## 8. Siguiente paso recomendado

Después de configurar las reglas de Firestore en modo de prueba, ejecuta:

```bash
flutter run -d chrome
```

Y abre dos ventanas para probar el multijugador.
