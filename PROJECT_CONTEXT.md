# PDF Library App - Project Context (UPDATED)

## Current Status

The project is a fully offline Flutter PDF Library application using:

- MVVM architecture
- Provider (ChangeNotifier)
- Hive local database
- File system storage (device internal storage)

---

## ✅ Completed Features

### Core System

- Flutter project initialized
- MVVM architecture implemented
- Hive database configured
- Repository layer implemented
- ViewModel layer implemented
- Provider state management working

### Category System

- Create categories (folders)
- Delete categories (optional extension ready)
- Persist categories in Hive
- Categories survive app restart

### PDF System

- Import PDF from device storage
- Copy PDF into app local storage (offline-safe)
- Save PDF metadata in Hive:
  - id
  - title
  - path
  - categoryId
  - createdAt

- Load PDFs from Hive successfully

### UI Navigation

- Home page shows category list
- Category page shows PDFs inside selected category
- PDF viewer page opens selected PDF

---

## 📂 Data Structure (Hive)

### categories box

- id (String)
- name (String)

### pdfs box

- id (String)
- title (String)
- path (String)
- categoryId (String)
- createdAt (DateTime)

---

## 📁 Storage Logic

When user imports a PDF:

1. File selected via FilePicker
2. File copied into:

app_documents/pdfs/

3. New file path saved in Hive
4. Original file is NOT used directly

---

## 🧠 Architecture Flow

UI (View)
↓
ViewModel (ChangeNotifier)
↓
Repository
↓
Hive Database

---

## 📱 Screens Implemented

### HomePage

- Shows all categories
- Navigate to CategoryPage

### CategoryPage

- Shows PDFs filtered by categoryId
- Import new PDF into category

### PdfViewerPage

- Opens PDF using Syncfusion PDF viewer

---

## ⚙️ Current Working Features

- Category creation works
- PDF import works
- Hive persistence works
- PDF filtering by category works
- PDF viewing works

---

## 🚧 Next Planned Features

### 1. Search System (NEXT)

- Search PDFs by title
- Real-time filtering
- Search inside category + global search

### 2. UI Improvements

- Grid view for categories
- Better folder UI (icons, colors)
- Empty states design

### 3. PDF Management

- Delete PDF
- Move PDF between categories
- Rename PDF title

### 4. Advanced Features

- Recently opened PDFs
- Last read page saving
- Favorites system
- Dark mode

---

## 📌 Notes for Future AI / Developers

- DO NOT bypass ViewModel layer
- DO NOT access Hive directly from UI
- Always use Repository pattern
- PDF files must always be copied to app storage
- App must work fully offline
