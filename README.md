# HopGo

An iOS bus ticket booking app built with UIKit — pick a route and date, browse departures, choose your seats on a live bus layout, enter passenger details, and get a ticket summary.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="Screenshots/splash.png" width="185"><br><sub><b>Launch</b></sub></td>
    <td align="center"><img src="Screenshots/home.png" width="185"><br><sub><b>Home</b></sub></td>
    <td align="center"><img src="Screenshots/city-search.png" width="185"><br><sub><b>City search</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="Screenshots/bus-list.png" width="185"><br><sub><b>Departures</b></sub></td>
    <td align="center"><img src="Screenshots/seat-selection.png" width="185"><br><sub><b>Seat selection</b></sub></td>
    <td align="center"><img src="Screenshots/summary.png" width="185"><br><sub><b>Ticket summary</b></sub></td>
  </tr>
</table>

## Flow

```
Home → City selection → Date → Departures → Seat selection → Passenger info → Ticket summary
```

The home screen collects origin, destination, and travel date. Departures are filtered from a local dataset; picking one opens an interactive seat map where taken seats are locked and selected ones highlight. Passenger details are validated per seat before the summary is issued.

## Tech

- **UIKit**, fully **programmatic Auto Layout** — no storyboard beyond the launch screen
- **No third-party dependencies**
- `BaseViewController` holds the shared chrome (the red header and content container) so every screen inherits one consistent layout
- `UITableView` with a custom `BusTableViewCell` for departures; a custom `UICollectionViewLayout` (`BusSeatLayout`) renders the 2+1 seat grid
- Local JSON (`cities.json` — all 81 Turkish provinces, `buses.json` — departures) decoded with `Codable`
- iOS 18.5+

## Structure

```
HopGo/
├── Controllers/   Home, CitySelection, DatePicker, BusList,
│                  SeatSelection, PassengerInfo, TicketSummary
│                  (+ BaseViewController)
├── Models/        Bus, Seat (with SeatStatus), PassengerInfo
├── Views/
│   ├── Cells/     BusTableViewCell
│   └── Layouts/   BusSeatLayout
└── Resources/     cities.json, buses.json
```

## Running it

Open `HopGo.xcodeproj` in Xcode and run on an iOS 18.5+ simulator. No API keys or setup needed — all data ships with the app.

## Note

Educational/portfolio project. Bus company names in the sample data belong to their respective owners and are used illustratively; no booking is real.
