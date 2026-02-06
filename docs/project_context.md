# Project Context

## Tech Stack
- **Framework:** Flutter 3.6 / Dart 3 with Material design.
- **State management & DI:** `flutter_bloc`, `get_it`, `injectable`.
- **Networking & storage:** `dio`, `http`, `shared_preferences`, `network_service`.
- **Realtime & media:** `socket_io_client`, `flutter_webrtc`, `audioplayers`, `pusher_channels_flutter`.
- **UI utilities:** `flutter_screenutil`, `go_router`, `flutter_svg`, `cached_network_image`, `lottie`, `shimmer`.

## High-Level Architecture
```
lib/
 ├─ core/ … shared services (socket, media, navigation, utils, DI, extensions)
 ├─ feature/
 │   ├─ call/ … WebRTC signaling, cubits, overlay UI
 │   ├─ chat/ … chat screens, blocs, message models
 │   ├─ home/ … landing screen, navigation, feature modules
 │   ├─ municipality_service/, emergency_alert/, gunaso/, etc.
 │   └─ auth/, profile/, notification/, payment/, tourist_place/ …
 ├─ customer/ … language_sikau & other customer‑facing flows
 └─ main.dart + env entry points (main_dev, main_prod)
```

The project follows a modular feature-first folder structure with `core/` for cross-cutting services and `feature/<module>` for domain-specific code. Each feature usually exposes:
- `data/` (repositories, remote/local sources)
- `domain/` (entities, use cases, repository interfaces)
- `presentation/` (screens, widgets, blocs/cubits)

## Notable Modules
- **Call feature (`feature/call/`):** Implements 1:1 audio calling via WebRTC. Uses `SocketService` for signaling, `CallRepositoryImpl` for media/session orchestration, `CallCubit` for UI state, and `CallOverlayLayer` for the in-call/reception UI.
- **Chat (`feature/chat/`):** Provides chat screens, conversations, and integrates with the call action.
- **Home (`feature/home/`):** Hosts the main tab navigation, registers the call overlay, and bootstraps global services.
- **Municipality & Citizen Services:** Modules like `municipality_service`, `gunaso`, `emergency_alert`, `payment`, `tourist_place`, etc., cover the municipal app’s functional areas.
- **Customer Language (language_sikau):** Found under `lib/customer/…`, contains language practice flows, widgets, and constants for the “Language Sikau” experience.

## Recent Work
- Added audio-call overlay, ringtone handling, and dialer UX.
- Expanded WebRTC signaling (SDP/ICE handling) and socket logging in `core/service/socket/socket_service.dart`.
- Deployed a custom signaling server (Node + Socket.IO) to relay `incoming_call`, `call_accepted`, `sdp_offer/answer`, and `ice_candidate`.
- Enhanced reliability by waiting for remote SDP before answering and guarding against stale sessions.

Use this document as a quick reference to understand the project’s structure, key modules, and technology choices when onboarding or revisiting the repository.
