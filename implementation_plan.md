# EpiCare App Implementation Plan

This document outlines the technical architecture, data models, and implementation strategy for the complete EpiCare feature set.

## 1. Technical Stack & Architecture

- **Frontend:** Flutter (Cross-platform for iOS and Android)
- **Backend & Database:** Firebase (Authentication, Cloud Firestore, Storage)
- **Push Notifications:** Firebase Cloud Messaging (FCM) + Local Notifications
- **Hardware Integration:** Bluetooth Low Energy (BLE) using `flutter_blue_plus`
- **Location Services:** `geolocator` and `google_maps_flutter`

---

## 2. Feature Breakdown & Implementation Strategy

### 1. User Login & Roles
*   **Implementation:** Use Firebase Authentication.
*   **Role Management:** Store the user role (`patient`, `doctor`, `caregiver`) in the Firestore `users` collection upon registration.
*   **Routing:** After login, redirect the user to their specific dashboard based on their role.
*   **Caregiver Connection:** Generate a unique QR code for the patient using the `qr_flutter` package. The caregiver scans this using `mobile_scanner` to link accounts in Firestore.

### 2. Seizure Alerts & Notifications
*   **Wearable Integration:** Use `flutter_blue_plus` to connect to the wearable. The app will listen to specific Bluetooth characteristics for abnormal vital signs.
*   **Critical Alerts:** 
    *   **Patient:** Trigger strong local notifications (using `flutter_local_notifications` with custom alarm sounds and vibration patterns) when the BLE signal is received.
    *   **Caregiver:** Send an urgent push notification via FCM. For iOS/Android, these can be configured as "Critical Alerts" to bypass Do Not Disturb modes.
*   **SMS Fallback:** Integrate a service like Twilio via Firebase Cloud Functions to send automated SMS if internet connectivity is a concern.

### 3. Seizure Recording & History
*   **Confirmation Prompt:** When the wearable detects an event, trigger a full-screen local overlay or high-priority dialog asking for confirmation.
*   **Logic:**
    *   *If Yes (or no response after X seconds):* Record as confirmed seizure, trigger caregiver alerts.
    *   *If No:* Log as "False Alarm" or "Anomalous Reading" for device calibration/doctor review.
*   **Dashboards:** Build separate views. Patient sees a simple history timeline. Doctors see analytical charts (e.g., using `fl_chart`) filtering by severity, duration, and time.

### 4. Patient Location Tracking
*   **Implementation:** When a seizure is confirmed, use the `geolocator` package to get the device's current GPS coordinates.
*   **Real-time Sharing:** Write the location data to Firestore or Firebase Realtime Database. The caregiver's app will listen to this document and display a live marker on a `google_maps_flutter` widget.

### 5. Medication Management
*   **Scheduling:** Patients input their meds and schedules. Store this in Firestore.
*   **Reminders:** Use `flutter_local_notifications` to schedule repeating local alerts based on the defined times. 
*   **Tracking:** Provide a daily checklist UI where patients can tap to mark a dose as "Taken".

### 6. Educational Tips
*   **Implementation:** Store tips either locally in the app (like the ones currently in `HomeScreen`) or in Firestore to allow for remote updates without app store releases.
*   **UI:** Display as a carousel or list on the patient's dashboard.

### 7. Doctor Interaction & Monitoring
*   **Chat:** Implement a real-time chat feature using Firestore collections (`chats` and `messages`).
*   **Patient Sharing:** 
    *   Patients can generate a sharing link or QR code containing their user ID.
    *   Doctors scan/click to send a "Monitoring Request".
    *   Once approved by the patient, the doctor is granted read access to the patient's seizure and medication sub-collections.

---

## 3. Data Model Architecture (Firestore)

```javascript
// Collection: users
{
  "uid": "user_123",
  "role": "patient", // patient | doctor | caregiver
  "name": "Ahmed",
  "email": "ahmed@example.com",
  "fcmToken": "token_string_for_push",
  // If role == patient:
  "caregiverIds": ["caregiver_456"],
  "doctorIds": ["doctor_789"],
  "currentLocation": { "lat": 30.0, "lng": 31.2, "timestamp": ... }
}

// Collection: seizures (Sub-collection under a Patient user, or Root collection with patientId)
{
  "id": "seizure_abc",
  "patientId": "user_123",
  "startTime": Timestamp,
  "endTime": Timestamp,
  "durationSeconds": 120,
  "status": "confirmed", // confirmed | denied_by_user | pending
  "location": { "lat": 30.0, "lng": 31.2 },
  "notes": "Patient felt dizzy beforehand"
}

// Collection: medications
{
  "id": "med_xyz",
  "patientId": "user_123",
  "name": "Keppra",
  "dosage": "500mg",
  "schedule": ["08:00", "20:00"],
  "isActive": true
}
```

---

## 4. Suggested Development Phases

**Phase 1: Foundation & Roles (Weeks 1-2)**
*   Setup Firebase Auth and Firestore.
*   Implement Onboarding, Login, Registration.
*   Create role-based routing and basic dashboards for Patient, Caregiver, and Doctor.

**Phase 2: Core Patient Features (Weeks 3-4)**
*   Implement Medication Management (CRUD + Local Notifications).
*   Add Educational Tips UI.
*   Build the Seizure History logging (manual entry first).

**Phase 3: Hardware & Critical Alerts (Weeks 5-6)**
*   Integrate Bluetooth (BLE) listening for wearable signals.
*   Implement the "Yes/No" confirmation UI.
*   Setup Firebase Cloud Messaging (FCM) for critical alerts to caregivers.

**Phase 4: Tracking & Doctor Connections (Weeks 7-8)**
*   Implement GPS Location tracking and live map view for caregivers.
*   Build the QR code sharing mechanism for Doctor-Patient connections.
*   Implement Doctor dashboard analytics and Chat functionality.
